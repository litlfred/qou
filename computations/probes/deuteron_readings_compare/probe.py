#!/usr/bin/env python3
"""Deuteron: the counit-skein reading (conj:deuteron-counit-skein-binding) against the other producers at q0.

Scope (a), a comparison. The values were looked at before this script was written (2026-12-07 thread
"Derive the deuteron and lepton mass inputs"); nothing is a prediction. mpmath 60 dps.
"""
import json
import sys
from pathlib import Path
import mpmath as mp

HERE = Path(__file__).resolve().parent
COMP = HERE.parent.parent
sys.path.insert(0, str(COMP))
import _path_bridge  # noqa: F401,E402
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV, M_P_MEV_VALIDATION  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402

with mp.workdps(60):
    q = q_at(60)
    me = mp.mpf(str(M_E_MEV))
    h = q - 1 / q
    qn = lambda n: (q**n - q**-n) / h  # noqa: E731
    c1 = me * qn(3) * qn(4) * (1 + h**2) / 3                     # 3 B = m_e [3][4] (q^2 - 1 + q^-2)
    ev = TetrahedralSimplicialEvaluator(q, me, mp.mpf(str(M_P_MEV_VALIDATION)), max_a=8)
    prod = ev.evaluate(1, 1)["b_strong_MeV"]                       # A = 2: one pn edge, m_e (1+q)/hbar^3 b1
    w = json.loads((COMP / "mtower-colour-fidelity.witness.json").read_text())["data"]
    tower = mp.mpf(next(r for r in w["rows"] if r["nucleus"] == "2H")["B_MeV_U1_me_over_f"])
    rows = [("counit skein E+ (1 + h^2) [C1]", c1),
            ("production tetrahedral, A = 2 edge (A1, A2)", prod),
            ("colour-fidelity tower, cell P, U-1", tower)]
    print("q0", mp.nstr(q, 25))
    for nm, v in rows:
        print(f"{nm:45s} {mp.nstr(v, 15):>20s} MeV   / C1 = {mp.nstr(v / c1, 12)}")
    print("production / C1 as a function: b1 needed for equality =",
          mp.nstr(c1 / (me * (1 + q) / (1 - 1 / q)**3), 20), " actual b1 =", mp.nstr(ev.b1_k2_markov, 20))
