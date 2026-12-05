args <- commandArgs(trailingOnly = TRUE)
stopifnot(
  length(args) == 2L,
  identical(as.character(utils::packageVersion("covr")), "4.1.0")
)

coverage <- covr::package_coverage(
  type = "tests",
  quiet = FALSE,
  clean = FALSE,
  install_path = args[[1L]],
  allow_failures = FALSE
)
print(coverage)
percent <- covr::percent_coverage(coverage)
covered_lines <- as.data.frame(coverage)
stopifnot(
  is.finite(percent),
  any(covered_lines$filename == "inst/include/cgltf.h" & covered_lines$value > 0)
)

out <- args[[2L]]
dir.create(out, recursive = TRUE, showWarnings = FALSE)
badge <- file.path(out, "coverage.svg")
report <- file.path(out, "index.html")
covr::badge(coverage, badge, label = "test coverage")
covr::report(coverage, report, browse = FALSE)

scope <- "The report covers the R interface, native smoke test, and bundled cgltf header compiled into the package DLL. The tests exercise valid and malformed glTF input."
html <- readLines(report, warn = FALSE)
body <- grep("^<body[^>]*>", html)
stopifnot(length(body) == 1L)
html <- append(html, paste0("<p><strong>Coverage scope:</strong> ", scope, "</p>"), after = body)
writeLines(html, report)

stopifnot(
  all(file.info(c(badge, report))$size > 0),
  any(grepl(sprintf("test coverage: %d%%", floor(percent)), readLines(badge), fixed = TRUE)),
  any(grepl("cgltf", html, fixed = TRUE))
)

summary_file <- Sys.getenv("GITHUB_STEP_SUMMARY")
if (nzchar(summary_file)) {
  cat(
    sprintf("### cgltf test coverage: %.2f%% (covr 4.1.0)\n\n", percent),
    sprintf("Commit: `%s`\n\n", Sys.getenv("GITHUB_SHA")),
    scope, "\n\n",
    "Download the **coverage-report** artifact. Extract the full ZIP before opening `index.html`.\n",
    file = summary_file,
    append = TRUE
  )
}
