#!/bin/sh
# Copy the master math1215lecture.sty into every "Chapter N" folder.
# Run from anywhere:  sh Lectures/sync-sty.sh
cd "$(dirname "$0")" || exit 1
for d in Chapter*/; do cp math1215lecture.sty "$d"; done
echo "Copied math1215lecture.sty into: $(ls -d Chapter*/ | tr '\n' ' ')"
