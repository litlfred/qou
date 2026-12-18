#!/usr/bin/env python3
"""Two-row enumeration in `y_lambda_at`: exact equivalence and timing.

Preregistration: `PREREGISTRATION.md` in this directory (committed first).

* y_λ with and without `max_rows=2`, n = 2…30, at the production q₀: every
  ≤2-row shape agrees exactly and every dropped shape had y_λ = 0 exactly;
* the exact path (`exact=True`, q = 6/5), n = 2…14: exact rational equality;
* tr_M through `tr_m_atom_zn` for ²H … ¹⁰B with `max_rows=None` and
  `max_rows=2`: difference exactly 0.

Prints PASS/FAIL per row and the wall times.
"""
from __future__ import annotations

import sys
import time
from pathlib import Path

COMP = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "substrate"))

import _path_bridge  # noqa: E402, F401

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from q_parameter import Q_MP as Q0  # noqa: E402
from tr_m_atom_via_transfer import tr_m_atom_zn  # noqa: E402
from wedderburn_jones_markov import y_lambda_at  # noqa: E402

ATOMS = {"D": (1, 1), "T": (1, 2), "3He": (2, 1), "4He": (2, 2),
         "6Li": (3, 3), "7Li": (3, 4), "10B": (5, 5)}

fails = 0


def check(label, ok, extra=""):
    global fails
    fails += 0 if ok else 1
    print(f"{'PASS' if ok else 'FAIL'}  {label}  {extra}")


print("== numeric y_λ at q₀ (50 digits)")
for n in range(2, 31):
    t0 = time.time(); full = y_lambda_at(n, Q0); t_full = time.time() - t0
    t0 = time.time(); cap = y_lambda_at(n, Q0, max_rows=2); t_cap = time.time() - t0
    dropped = {k: v for k, v in full.items() if len(k) > 2}
    same = set(cap) == {k for k in full if len(k) <= 2} and all(
        cap[k] - full[k] == 0 for k in cap)
    zero = all(v == 0 for v in dropped.values())
    check(f"n={n:2d}", same and zero,
          f"shapes {len(full)}->{len(cap)}  {t_full:.3f}s -> {t_cap:.4f}s")

print("== exact y_λ at q = 6/5")
qx = sp.Rational(6, 5)
for n in range(2, 15):
    full = y_lambda_at(n, qx, exact=True)
    cap = y_lambda_at(n, qx, exact=True, max_rows=2)
    same = all(cap[k] == full[k] for k in cap) and all(
        v == 0 for k, v in full.items() if len(k) > 2)
    check(f"exact n={n:2d}", same)

print("== tr_M through tr_m_atom_zn")
with mp.workdps(50):
    for name, (Z, N) in ATOMS.items():
        t0 = time.time(); a1, f1, _, _ = tr_m_atom_zn(Z, N); t1 = time.time() - t0
        t0 = time.time(); a2, f2, _, _ = tr_m_atom_zn(Z, N, max_rows=2)
        t2 = time.time() - t0
        check(f"{name:4s} tr_M(atom), tr_M(free)", a1 - a2 == 0 and f1 - f2 == 0,
              f"{t1:.2f}s -> {t2:.3f}s  tr_M(atom)={mp.nstr(a2, 20)}")

print(f"\n{'ALL PASS' if fails == 0 else f'{fails} FAIL'}")
sys.exit(1 if fails else 0)
