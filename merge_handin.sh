#!/bin/bash
# Merge the Step 6 hand-in PDF: a. 08 checklist + b. signed 申请者简况表 + c. 07 feedback form.
# Usage: ./merge_handin.sh /path/to/申请者简况表_已签字.pdf [folder with 07/08]
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PROFILE="${1:?Give the path to the signed 申请者简况表 PDF}"
DIR="${2:-$HOME/Desktop/IAMS Defense/Post-defense/Ready to submit}"
OUT="$DIR/SL23225003_交教学部_答辩后材料.pdf"
swift "$HERE/merge_pdfs.swift" "$OUT" \
  "$DIR/08_交教学部a_学生答辩后需完成事宜列表_已勾选已签字_20261130.pdf" \
  "$PROFILE" \
  "$DIR/07_学位申请+交教学部c_答辩意见修改反馈表_导师已签.pdf"
