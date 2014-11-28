#!/usr/bin/env bash
# 
# Generate the markdown for the sidebar
ls -l *.md | awk '{print $9}' | grep -v "_Footer" | sort -f | awk 'BEGIN {FS="."} {print "- ["$1"]("$1"."$2")"}' > _Footer.md
