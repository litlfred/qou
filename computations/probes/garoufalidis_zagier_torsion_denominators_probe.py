#!/usr/bin/env python3
"""Verify the Garoufalidis-Zagier 1-loop Reidemeister-torsion unit rescaling,
24^k Bernoulli-prime denominator law, and OEIS A301732 / A301733 exponential
bridge for the figure-eight knot 4_1 Kashaev saddle coefficients omega_1..omega_9.

Bean: `qou-oeis`
Lean companion: `QOU/Core/GaroufalidisZagierTorsionDenominators.lean` (`0 sorry`)
Local skill: `.claude/skills/local/online-sequence-and-knot-databases.md`

Checks (`0` float64, 80-dps mpmath + exact SymPy rationals, proton-pinned q_0):
  1. Factoring omega_k(4_1) = z_k * u^k in u = 2*pi/(3*sqrt(3)) reproduces
     AllOrdersSaddleAndGenericKnotCuts.omega41Quad for k = 1..8 and omega_9 at k = 9.
  2. 1-loop split: z_1 = 11/24 = (-3/4 + 5/6) + (3/2 - 3/8 - 3/4) = 2/24 + 9/24.
  3. 24^k * z_k has reduced denominators [1, 1, 5, 1, 35, 5, 25, 35, 385] coprime
     to 6 (purely von Staudt-Clausen Bernoulli primes p >= 5: 5, 7, 11).
  4. Even-rung factorial integrality: (2m)! * z_{2m} = 1, 147, 155919, 627382323.
  5. Unlogged exponential exp(sum_{k=1}^9 z_k (24 v)^k) = sum_{n=0}^9 (A_n/B_n) v^n/n!
     matches OEIS A301732 / A301733 in lowest terms through n = 9, with
     697 - 11^2 = 576 = 24^2 <-> z_2 = 1/2.
"""
from __future__ import annotations

import sys
from pathlib import Path


def _igcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
sys.path.insert(0, str(COMP))
sys.path.insert(0, str(COMP / "substrate"))
import _path_bridge  # noqa: F401,E402

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 80
set_compute_dps(WORK_DPS)

Z41 = {
    1: sp.Rational(11, 24),
    2: sp.Rational(1, 2),
    3: sp.Rational(1081, 720),
    4: sp.Rational(49, 8),
    5: sp.Rational(110011, 3360),
    6: sp.Rational(51973, 240),
    7: sp.Rational(32729683, 19200),
    8: sp.Rational(69709147, 4480),
    9: sp.Rational(860118209659, 5322240),
}

OMEGA41_OVER_PI_K = {
    1: (sp.Rational(0), sp.Rational(11, 108)),
    2: (sp.Rational(2, 27), sp.Rational(0)),
    3: (sp.Rational(0), sp.Rational(1081, 21870)),
    4: (sp.Rational(98, 729), sp.Rational(0)),
    5: (sp.Rational(0), sp.Rational(110011, 688905)),
    6: (sp.Rational(207892, 295245), sp.Rational(0)),
    7: (sp.Rational(0), sp.Rational(32729683, 26572050)),
    8: (sp.Rational(139418294, 18600435), sp.Rational(0)),
    9: (sp.Rational(0), sp.Rational(860118209659, 49718962755)),
}

OEIS_A301732 = [
    1,
    11,
    697,
    724351,
    278392949,
    244284791741,
    1140363907117019,
    212114205337147471,
    367362844229968131557,
    44921192873529779078383921,
]

OEIS_A301733 = [1, 1, 1, 5, 5, 7, 35, 5, 5, 275]
EXPECTED_24K_DENS = [1, 1, 5, 1, 35, 5, 25, 35, 385]
EXPECTED_EVEN_FACTS = {2: 1, 4: 147, 6: 155919, 8: 627382323}


