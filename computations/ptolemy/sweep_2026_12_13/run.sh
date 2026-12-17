#!/bin/bash
cd "$(dirname "$0")/.."
ulimit -v 10000000; ulimit -f 1000000
for c in ${CLASSES:-1 2 3 4 5 6 7 8 9 10 11 12 13}; do
  echo "=== class $c start $(date -u +%FT%TZ)" >> sweep_2026_12_13/sweep.log
  python3 -u ptolemy_class_sweep.py L6a4 $c 25 1200 3 > sweep_2026_12_13/class$c.log 2>&1
  echo "=== class $c exit $? $(date -u +%FT%TZ)" >> sweep_2026_12_13/sweep.log
done
