#!/usr/bin/env python3
"""Balmer Einstein-A ratio A(3->2)/A(4->2) from Coulomb radial integrals, bean qou-zf1b O2 (milestone qou-zfm0).

Observable and bar preregistered 2026-12-19 (computations/benchmarks/PREREGISTRATION_blocked_zfm0.md, row zf1b: within 5 %).
Inputs: the 1/n^2 ladder (corpus) and the non-relativistic Coulomb eigenfunctions with the dipole rule l -> l +- 1;
the statistical average over initial sublevels (2l+1)/n^2. All arithmetic exact (sympy rationals); constants cancel in the
ratio. Comparison target: NIST ASD H I transition probabilities, to be fetched (not read by this script).
"""
import json
from pathlib import Path
import sympy as sp
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (q0-anchor refill ratchet)

r = sp.symbols("r", positive=True)


def radial(n, l):
    rho = 2 * r / n
    norm = sp.sqrt(sp.Rational(2, n) ** 3 * sp.factorial(n - l - 1) / (2 * n * sp.factorial(n + l)))
    return norm * sp.exp(-rho / 2) * rho ** l * sp.assoc_laguerre(n - l - 1, 2 * l + 1, rho)


def dipole(n, l, m, k):
    return sp.simplify(sp.integrate(radial(n, l) * radial(m, k) * r ** 3, (r, 0, sp.oo)))


def a_total(n, m):
    """Sum over l of (2l+1)/n^2 * omega^3 * max(l,k)/(2l+1) * |<r>|^2, omega in Rydberg units (constants dropped)."""
    w = sp.Rational(1, m ** 2) - sp.Rational(1, n ** 2)
    tot = sp.Integer(0)
    for l in range(n):
        for k in (l - 1, l + 1):
            if 0 <= k < m:
                tot += sp.Rational(2 * l + 1, n ** 2) * w ** 3 * sp.Rational(max(l, k), 2 * l + 1) * dipole(n, l, m, k) ** 2
    return sp.simplify(tot)


a32, a42 = a_total(3, 2), a_total(4, 2)
ratio = sp.Rational(sp.simplify(a32 / a42))
out = {"bean": "qou-zf1b", "observable": "O2 A(3->2)/A(4->2)", "ratio_exact": str(ratio),
       "ratio_decimal_12": str(sp.Float(ratio, 12)), "target": "NIST ASD H I, pending fetch", "scored": False}
out = q0_stamped(out, "independent", "exact sympy dipole sums for hydrogen; reads no q0")
from qou_substrate.witness import WitnessBuilder as _WB
_WB.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor="independent")
Path(__file__).with_name("einstein-a-ratio-zf1b.witness.json").write_text(json.dumps(out, indent=2) + "\n")
print(out)