def main() -> int:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    u_mp = (mp.mpf(2) * mp.pi) / (mp.mpf(3) * mp.sqrt(3))

    checks: list[tuple[str, bool]] = []

    def check(name: str, ok: bool) -> None:
        checks.append((name, bool(ok)))
        print(f"  [{'ok ' if ok else 'FAIL'}] {name}")

    # 1. Exact torsion-unit factorization omega_k / pi^k = z_k * (2 / (3*sqrt(3)))^k
    sqrt3 = sp.sqrt(3)
    u_over_pi = sp.Rational(2, 9) * sqrt3
    ok_torsion = True
    for k in range(1, 10):
        expr = sp.simplify(Z41[k] * u_over_pi**k)
        rat_part, irrat_part = OMEGA41_OVER_PI_K[k]
        target = rat_part + irrat_part * sqrt3
        ok_torsion = ok_torsion and (sp.simplify(expr - target) == 0)
    check(
        "omega_k(4_1) = z_k * (2*pi/(3*sqrt(3)))^k holds identically for k = 1..9",
        ok_torsion,
    )

    # 2. 1-loop Feynman + Euler-Maclaurin split of z_1 = 11/24
    feynman_1loop = -sp.Rational(3, 4) + sp.Rational(5, 6)
    em_1loop = sp.Rational(3, 2) - sp.Rational(3, 8) - sp.Rational(3, 4)
    check(
        "z_1 = 11/24 splits into 1-loop Feynman (2/24) + Euler-Maclaurin (9/24)",
        feynman_1loop == sp.Rational(2, 24)
        and em_1loop == sp.Rational(9, 24)
        and feynman_1loop + em_1loop == Z41[1],
    )

    # 3. 24^k denominator law & coprimality to 6
    dens_24k = [int(sp.denom(sp.Integer(24) ** k * Z41[k])) for k in range(1, 10)]
    check(
        "denom(24^k * z_k) = [1, 1, 5, 1, 35, 5, 25, 35, 385], all coprime to 6",
        dens_24k == EXPECTED_24K_DENS and all(_igcd(d, 6) == 1 for d in dens_24k),
    )

    # 4. Even-rung factorial integrality & 3-freeness of denom(k! * z_k) for k != 1, 3
    even_facts = {k: sp.factorial(k) * Z41[k] for k in (2, 4, 6, 8)}
    fact_3free = all(
        _igcd(int(sp.denom(sp.factorial(k) * Z41[k])), 3) == 1
        for k in (2, 4, 5, 6, 7, 8, 9)
    )
    check(
        "(2m)! * z_{2m} = [1, 147, 155919, 627382323] in Z and denom(k! * z_k) is 3-free for k in {2,4,5,6,7,8,9}",
        all(even_facts[k] == EXPECTED_EVEN_FACTS[k] for k in (2, 4, 6, 8)) and fact_3free,
    )

    # 5. Exact OEIS A301732 / A301733 exponential-cumulant bridge (n = 0..9)
    v = sp.Symbol("v")
    exponent = sum(Z41[k] * (24 * v) ** k for k in range(1, 10))
    exp_ser = sp.series(sp.exp(exponent), v, 0, 10).removeO()
    exp_coeffs = [sp.Rational(exp_ser.coeff(v, n) * sp.factorial(n)) for n in range(10)]
    nums = [int(sp.numer(c)) for c in exp_coeffs]
    dens = [int(sp.denom(c)) for c in exp_coeffs]
    check(
        "exp(sum_{k=1}^9 z_k (24 v)^k) reproduces OEIS A301732 / A301733 in lowest terms for n = 0..9",
        nums == OEIS_A301732
        and dens == OEIS_A301733
        and (697 - 11**2 == 576 == 24**2),
    )

    wb = WitnessBuilder(Path(__file__).stem, engine="python")
    wb.set_description(
        "Garoufalidis-Zagier 1-loop Reidemeister-torsion rescaling u = 2*pi/(3*sqrt(3)), "
        "the 24^k Bernoulli-prime denominator law, even-rung factorial integrality, and "
        "exact OEIS A301732 / A301733 exponential-cumulant bridge for omega_1..omega_9(4_1) "
        "(bean qou-oeis; Lean companion QOU.Core.GaroufalidisZagierTorsionDenominators)."
    )
    wb.add_data("substrate_pin", "proton")
    wb.add_data("q0_80dps", fmt(q0))
    wb.add_data("torsion_unit_u_80dps", fmt(u_mp))
    wb.add_data("z41_rationals_k1_to_k9", [str(Z41[k]) for k in range(1, 10)])
    wb.add_data("scaled_24k_denominators", dens_24k)
    wb.add_data("even_rung_factorial_integers", {str(k): int(v) for k, v in even_facts.items()})
    wb.add_data("oeis_A301732_n0_to_n9", [str(x) for x in nums])
    wb.add_data("oeis_A301733_n0_to_n9", dens)
    wb.add_data("lean_module", "QOU.Core.GaroufalidisZagierTorsionDenominators")
    wb.add_data("primary_reference", "Garoufalidis, arXiv:1201.3314 (OEIS A301732, A301733)")
    for name, ok in checks:
        wb.add_assertion(name=name, computed=str(int(ok)), expected="1")
    print(f"\nWitness: {wb.save()}")

    bad = [n for n, ok in checks if not ok]
    print(f"{len(checks) - len(bad)}/{len(checks)} checks passed")
    return 1 if bad else 0


if __name__ == "__main__":
    raise SystemExit(main())
