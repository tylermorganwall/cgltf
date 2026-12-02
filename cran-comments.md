## Resubmission: cgltf 1.15.0-0

Thank you for reviewing the submission. I removed the single quotes around
glTF and GLB because they are file format names, and retained them around
the cgltf library name in DESCRIPTION.

I added Serge A. Zaitsev to Authors@R as a contributor and copyright holder
for the jsmn parser embedded in the bundled header, and added the corresponding
entry to inst/COPYRIGHTS. I also credited the contributors identified in the
upstream v1.15 history of cgltf.h. The vendored header remains byte-for-byte
identical to upstream v1.15, including both original MIT notices.
