#!/usr/bin/env python3
"""tr_m_atom_zn traces with and without max_rows=2, at the q values the
switched callers use. Preregistration: PREREGISTRATION.md (committed first)."""
from __future__ import annotations

import sys
import time
from pathlib import Path

COMP = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "substrate"))

import _path_bridge  # noqa: E402, F401

import mpmath as mp  # noqa: E402

from q_parameter import Q_MP as Q0  # noqa: E402
from tr_m_atom_via_transfer import tr_m_atom_zn  # noqa: E402

ATOMS = [(1, 0), (0, 1), (1, 1), (1, 2), (2, 1), (2, 0), (2, 2), (3, 3), (3, 4)]
fails = 0
with mp.workdps(50):
    QS = {"q0": None, "1/q0": mp.mpf(1) / Q0, "8/7": mp.mpf(8) / 7,
          "exp(1/10)": mp.exp(mp.mpf(1) / 10)}
    for qn, q in QS.items():
        for Z, N in ATOMS:
            t0 = time.time(); a1, f1, _, _ = tr_m_atom_zn(Z, N, q=q); t1 = time.time() - t0
            t0 = time.time(); a2, f2, _, _ = tr_m_atom_zn(Z, N, q=q, max_rows=2)
            t2 = time.time() - t0
            ok = a1 - a2 == 0 and f1 - f2 == 0
            fails += 0 if ok else 1
            print(f"{'PASS' if ok else 'FAIL'}  q={qn:9s} (Z,N)=({Z},{N})  "
                  f"{t1:.2f}s -> {t2:.3f}s  tr_M(atom)={mp.nstr(a2, 15)}")
print(f"\n{'ALL PASS' if fails == 0 else f'{fails} FAIL'}")
sys.exit(1 if fails else 0)
