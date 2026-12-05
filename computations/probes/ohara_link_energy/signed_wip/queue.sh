#!/bin/bash
# usage: queue.sh IDSFILE TAG   — runs every start id in IDSFILE, 4 at a time
cd "$(dirname "$0")"
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
xargs -P 4 -I{} sh -c 'python3 signed_run.py {} > logs/{}.log 2>&1' < "$1"
touch logs/$2.done
