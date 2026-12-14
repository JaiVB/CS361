#!/bin/sh
# Runs every SML test with each compiler found (SML/NJ and/or Poly/ML).
# Exits non-zero if any check fails. Output is saved to tests/results-<compiler>.txt
cd "$(dirname "$0")/.." || exit 1
status=0
found=0

run_file() {   # $1 = compiler, $2 = file
  case $1 in
    smlnj)  sml "$2" </dev/null 2>&1 ;;
    polyml) echo "use \"$2\";" | poly -q --error-exit 2>&1 ;;
  esac
}

for c in smlnj polyml; do
  case $c in smlnj) bin=sml ;; polyml) bin=poly ;; esac
  command -v "$bin" >/dev/null 2>&1 || continue
  found=1
  out=tests/results-$c.txt
  : > "$out"
  total=0; bad=0
  for f in tests/test_*.sml; do
    log=$(run_file $c "$f")
    echo "## $f" >> "$out"
    echo "$log" | grep -E '^  (PASS|FAIL)  |^RESULT:' >> "$out"
    n=$(echo "$log" | grep -c '^  PASS  ')
    total=$((total + n))
    if ! echo "$log" | grep -q '^RESULT: [0-9]* passed, 0 failed'; then
      bad=$((bad + 1)); echo "FAILED: $f ($c)"; echo "$log" | tail -20
    fi
  done
  echo "## errors/ (slide examples that must not type-check)" >> "$out"
  for f in errors/*.sml; do
    log=$(run_file $c "$f")
    if echo "$log" | grep -q SETUP_OK && echo "$log" | grep -qi 'error:' \
       && ! echo "$log" | grep -qi unbound; then
      echo "  PASS  $f rejected" >> "$out"; total=$((total + 1))
    else
      echo "  FAIL  $f" >> "$out"; bad=$((bad + 1)); echo "FAILED: $f ($c)"
    fi
  done
  if [ $bad -eq 0 ]; then summary="$c: all $total checks passed"
  else summary="$c: $bad file(s) FAILED"; status=1; fi
  echo "$summary" >> "$out"
  echo "$summary"
done

[ $found -eq 1 ] || { echo "No SML compiler found (install smlnj or polyml)"; exit 1; }
exit $status
