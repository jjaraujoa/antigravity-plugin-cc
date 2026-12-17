#!/usr/bin/env bash
# Checks the --model aliases of agy-run.sh without calling agy.
S="${1:-$(dirname "$0")/../plugins/agy/scripts/agy-run.sh}"
eval "$(awk '/^resolve_model_alias\(\) \{/{f=1} f{print} f&&/^\}/{exit}' "$S")"
print_model_table() { :; }
fail=0
check() { got="$(resolve_model_alias "$1" 2>/dev/null)"; if [ "$got" = "$2" ]; then echo "ok   $1 -> $got"; else echo "FAIL $1 -> '$got' (want '$2')"; fail=1; fi; }
check hydrogen "Gemini 4 Hydrogen (Medium)"
check hydrogen-medium "Gemini 4 Hydrogen (Medium)"
check HYDROGEN-High "Gemini 4 Hydrogen (High)"
check hydrogen-xhigh "Gemini 4 Hydrogen (XHigh)"
check neon "Gemini 4 Neon (Medium)"
check neon-medium "Gemini 4 Neon (Medium)"
check neon-high "Gemini 4 Neon (High)"
check neon-low "Gemini 4 Neon (Low)"
check flash "Gemini 3.8 Flash (High)"
check gemini-4-neon-high "gemini-4-neon-high"
check "Gemini 4 Hydrogen (High)" "Gemini 4 Hydrogen (High)"
( resolve_model_alias "" >/dev/null 2>&1 ); rc=$?; [ $rc = 64 ] && echo "ok   empty -> exit 64" || { echo "FAIL empty exit $rc"; fail=1; }
exit $fail
