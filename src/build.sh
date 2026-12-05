#!/usr/bin/env bash
# بناء UULA Graph من src إلى build (المسارات نسبية لمجلد src)
set -euo pipefail
cd "$(dirname "$0")"
OUT=../build
mkdir -p "$OUT"
# 1) نسخة الإضافة (GitHub Pages): رأس HTML + المصدر بدون وسم claude:viewport-fit-sides
{ printf '<!doctype html>\n<html lang="ar" dir="rtl">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1">\n<style>body{margin:0}</style>\n'
  grep -v 'claude:viewport-fit-sides' app.src.html; } > "$OUT/app.html"
# 2) نسخة معاينة claude.ai: المصدر كما هو (الإطار يضيف الرأس بنفسه)
cp app.src.html "$OUT/artifact.html"
# 3) فحص صياغة السكربت الرئيسي
sed -n '/<script>/,/<\/script>/p' app.src.html | sed '1d;$d' > "$OUT/.check.js"
node --check "$OUT/.check.js" && rm -f "$OUT/.check.js"
echo "OK: $OUT/app.html ($(wc -c < "$OUT/app.html") bytes)"
