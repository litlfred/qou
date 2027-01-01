"""Fractional face capacity probe (bean qou-6ldx). Preregistered in PREREGISTRATION.md.

Compares production's face mass P with the integer optimum T_max of the shared-port
reading, a feasible fractional value M_min (uniform corner share 3/eff, faces at their
least corner) and an upper bound U on the fractional optimum. Exact rationals; P as an
exact sum of cube roots (sympy).
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve()
sys.path.insert(0, str(HERE.parents[1] / "face_port_sharing"))
import sympy as sp  # noqa: E402

from probe import NUCLEI, cluster, t_max, triangles  # noqa: E402
from binding_block_multiplicative import _FCC_PORTS  # noqa: E402


def main():
    rows = []
    for name, Z, N in NUCLEI:
        A = Z + N
        _pts, nb = cluster(A)
        tris = triangles(nb)
        eff = [max(_FCC_PORTS, len(n)) for n in nb]
        share = [Fraction(3, e) for e in eff]
        m_min = sum((min(share[x] for x in t) for t in tris), Fraction(0))
        # c_v(e): faces through v and e = common neighbours of the bond's ends
        two_u = Fraction(0)
        for v in range(A):
            cs = sorted((len(nb[v] & nb[w]) for w in nb[v]), reverse=True)
            two_u += sum(cs[:3])
        U = two_u / 6
        P = sum((3 * sp.Integer(eff[u] * eff[v] * eff[w]) ** sp.Rational(-1, 3)
                 for u, v, w in tris), sp.Integer(0))
        tm = t_max(nb)
        r = {
            "nucleus": name, "A": A, "T_max": tm,
            "M_min": str(m_min), "M_min_dec": str(sp.N(sp.Rational(m_min.numerator, m_min.denominator), 10)),
            "P_dec": str(sp.N(P, 12)),
            "U": str(U), "U_dec": str(sp.N(sp.Rational(U.numerator, U.denominator), 10)),
            "F1_Mmin_le_P": bool(sp.Rational(m_min.numerator, m_min.denominator) <= P),
            "F2_P_le_U": bool(P <= sp.Rational(U.numerator, U.denominator)),
            "F3_Mmin_gt_Tmax": m_min > tm,
        }
        rows.append(r)
        print(r, flush=True)
    HERE.with_name("results.json").write_text(json.dumps(rows, indent=1) + "\n")


if __name__ == "__main__":
    main()
