#!/bin/sh
# Runs every Prolog test file. Exits non-zero on any failure or warning.
# Output is saved to tests/results.txt
cd "$(dirname "$0")/.." || exit 1
out=tests/results.txt
swipl --version > "$out"
bad=0
for f in tests/test_*.pl; do
  log=$(swipl -q -g "set_prolog_flag(verbose, normal), catch(set_test_options([format(log)]), _, true), (run_tests -> halt(0) ; halt(1))" -t 'halt(1)' "$f" 2>&1)
  rc=$?
  { echo "## $f"; echo "$log"; } >> "$out"
  if [ $rc -ne 0 ] || echo "$log" | grep -qE '^(Warning|ERROR)'; then
    echo "FAILED: $f"; echo "$log"; bad=$((bad + 1))
  fi
done
if [ $bad -eq 0 ]; then summary="Prolog: all test files passed"
else summary="Prolog: $bad file(s) FAILED"; fi
echo "$summary" | tee -a "$out"
[ $bad -eq 0 ]
