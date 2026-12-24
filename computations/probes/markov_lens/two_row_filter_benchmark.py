#!/usr/bin/env python3
"""Benchmark: chi_lambda_all_partitions_mpfr with and without max_rows=2 (bean qou-xgtd).

Checks the kept chi strings are byte-identical and times both. Run from repo root.
"""
import sys,time; sys.path.insert(0,'computations'); import _path_bridge
import mpmath as mp, pyhecke_native as pn
from qou_substrate.precision import set_compute_dps  # noqa: E402
from q_parameter import Q_50_DIGIT_STR, Q_MP
import chi_general_word as cg
from mass_at_3A_proper import atom_braid_word_3A
set_compute_dps(60)
h=Q_MP-1/Q_MP
for Z,N in ((1,1),(2,1),(2,2)):
    n=3*(Z+N); w=atom_braid_word_3A(Z,N); signed,shifts=cg._encode(w,h)
    t=time.time(); two=pn.chi_lambda_all_partitions_mpfr(n,signed,Q_50_DIGIT_STR,50,shifts,max_rows=2); t2=time.time()-t
    t=time.time(); full=pn.chi_lambda_all_partitions_mpfr(n,signed,Q_50_DIGIT_STR,50,shifts); t1=time.time()-t
    fd={tuple(l):c for l,c in full}
    same=all(fd[tuple(l)]==c for l,c in two)
    print(f"A={Z+N} n={n} shapes {len(full)}->{len(two)} identical_strings={same} full={t1:.2f}s two_row={t2:.2f}s speedup={t1/t2:.0f}x",flush=True)
