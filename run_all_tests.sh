#!/bin/sh
# Run every SML and Prolog test. Exits non-zero if anything fails.
cd "$(dirname "$0")" || exit 1
status=0
sh sml/tests/run_tests.sh || status=1
sh prolog/tests/run_tests.sh || status=1
exit $status
