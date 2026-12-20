#!/usr/bin/env bash
# Checks the --model aliases of agy-run.sh without calling agy.
S="${1:-$(dirname "$0")/../plugins/agy/scripts/agy-run.sh}"
eval "$(awk '/^resolve_model_alias\(\) \{/{f=1} f{print} f&&/^\}/{exit}' "$S")"
print_model_table() { :; }
fail=0
check() { got="$(resolve_model_alias "$1" 2>/dev/null)"; if [ "$got" = "$2" ]; then echo "ok   $1 -> $got"; else echo "FAIL $1 -> '$got' (want '$2')"; fail=1; fi; }
check helium "gemini-helium-medium"
check helium-low "gemini-helium-low"
check helium-medium "gemini-helium-medium"
check HELIUM-High "gemini-helium-high"
check helium-xhigh "gemini-helium-xhigh"
check hydrogen "gemini-4-hydrogen-medium"
check hydrogen-medium "gemini-4-hydrogen-medium"
check HYDROGEN-High "gemini-4-hydrogen-high"
check hydrogen-xhigh "gemini-4-hydrogen-xhigh"
check neon "gemini-4-neon-medium"
check neon-medium "gemini-4-neon-medium"
check neon-high "gemini-4-neon-high"
check neon-low "gemini-4-neon-low"
check flash "Gemini 3.8 Flash (High)"
check gemini-4-neon-high "gemini-4-neon-high"
check gemini-helium-high "gemini-helium-high"
check "Gemini Hydrogen (High)" "Gemini Hydrogen (High)"
( resolve_model_alias "" >/dev/null 2>&1 ); rc=$?; [ $rc = 64 ] && echo "ok   empty -> exit 64" || { echo "FAIL empty exit $rc"; fail=1; }
exit $fail
