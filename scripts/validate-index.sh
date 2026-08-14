#!/usr/bin/env bash
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

first_line=$(head -n 1 index.html)
if [[ "$first_line" != '<!DOCTYPE html>' ]]; then
  printf '오류: index.html의 첫 줄이 <!DOCTYPE html>이 아닙니다.\n' >&2
  exit 1
fi

if rg -n '^\(cd .*git apply|^diff --git |^@@ |^EOF\)?$' index.html; then
  printf '오류: index.html 안에 셸/패치 명령문이 포함되어 있습니다.\n' >&2
  exit 1
fi

if [[ $(rg -c '<!DOCTYPE html>' index.html) -ne 1 ]]; then
  printf '오류: index.html 안에 중복된 HTML 문서가 있습니다.\n' >&2
  exit 1
fi

printf 'index.html 배포 검사 통과\n'
