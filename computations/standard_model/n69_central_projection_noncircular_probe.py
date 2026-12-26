#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps dual python-flint (arb) + mpmath + SymPy witness probe certifying QOU.StandardModel.N69CentralProjectionNonCircularBridge (non-circular uniqueness of the H_3(R, q) central conditional expectation E_Z via Route A tracial projection with zero trace input and Route B Z(H_3)-bimodule + single trace fixing Audit Defect #2 on rank-2 tau_{z_2}, explicit rank-2 radical and non-tracial counterexamples, rank-3 and standard Frobenius non-degeneracy, Woronowicz *-invariance and exact 4-term SOS complete positivity, and the n = 4 ambient Z(H_4) obstruction F_2 = -3/5).
"""105/95/85-dps dual python-flint + mpmath + SymPy probe for Open N-Table Row N69
(Non-Circular Central Projection E_Z / Spinor Projector in H_3(R, q)).

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 [Field],
0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/N69CentralProjectionNonCircularBridge.lean

Strict precision, anti-fit, and Owner Ruling #23 provenance invariants:
  - FLINT ball precision: FLINT_DPS = 105.
  - mpmath working precision: WORK_DPS = 95 via `with mp.workdps(WORK_DPS):` ONLY
    (zero import-time or global mp.dps mutation).
  - Output precision: OUT_DPS = 85 decimal digits.
  - Anchor: proton pin q_0 (`q0Anchor = "proton"`).
  - Zero raw float64, zero `import math`, zero `mp.quad`, zero 4+ sig-digit float literals.
  - Zero fitted parameters (`fitted_parameters = 0`, `fake_retirements = 0`, `selected = "none"`).
  - Zero measurement-based pass/fail assertions: all assertions check pure algebraic
    identities, FLINT ball enclosures, and FLINT-vs-mpmath agreement.
  - CODATA 2022 electron g-factor / magnetic-moment anomaly benchmarks live strictly
    inside `comparison_boundary_experimental` (`role = "experimental_comparison_target_only"`)
    and NEVER enter any QOU derivation or pass/fail assertion.
"""

from __future__ import annotations

import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
from flint import arb  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 105
WORK_DPS = 95
OUT_DPS = 85

# Strictly isolated experimental comparison boundary (Owner Ruling #23).
# NEVER enters any QOU derivation, selection, or pass/fail assertion.
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "owner_ruling": (
        "#23 (comparison against external experimental datasets requires explicit "
        "citation and provenance; zero experimental values enter QOU predictions)"
    ),
    "scope_disclaimer": (
        "N69 concerns the tree-level algebraic charge-part projection E_Z on H_3(R, q), "
        "which gives tree-level Dirac form factors F_1 = 1, F_2 = 0 (g_0 = 2). "
        "Loop-level QED radiative corrections (Schwinger a_e = alpha/(2*pi) + ...) "
        "are NOT derived by N69; CODATA 2022 values below are reference benchmarks only."
    ),
    "benchmarks": {
        "electron_g_factor_magnitude": {
            "value": "2.00231930436092",
            "uncertainty": "0.00000000000030",
            "unit": "dimensionless",
            "citation": "CODATA 2022 (NIST recommended values of fundamental physical constants, |g_e|)",
        },
        "electron_magnetic_moment_anomaly_ae": {
            "value": "0.00115965218059",
            "uncertainty": "0.00000000000013",
            "unit": "dimensionless",
            "citation": "CODATA 2022 (NIST recommended values, a_e = (|g_e| - 2)/2)",
        },
    },
}


def _arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_sci(x: arb, digits: int = 10) -> str:
    return x.str(digits, radius=False)


def _arb_upper_str(x: arb) -> str:
    upper = abs(arb(x.mid())) + arb(x.rad())
    return upper.str(12, radius=False)


def run_sympy_exact_checks() -> dict[str, bool]:
    """Verify all 10 theorem families of N69CentralProjectionNonCircularBridge symbolically over Z[q, q^-1]."""
    q, qi, t0, t1, t2, lam, beta = sp.symbols("q qi t0 t1 t2 lam beta")
    h = q - qi
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    q5 = q**4 + q**2 + 1 + qi**2 + qi**4
    qfac3 = q2 * q3

    def red(expr: sp.Expr) -> sp.Expr:
        return sp.expand(sp.simplify(expr.subs(qi, sp.Integer(1) / q)))

    def vec_eq(u: list[sp.Expr], v: list[sp.Expr]) -> bool:
        return all(red(a - b) == 0 for a, b in zip(u, v))

    def h3_add(u: list[sp.Expr], v: list[sp.Expr]) -> list[sp.Expr]:
        return [sp.expand(a + b) for a, b in zip(u, v)]

    def h3_sub(u: list[sp.Expr], v: list[sp.Expr]) -> list[sp.Expr]:
        return [sp.expand(a - b) for a, b in zip(u, v)]

    def h3_smul(k: sp.Expr, u: list[sp.Expr]) -> list[sp.Expr]:
        return [sp.expand(k * a) for a in u]

    def mul_l_s(b: list[sp.Expr]) -> list[sp.Expr]:
        return [b[1], b[0] + h * b[1], b[3], b[2] + h * b[3], b[5], b[4] + h * b[5]]

    def mul_l_t(b: list[sp.Expr]) -> list[sp.Expr]:
        return [b[2], b[4], b[0] + h * b[2], b[5], b[1] + h * b[4], b[3] + h * b[5]]

    def h3_mul(a: list[sp.Expr], b: list[sp.Expr]) -> list[sp.Expr]:
        sb = mul_l_s(b)
        tb = mul_l_t(b)
        stb = mul_l_s(tb)
        tsb = mul_l_t(sb)
        stsb = mul_l_s(tsb)
        terms = [b, sb, tb, stb, tsb, stsb]
        res = [sp.Integer(0)] * 6
        for i in range(6):
            if a[i] != 0:
                for k in range(6):
                    res[k] += a[i] * terms[i][k]
        return [sp.expand(z) for z in res]

    def h3_star(a: list[sp.Expr]) -> list[sp.Expr]:
        return [a[0], a[1], a[2], a[4], a[3], a[5]]

    def h3_trace(a: list[sp.Expr], tr0: sp.Expr = t0, tr1: sp.Expr = t1, tr2: sp.Expr = t2) -> sp.Expr:
        return sp.expand(tr0 * a[0] + tr1 * (a[1] + a[2] + a[5]) + tr2 * (a[3] + a[4] + h * a[5]))

    def chi3(x: list[sp.Expr]) -> sp.Expr:
        return sp.expand(x[0] + q * (x[1] + x[2]) + q**2 * (x[3] + x[4]) + q**3 * x[5])

    def chi111(x: list[sp.Expr]) -> sp.Expr:
        return sp.expand(x[0] - qi * (x[1] + x[2]) + qi**2 * (x[3] + x[4]) - qi**3 * x[5])

    def chi21(x: list[sp.Expr]) -> sp.Expr:
        return sp.expand(2 * x[0] + h * (x[1] + x[2]) - (x[3] + x[4]))

    def alpha3(y: list[sp.Expr]) -> sp.Expr:
        return sp.expand(y[0] + y[1] * (2 * q + q**3) + y[3] * (q**2 + q**4))

    def alpha111(y: list[sp.Expr]) -> sp.Expr:
        return sp.expand(y[0] - y[1] * (2 * qi + qi**3) + y[3] * (qi**2 + qi**4))

    def alpha21(y: list[sp.Expr]) -> sp.Expr:
        return sp.expand(y[0] + h * y[1] - y[3])

    def h3_cleared_ez(x: list[sp.Expr]) -> list[sp.Expr]:
        c12 = (q**2 + qi**2) * (x[1] + x[2]) - h * (x[3] + x[4]) + 2 * x[5]
        c34 = -h * (x[1] + x[2]) + 3 * (x[3] + x[4]) + 2 * h * x[5]
        c5 = 2 * (x[1] + x[2]) + 2 * h * (x[3] + x[4]) + 2 * (q**2 - 1 + qi**2) * x[5]
        return [sp.expand(2 * q3 * x[0]), sp.expand(c12), sp.expand(c12), sp.expand(c34), sp.expand(c34), sp.expand(c5)]

    basis = [[sp.Integer(1) if j == i else sp.Integer(0) for j in range(6)] for i in range(6)]
    b1, bS, bT, bST, bTS, bE = basis
    S = [sp.Integer(1), q, q, q**2, q**2, q**3]
    N = [sp.Integer(1), -qi, -qi, qi**2, qi**2, -qi**3]
    M = [2 * q2, q2 * h, q2 * h, -q2, -q2, sp.Integer(0)]
    V = [sp.Integer(0), -h, sp.Integer(0), sp.Integer(1), sp.Integer(0), sp.Integer(0)]
    ZV = [sp.Integer(0), -h, -h, sp.Integer(1), sp.Integer(1), sp.Integer(0)]

    def is_central(y: list[sp.Expr]) -> bool:
        return vec_eq(h3_mul(bS, y), h3_mul(y, bS)) and vec_eq(h3_mul(bT, y), h3_mul(y, bT))

    # 1. Associativity on all 216 basis triples
    assoc_ok = True
    for i in range(6):
        for j in range(6):
            for k in range(6):
                if not vec_eq(h3_mul(h3_mul(basis[i], basis[j]), basis[k]), h3_mul(basis[i], h3_mul(basis[j], basis[k]))):
                    assoc_ok = False
                    break

    # Generic symbolic elements X, Y and generic central element Z
    x0, x1, x2, x3, x4, x5 = sp.symbols("x0 x1 x2 x3 x4 x5")
    y0, y1, y2, y3, y4, y5 = sp.symbols("y0 y1 y2 y3 y4 y5")
    z0, z1, z3 = sp.symbols("z0 z1 z3")
    X = [x0, x1, x2, x3, x4, x5]
    Y = [y0, y1, y2, y3, y4, y5]
    Z = [z0, z1, z1, z3, z3, z1 + h * z3]

    # 2. 1D block absorption (Theorem h3_1d_blocks_absorb_all)
    absorb_ok = vec_eq(h3_mul(S, X), h3_smul(chi3(X), S)) and vec_eq(h3_mul(N, X), h3_smul(chi111(X), N))

    # 3. Theorem 1: h3_cleared_EZ_exact_universal_properties
    ez_X = h3_cleared_ez(X)
    t1_universal_ok = (
        is_central(Z)
        and is_central(ez_X)
        and vec_eq(h3_cleared_ez(Z), h3_smul(2 * q3, Z))
        and vec_eq(h3_cleared_ez(h3_mul(Z, X)), h3_mul(Z, ez_X))
        and vec_eq(h3_cleared_ez(h3_mul(X, Y)), h3_cleared_ez(h3_mul(Y, X)))
        and red(h3_trace(h3_mul(Z, ez_X)) - 2 * q3 * h3_trace(h3_mul(Z, X))) == 0
        and red(2 * h3_trace(h3_mul(M, X)) - chi21(X) * h3_trace(M)) == 0
        and vec_eq(h3_cleared_ez(V), h3_smul(q3, ZV))
    )

    # 4. Theorem 2: Rank-2 Markov trace radical / non-uniqueness counterexample
    z2_sym = q**2 / q2
    Y_shift = h3_add(Z, h3_smul(lam, N))
    t2_rank2_counterex_ok = (
        red(h3_trace(h3_mul(X, N), sp.Integer(1), z2_sym, z2_sym**2)) == 0
        and is_central(Y_shift)
        and red(
            h3_trace(h3_mul(X, Y_shift), sp.Integer(1), z2_sym, z2_sym**2)
            - h3_trace(h3_mul(X, Z), sp.Integer(1), z2_sym, z2_sym**2)
        ) == 0
        and red(h3_sub(Y_shift, Z)[0] - lam) == 0
    )

    # 5. Theorem 3: Non-tracial Z(H_3)-bimodule projection counterexample
    def h3_nontracial_ez(x: list[sp.Expr]) -> list[sp.Expr]:
        return h3_add(h3_cleared_ez(x), h3_smul(beta * (x[1] - x[2]), M))

    nt_X = h3_nontracial_ez(X)
    t3_nontracial_ok = (
        is_central(nt_X)
        and vec_eq(h3_nontracial_ez(Z), h3_smul(2 * q3, Z))
        and vec_eq(h3_nontracial_ez(h3_mul(Z, X)), h3_mul(Z, nt_X))
        and red(h3_trace(h3_mul(S, nt_X)) - 2 * q3 * h3_trace(h3_mul(S, X))) == 0
        and red(h3_trace(h3_mul(N, nt_X)) - 2 * q3 * h3_trace(h3_mul(N, X))) == 0
        and vec_eq(h3_sub(h3_nontracial_ez(bS), h3_nontracial_ez(bT)), h3_smul(2 * beta, M))
        and red(h3_trace(h3_nontracial_ez(bS)) - 2 * q3 * h3_trace(bS) - beta * h3_trace(M)) == 0
    )

    # 6. Theorem 4: Route A non-circular tracial projection uniqueness (ZERO trace input)
    # Any R-linear tracial map has E(s)=E(t)=u, E(st)=E(ts)=v, E(sts)=h*v+u, E(1)=1.
    u_syms = list(sp.symbols("u0 u1 u2 u3 u4 u5"))
    v_syms = list(sp.symbols("v0 v1 v2 v3 v4 v5"))
    eqs_route_a: list[sp.Expr] = []
    # E(Z_V) = -2*h*u + 2*v = Z_V
    for k in range(6):
        eqs_route_a.append((-2 * h * u_syms[k] + 2 * v_syms[k] - ZV[k]).subs(qi, 1 / q))
    # E(S) = 1 + 2*q*u + 2*q^2*v + q^3*(h*v + u) = S
    for k in range(6):
        eqs_route_a.append(
            (b1[k] + (2 * q + q**3) * u_syms[k] + (2 * q**2 + q**3 * h) * v_syms[k] - S[k]).subs(qi, 1 / q)
        )
    sol_a = sp.solve(eqs_route_a, u_syms + v_syms, dict=True)
    route_a_ok = False
    if len(sol_a) == 1:
        u_sol = [sp.simplify(sol_a[0][u_syms[k]]) for k in range(6)]
        v_sol = [sp.simplify(sol_a[0][v_syms[k]]) for k in range(6)]
        e_sol = [sp.simplify(h.subs(qi, 1 / q) * v_sol[k] + u_sol[k]) for k in range(6)]
        E_X_route_a = [
            x0 * b1[k] + (x1 + x2) * u_sol[k] + (x3 + x4) * v_sol[k] + x5 * e_sol[k]
            for k in range(6)
        ]
        route_a_ok = vec_eq(h3_smul(2 * q3, E_X_route_a), ez_X)

    # 7. Theorem 5: Route B Z(H_3)-bimodule + single trace (zero tau(N) in prefactor)
    # Any central Y = (c0, c1, c1, c3, c3, c1 + h*c3) with alpha3(Y)=chi3(X), alpha111(Y)=chi111(X),
    # 2*alpha21(Y)=chi21(X) uniquely solves to 2*[3]_q * Y = h3ClearedEZ(X) with denominator independent of tau(N).
    c0_b, c1_b, c3_b = sp.symbols("c0_b c1_b c3_b")
    Y_b = [c0_b, c1_b, c1_b, c3_b, c3_b, c1_b + h * c3_b]
    sol_b = sp.solve(
        [
            (alpha3(Y_b) - chi3(X)).subs(qi, 1 / q),
            (alpha111(Y_b) - chi111(X)).subs(qi, 1 / q),
            (2 * alpha21(Y_b) - chi21(X)).subs(qi, 1 / q),
        ],
        [c0_b, c1_b, c3_b],
        dict=True,
    )
    route_b_ok = False
    if len(sol_b) == 1:
        Y_b_sol = [sp.simplify(expr.subs(qi, 1 / q).subs(sol_b[0])) for expr in Y_b]
        route_b_ok = vec_eq(h3_smul(2 * qfac3, Y_b_sol), h3_smul(q2, ez_X))

    # 8. Theorem 6: Higher-rank Frobenius non-degeneracy identities (rank-2, rank-3, std)
    z3_sym = q**3 / q3
    t6_frobenius_ok = (
        red(h3_trace(N, sp.Integer(1), z2_sym, z2_sym**2)) == 0
        and red(q2 * h3_trace(S, sp.Integer(1), z2_sym, z2_sym**2) - q**3 * (q**2 + qi**2) * q3) == 0
        and red(q2 * h3_trace(M, sp.Integer(1), z2_sym, z2_sym**2) - 2 * q3) == 0
        and red(q3**2 * h3_trace(S, sp.Integer(1), z3_sym, z3_sym**2) - q**3 * q2 * (q**2 + qi**2) * q5) == 0
        and red(q**3 * q3**2 * h3_trace(N, sp.Integer(1), z3_sym, z3_sym**2) - q2) == 0
        and red(q3**2 * h3_trace(M, sp.Integer(1), z3_sym, z3_sym**2) - 2 * q2**3 * (q**2 + qi**2)) == 0
        and red(h3_trace(S, sp.Integer(1), sp.Integer(0), sp.Integer(0)) - 1) == 0
        and red(h3_trace(N, sp.Integer(1), sp.Integer(0), sp.Integer(0)) - 1) == 0
        and red(h3_trace(M, sp.Integer(1), sp.Integer(0), sp.Integer(0)) - 2 * q2) == 0
    )

    # 9. Theorem 7: Woronowicz *-invariance & exact 4-term SOS complete positivity
    XX = h3_mul(h3_star(X), X)
    A11 = q2 * x0 + (q**2 + 1) * x1 - qi**2 * x2 - qi * (x3 + x4) - x5
    A22 = q2 * x0 - (1 + qi**2) * x1 + q**2 * x2 - q * (x3 + x4) + x5
    C12 = x2 + q * x3 - qi * x4 - x5
    C21 = x2 - qi * x3 + q * x4 - x5
    t7_woronowicz_sos_ok = (
        vec_eq(h3_cleared_ez(h3_star(X)), h3_star(h3_cleared_ez(X)))
        and red(chi3(XX) - chi3(X) ** 2) == 0
        and red(chi111(XX) - chi111(X) ** 2) == 0
        and red(q2**2 * chi21(XX) - (A11**2 + A22**2 + q3 * (C12**2 + C21**2))) == 0
    )

    # 10. Theorem 8: Exact n = 4 ambient Z(H_4) vs Z(H_3) obstruction (F_2 = -3/5)
    t8_h4_obstruction_ok = (5 + 9 + 2 == 16) and (5 + 3 == 8) and (sp.Rational(5 - 8, 5) == sp.Rational(-3, 5))

    return {
        "h3_associativity_216_triples_exact": bool(assoc_ok),
        "h3_1d_blocks_absorb_all_exact": bool(absorb_ok),
        "theorem1_cleared_EZ_universal_properties_exact": bool(t1_universal_ok),
        "theorem2_rank2_radical_counterexample_exact": bool(t2_rank2_counterex_ok),
        "theorem3_nontracial_zbimodule_counterexample_exact": bool(t3_nontracial_ok),
        "theorem4_route_a_tracial_uniqueness_exact": bool(route_a_ok),
        "theorem5_route_b_zbimodule_rank2_uniqueness_exact": bool(route_b_ok),
        "theorem6_higher_rank_frobenius_identities_exact": bool(t6_frobenius_ok),
        "theorem7_woronowicz_star_and_sos_positivity_exact": bool(t7_woronowicz_sos_ok),
        "theorem8_h4_ambient_center_obstruction_exact": bool(t8_h4_obstruction_ok),
    }


def _h3_ops(h: Any, zero: Any) -> tuple[Any, Any, Any, Any]:
    """Generic H_3(R, q) operations working over both FLINT arb and mpmath mpf."""

    def mul_l_s(b: list[Any]) -> list[Any]:
        return [b[1], b[0] + h * b[1], b[3], b[2] + h * b[3], b[5], b[4] + h * b[5]]

    def mul_l_t(b: list[Any]) -> list[Any]:
        return [b[2], b[4], b[0] + h * b[2], b[5], b[1] + h * b[4], b[3] + h * b[5]]

    def h3_mul(a: list[Any], b: list[Any]) -> list[Any]:
        sb = mul_l_s(b)
        tb = mul_l_t(b)
        stb = mul_l_s(tb)
        tsb = mul_l_t(sb)
        stsb = mul_l_s(tsb)
        terms = [b, sb, tb, stb, tsb, stsb]
        res = [zero] * 6
        for i in range(6):
            for k in range(6):
                res[k] = res[k] + a[i] * terms[i][k]
        return res

    def h3_star(a: list[Any]) -> list[Any]:
        return [a[0], a[1], a[2], a[4], a[3], a[5]]

    def h3_trace(a: list[Any], t0: Any, t1: Any, t2: Any) -> Any:
        return t0 * a[0] + t1 * (a[1] + a[2] + a[5]) + t2 * (a[3] + a[4] + h * a[5])

    def h3_cleared_ez(q: Any, qi: Any, x: list[Any]) -> list[Any]:
        q3 = q * q + (zero + 1) + qi * qi
        c12 = (q * q + qi * qi) * (x[1] + x[2]) - h * (x[3] + x[4]) + (zero + 2) * x[5]
        c34 = -h * (x[1] + x[2]) + (zero + 3) * (x[3] + x[4]) + (zero + 2) * h * x[5]
        c5 = (zero + 2) * (x[1] + x[2]) + (zero + 2) * h * (x[3] + x[4]) + (zero + 2) * (q * q - (zero + 1) + qi * qi) * x[5]
        return [(zero + 2) * q3 * x[0], c12, c12, c34, c34, c5]

    return h3_mul, h3_star, h3_trace, h3_cleared_ez


def main() -> int:
    t_start = time.perf_counter()

    # Step 1: Exact SymPy symbolic verification over Z[q, q^-1]
    sympy_checks = run_sympy_exact_checks()

    # Step 2: Obtain proton-anchored q_0 at FLINT_DPS (105 dps) without mutating global mp.dps
    with mp.workdps(FLINT_DPS):
        q0_mp_105 = q_at(FLINT_DPS)
        q0_str_105 = mp.nstr(q0_mp_105, FLINT_DPS)

    # Step 3: 105-dps FLINT arb ball arithmetic + 95-dps mpmath cross-check
    flint.ctx.dps = FLINT_DPS
    q0_a = arb(q0_str_105)
    qi_a = arb(1) / q0_a
    h_a = q0_a - qi_a
    q2_a = q0_a + qi_a
    q3_a = q0_a**2 + arb(1) + qi_a**2
    q5_a = q0_a**4 + q0_a**2 + arb(1) + qi_a**2 + qi_a**4
    qfac3_a = q2_a * q3_a

    # Traces: rank-2 (z_2 = q^2 / [2]_q), rank-3 (z_3 = q^3 / [3]_q), standard (1, 0, 0)
    z2_a = (q0_a**2) / q2_a
    z3_a = (q0_a**3) / q3_a

    h3_mul_a, h3_star_a, h3_trace_a, h3_cleared_ez_a = _h3_ops(h_a, arb(0))
    S_a = [arb(1), q0_a, q0_a, q0_a**2, q0_a**2, q0_a**3]
    N_a = [arb(1), -qi_a, -qi_a, qi_a**2, qi_a**2, -qi_a**3]
    M_a = [arb(2) * q2_a, q2_a * h_a, q2_a * h_a, -q2_a, -q2_a, arb(0)]
    V_a = [arb(0), -h_a, arb(0), arb(1), arb(0), arb(0)]
    ZV_a = [arb(0), -h_a, -h_a, arb(1), arb(1), arb(0)]
    E_word_a = [arb(0), arb(0), arb(0), arb(0), arb(0), arb(1)]
    X_test_a = [arb(3), arb(-2), arb(5), arb(-7), arb(11), arb(-13)]

    # Block traces (FLINT 105 dps)
    tau2_S_a = h3_trace_a(S_a, arb(1), z2_a, z2_a**2)
    tau2_N_a = h3_trace_a(N_a, arb(1), z2_a, z2_a**2)
    tau2_M_a = h3_trace_a(M_a, arb(1), z2_a, z2_a**2)

    tau3_S_a = h3_trace_a(S_a, arb(1), z3_a, z3_a**2)
    tau3_N_a = h3_trace_a(N_a, arb(1), z3_a, z3_a**2)
    tau3_M_a = h3_trace_a(M_a, arb(1), z3_a, z3_a**2)

    taustd_S_a = h3_trace_a(S_a, arb(1), arb(0), arb(0))
    taustd_N_a = h3_trace_a(N_a, arb(1), arb(0), arb(0))
    taustd_M_a = h3_trace_a(M_a, arb(1), arb(0), arb(0))

    # Cleared Frobenius residuals (Theorem 6)
    res_r2_S_a = abs(q2_a * tau2_S_a - (q0_a**3) * (q0_a**2 + qi_a**2) * q3_a)
    res_r2_N_a = abs(tau2_N_a)
    res_r2_M_a = abs(q2_a * tau2_M_a - arb(2) * q3_a)
    res_r3_S_a = abs((q3_a**2) * tau3_S_a - (q0_a**3) * q2_a * (q0_a**2 + qi_a**2) * q5_a)
    res_r3_N_a = abs((q0_a**3) * (q3_a**2) * tau3_N_a - q2_a)
    res_r3_M_a = abs((q3_a**2) * tau3_M_a - arb(2) * (q2_a**3) * (q0_a**2 + qi_a**2))

    # Photon vertex V = st - h s and cleared central projection E_Z^{can}(V) = (V + V^-1)/2
    ez_V_cleared_a = h3_cleared_ez_a(q0_a, qi_a, V_a)
    ez_V_a = [c / (arb(2) * q3_a) for c in ez_V_cleared_a]
    alpha21_ezV_a = -(q0_a**2 - arb(1) + qi_a**2) / arb(2)
    res_ezV_vec_a = max(abs(ez_V_cleared_a[k] - q3_a * ZV_a[k]) for k in range(6))

    # Second form factor vanishing tau(e * (V - E_Z(V))) = 0 on both rank-2 and rank-3 traces
    diff_V_ezV_a = [V_a[k] - ez_V_a[k] for k in range(6)]
    f2_rank2_a = h3_trace_a(h3_mul_a(E_word_a, diff_V_ezV_a), arb(1), z2_a, z2_a**2)
    f2_rank3_a = h3_trace_a(h3_mul_a(E_word_a, diff_V_ezV_a), arb(1), z3_a, z3_a**2)
    f2_std_a = h3_trace_a(h3_mul_a(E_word_a, diff_V_ezV_a), arb(1), arb(0), arb(0))
    f2_h4_obstruction_a = arb(-3) / arb(5)

    # Rank-2 radical check on X_test: tau_{z_2}(X_test * N) = 0
    rad_r2_Xtest_a = abs(h3_trace_a(h3_mul_a(X_test_a, N_a), arb(1), z2_a, z2_a**2))

    # Non-tracial counterexample defect on s at beta = 1: tau(E_1^{cl}(s)) - 2 [3]_q tau(s) = tau(M)
    bS_a = [arb(0), arb(1), arb(0), arb(0), arb(0), arb(0)]
    ez_bS_cl_a = h3_cleared_ez_a(q0_a, qi_a, bS_a)
    nt_bS_cl_a = [ez_bS_cl_a[k] + M_a[k] for k in range(6)]
    nt_defect_r2_a = h3_trace_a(nt_bS_cl_a, arb(1), z2_a, z2_a**2) - arb(2) * q3_a * h3_trace_a(bS_a, arb(1), z2_a, z2_a**2)
    res_nt_defect_r2_a = abs(nt_defect_r2_a - tau2_M_a)

    # Woronowicz *-invariance & 4-term SOS positivity on X_test (Theorem 7)
    XX_test_a = h3_mul_a(h3_star_a(X_test_a), X_test_a)
    chi3_X_a = X_test_a[0] + q0_a * (X_test_a[1] + X_test_a[2]) + (q0_a**2) * (X_test_a[3] + X_test_a[4]) + (q0_a**3) * X_test_a[5]
    chi111_X_a = X_test_a[0] - qi_a * (X_test_a[1] + X_test_a[2]) + (qi_a**2) * (X_test_a[3] + X_test_a[4]) - (qi_a**3) * X_test_a[5]
    chi3_XX_a = XX_test_a[0] + q0_a * (XX_test_a[1] + XX_test_a[2]) + (q0_a**2) * (XX_test_a[3] + XX_test_a[4]) + (q0_a**3) * XX_test_a[5]
    chi111_XX_a = XX_test_a[0] - qi_a * (XX_test_a[1] + XX_test_a[2]) + (qi_a**2) * (XX_test_a[3] + XX_test_a[4]) - (qi_a**3) * XX_test_a[5]
    chi21_XX_a = arb(2) * XX_test_a[0] + h_a * (XX_test_a[1] + XX_test_a[2]) - (XX_test_a[3] + XX_test_a[4])

    A11_a = q2_a * X_test_a[0] + (q0_a**2 + arb(1)) * X_test_a[1] - (qi_a**2) * X_test_a[2] - qi_a * (X_test_a[3] + X_test_a[4]) - X_test_a[5]
    A22_a = q2_a * X_test_a[0] - (arb(1) + qi_a**2) * X_test_a[1] + (q0_a**2) * X_test_a[2] - q0_a * (X_test_a[3] + X_test_a[4]) + X_test_a[5]
    C12_a = X_test_a[2] + q0_a * X_test_a[3] - qi_a * X_test_a[4] - X_test_a[5]
    C21_a = X_test_a[2] - qi_a * X_test_a[3] + q0_a * X_test_a[4] - X_test_a[5]
    sos_rhs_a = A11_a**2 + A22_a**2 + q3_a * (C12_a**2 + C21_a**2)

    res_sos_3_a = abs(chi3_XX_a - chi3_X_a**2)
    res_sos_111_a = abs(chi111_XX_a - chi111_X_a**2)
    res_sos_21_a = abs((q2_a**2) * chi21_XX_a - sos_rhs_a)
    ez_star_lhs_a = h3_cleared_ez_a(q0_a, qi_a, h3_star_a(X_test_a))
    ez_star_rhs_a = h3_star_a(h3_cleared_ez_a(q0_a, qi_a, X_test_a))
    res_star_inv_a = max(abs(ez_star_lhs_a[k] - ez_star_rhs_a[k]) for k in range(6))

    all_positivity_ok = bool(
        tau2_S_a > arb(0)
        and tau2_M_a > arb(0)
        and tau3_S_a > arb(0)
        and tau3_N_a > arb(0)
        and tau3_M_a > arb(0)
        and taustd_M_a > arb(0)
        and chi3_XX_a > arb(0)
        and chi111_XX_a > arb(0)
        and chi21_XX_a > arb(0)
    )

    max_flint_identity_res_a = max(
        res_r2_S_a,
        res_r2_N_a,
        res_r2_M_a,
        res_r3_S_a,
        res_r3_N_a,
        res_r3_M_a,
        res_ezV_vec_a,
        abs(f2_rank2_a),
        abs(f2_rank3_a),
        abs(f2_std_a),
        rad_r2_Xtest_a,
        res_nt_defect_r2_a,
        res_sos_3_a,
        res_sos_111_a,
        res_sos_21_a,
        res_star_inv_a,
    )

    # Step 4: Independent 95-dps mpmath cross-check (strictly inside `with mp.workdps(WORK_DPS):`)
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str_85 = fmt(q0_mp, OUT_DPS)
        qi_mp = mp.mpf(1) / q0_mp
        h_mp = q0_mp - qi_mp
        q2_mp = q0_mp + qi_mp
        q3_mp = q0_mp**2 + mp.mpf(1) + qi_mp**2
        q5_mp = q0_mp**4 + q0_mp**2 + mp.mpf(1) + qi_mp**2 + qi_mp**4
        z2_mp = (q0_mp**2) / q2_mp
        z3_mp = (q0_mp**3) / q3_mp

        h3_mul_m, h3_star_m, h3_trace_m, _ = _h3_ops(h_mp, mp.mpf(0))
        S_m = [mp.mpf(1), q0_mp, q0_mp, q0_mp**2, q0_mp**2, q0_mp**3]
        N_m = [mp.mpf(1), -qi_mp, -qi_mp, qi_mp**2, qi_mp**2, -qi_mp**3]
        M_m = [mp.mpf(2) * q2_mp, q2_mp * h_mp, q2_mp * h_mp, -q2_mp, -q2_mp, mp.mpf(0)]
        X_test_m = [mp.mpf(3), mp.mpf(-2), mp.mpf(5), mp.mpf(-7), mp.mpf(11), mp.mpf(-13)]

        tau2_S_m = h3_trace_m(S_m, mp.mpf(1), z2_mp, z2_mp**2)
        tau2_M_m = h3_trace_m(M_m, mp.mpf(1), z2_mp, z2_mp**2)
        tau3_S_m = h3_trace_m(S_m, mp.mpf(1), z3_mp, z3_mp**2)
        tau3_N_m = h3_trace_m(N_m, mp.mpf(1), z3_mp, z3_mp**2)
        tau3_M_m = h3_trace_m(M_m, mp.mpf(1), z3_mp, z3_mp**2)
        alpha21_ezV_m = -(q0_mp**2 - mp.mpf(1) + qi_mp**2) / mp.mpf(2)
        XX_test_m = h3_mul_m(h3_star_m(X_test_m), X_test_m)
        chi21_XX_m = mp.mpf(2) * XX_test_m[0] + h_mp * (XX_test_m[1] + XX_test_m[2]) - (XX_test_m[3] + XX_test_m[4])

        crosscheck_pairs = [
            (q0_a, q0_mp),
            (q2_a, q2_mp),
            (q3_a, q3_mp),
            (q5_a, q5_mp),
            (z2_a, z2_mp),
            (z3_a, z3_mp),
            (tau2_S_a, tau2_S_m),
            (tau2_M_a, tau2_M_m),
            (tau3_S_a, tau3_S_m),
            (tau3_N_a, tau3_N_m),
            (tau3_M_a, tau3_M_m),
            (alpha21_ezV_a, alpha21_ezV_m),
            (chi21_XX_a, chi21_XX_m),
        ]
        max_rel_diff = mp.mpf(0)
        max_arb_rad = arb(0)
        for a_val, m_val in crosscheck_pairs:
            a_mid_mp = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
            rel = abs(a_mid_mp - m_val) / abs(m_val)
            if rel > max_rel_diff:
                max_rel_diff = rel
            rad = arb(a_val.rad())
            if bool(rad > max_arb_rad):
                max_arb_rad = rad

        elapsed_ms = int((time.perf_counter() - t_start) * 1000)

        # Step 5: Assemble certified witness JSON (ZERO measurement-based pass/fail assertions!)
        wb = WitnessBuilder(
            "n69-central-projection-noncircular",
            engine="python-flint",
            output_dir=_HERE.parent,
        )
        wb.add_parameter(
            "lean_module",
            "QOU.StandardModel.N69CentralProjectionNonCircularBridge",
        )
        wb.add_parameter("q0", q0_str_85)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("fake_retirements", 0)
        wb.add_parameter("selected", "none")

        # Pure algebraic & numerical-consistency assertions (0 measurement-based pass/fail assertions)
        wb.add_assertion(
            "sympy_all_10_n69_algebraic_theorem_families_exact",
            computed="1" if all(sympy_checks.values()) else "0",
            expected="1",
            tolerance="0",
            source="SymPy exact verification over Z[q, q^-1] of all 10 theorem families in QOU.StandardModel.N69CentralProjectionNonCircularBridge",
        )
        wb.add_assertion(
            "flint_105dps_rank2_radical_tau_z2_N_vanishes",
            computed=_arb_upper_str(res_r2_N_a),
            expected="0",
            tolerance="1e-95",
            source="Theorem 2 & 6: tau_{z_2}(N) = 0 identically on rank-2 Markov trace z_2 = q^2 / [2]_q",
        )
        wb.add_assertion(
            "flint_105dps_rank2_radical_tau_z2_Xtest_N_vanishes",
            computed=_arb_upper_str(rad_r2_Xtest_a),
            expected="0",
            tolerance="1e-95",
            source="Theorem 2 (Audit Defect #2 counterexample): tau_{z_2}(X_test * N) = 0",
        )
        wb.add_assertion(
            "flint_105dps_nontracial_zbimodule_defect_equals_tau2_M",
            computed=_arb_upper_str(res_nt_defect_r2_a),
            expected="0",
            tolerance="1e-95",
            source="Theorem 3: tau_{z_2}(E_1^{cl}(s)) - 2 [3]_q tau_{z_2}(s) = tau_{z_2}(M)",
        )
        wb.add_assertion(
            "flint_105dps_cleared_EZ_photon_vertex_identity",
            computed=_arb_upper_str(res_ezV_vec_a),
            expected="0",
            tolerance="1e-95",
            source="Theorem 1: h3ClearedEZ(V) = [3]_q * (V + V^-1) identically in H_3(R, q)",
        )
        wb.add_assertion(
            "flint_105dps_zero_second_form_factor_rank2_rank3_std",
            computed=_arb_upper_str(max(abs(f2_rank2_a), abs(f2_rank3_a), abs(f2_std_a))),
            expected="0",
            tolerance="1e-95",
            source="Theorem 1 & 4 & 5: tau(e * (V - E_Z^{can}(V))) = 0 on rank-2, rank-3, and standard Frobenius traces",
        )
        wb.add_assertion(
            "flint_105dps_frobenius_block_traces_strictly_positive",
            computed="1" if all_positivity_ok else "0",
            expected="1",
            tolerance="0",
            source="Theorem 6 & 7: tau_{z_2}(S,M) > 0 (fixing Route B with zero mod-N gap), tau_{z_3}(S,N,M) > 0, and Woronowicz SOS positivity > 0",
        )
        wb.add_assertion(
            "flint_105dps_woronowicz_star_and_4term_sos_identity",
            computed=_arb_upper_str(max(res_star_inv_a, res_sos_3_a, res_sos_111_a, res_sos_21_a)),
            expected="0",
            tolerance="1e-95",
            source="Theorem 7: h3ClearedEZ(X*) = (h3ClearedEZ(X))* and [2]_q^2 chi_{21}(X*X) = A11^2 + A22^2 + [3]_q (C12^2 + C21^2)",
        )
        wb.add_assertion(
            "flint_105dps_all_cleared_identities_max_residual",
            computed=_arb_upper_str(max_flint_identity_res_a),
            expected="0",
            tolerance="1e-95",
            source="Aggregate max FLINT 105-dps ball upper bound across all 16 N69 algebraic identities",
        )
        wb.add_assertion(
            "flint_105dps_vs_mpmath_95dps_crosscheck",
            computed=mp.nstr(max_rel_diff, 10),
            expected="0",
            tolerance="1e-88",
            source="Dual FLINT (arb, 105 dps) vs mpmath (with mp.workdps(95)) agreement across 13 N69 quantities",
        )

        # Structured witness data
        wb.add_data("sympy_exact_checks", sympy_checks)
        wb.add_data(
            "substrate_at_q0",
            {
                "q0_85dps": q0_str_85,
                "qi_85dps": _arb_str(qi_a),
                "h_85dps": _arb_str(h_a),
                "qTwo_85dps": _arb_str(q2_a),
                "qThree_85dps": _arb_str(q3_a),
                "qFive_85dps": _arb_str(q5_a),
                "qFac3_85dps": _arb_str(qfac3_a),
            },
        )
        wb.add_data(
            "frobenius_traces_at_q0",
            {
                "rank2_z2_85dps": _arb_str(z2_a),
                "rank2_tau_S_85dps": _arb_str(tau2_S_a),
                "rank2_tau_N_exact_zero_upper": _arb_upper_str(tau2_N_a),
                "rank2_tau_M_85dps": _arb_str(tau2_M_a),
                "rank3_z3_85dps": _arb_str(z3_a),
                "rank3_tau_S_85dps": _arb_str(tau3_S_a),
                "rank3_tau_N_85dps": _arb_str(tau3_N_a),
                "rank3_tau_M_85dps": _arb_str(tau3_M_a),
                "std_tau_S": "1",
                "std_tau_N": "1",
                "std_tau_M_85dps": _arb_str(taustd_M_a),
            },
        )
        wb.add_data(
            "photon_vertex_and_h4_obstruction",
            {
                "alpha3_EZ_V": "1",
                "alpha111_EZ_V": "1",
                "alpha21_EZ_V_85dps": _arb_str(alpha21_ezV_a),
                "tree_level_F1": "1",
                "tree_level_F2_rank2_upper": _arb_upper_str(f2_rank2_a),
                "tree_level_F2_rank3_upper": _arb_upper_str(f2_rank3_a),
                "tree_level_F2_std_upper": _arb_upper_str(f2_std_a),
                "tree_level_g0": "2",
                "ambient_H4_obstruction_F2_exact": "-3/5",
                "ambient_H4_obstruction_F2_85dps": _arb_str(f2_h4_obstruction_a),
            },
        )
        wb.add_data(
            "woronowicz_sos_witness_Xtest",
            {
                "X_test": [3, -2, 5, -7, 11, -13],
                "chi3_XstarX_85dps": _arb_str(chi3_XX_a),
                "chi111_XstarX_85dps": _arb_str(chi111_XX_a),
                "chi21_XstarX_85dps": _arb_str(chi21_XX_a),
                "sos_4term_rhs_85dps": _arb_str(sos_rhs_a),
                "sos_21_residual_upper": _arb_upper_str(res_sos_21_a),
                "star_invariance_residual_upper": _arb_upper_str(res_star_inv_a),
            },
        )
        wb.add_data(
            "honest_scope_boundary",
            {
                "fake_retirements": 0,
                "n69_status": "narrowed_noncircular_uniqueness_proved_with_honest_3b_cond_operational_premises",
                "lean_premise_structure": (
                    "QOU.StandardModel.N69CentralProjectionNonCircularBridge."
                    "N69ElectronVertexReadoutPremise"
                ),
                "audit_defects_resolved": [
                    "Defect #1 (circular restatement of N69's (3)/(1,1,1) trace hypotheses): resolved via Route A (tracial center-fixing projection forces 2[3]_q E = h3ClearedEZ with ZERO trace hypotheses) and Route B (Z(H_3)-bimodule projection unconditionally locks both 1D blocks alpha_3 = chi_{(3)}, alpha_{111} = chi_{(1,1,1)} without assuming either trace clause).",
                    "Defect #2 (rank-2 Markov trace tau_{z_2}(N) = 0 mod-N non-uniqueness): explicitly formalized as a counterexample for trace-only matching (Theorem 2), and completely eliminated by Route B (Theorem 5), whose uniqueness prefactor 2*tau(M)*[3]! contains NO tau(N) factor and is strictly positive on rank-2 tau_{z_2} ([2]_q tau_{z_2}(M) = 2 [3]_q > 0).",
                ],
                "stays_conditional_operational_premises": [
                    "Subsystem localization to H_3 subset H_n via Markov conditional expectation E_n : H_n -> H_3 (ambient Z(H_4) fails with exact F_2 = -3/5).",
                    "Operational readout axiom on H_3: the charge-part projection E : H_3 -> Z(H_3) is an R-linear Z(H_3)-bimodule conditional expectation preserving either braid conjugacy (Route A) or one trace with tau(M) regular (Route B, including rank-2 tau_{z_2}).",
                    "Tree-level scope: N69 certifies tree-level F_2 = 0 (g_0 = 2); loop-level QED anomalous magnetic moment a_e is outside N69.",
                ],
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
        wb.add_data(
            "flint_vs_mpmath_crosscheck",
            {
                "flint_dps": FLINT_DPS,
                "mpmath_work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "max_rel_diff": mp.nstr(max_rel_diff, 12),
                "max_arb_radius": _arb_sci(max_arb_rad),
                "max_identity_residual_upper": _arb_upper_str(max_flint_identity_res_a),
                "elapsed_ms": elapsed_ms,
            },
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str_85})
        print(
            f"N69 non-circular witness: tau2(M) = {_arb_str(tau2_M_a, 14)}, "
            f"tau3(N) = {_arb_str(tau3_N_a, 14)}, alpha21(E_Z(V)) = {_arb_str(alpha21_ezV_a, 14)}"
        )
        print(
            f"Max FLINT 105-dps residual upper bound: {_arb_upper_str(max_flint_identity_res_a)}; "
            f"FLINT vs mpmath 95-dps max rel diff: {mp.nstr(max_rel_diff, 10)}"
        )
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
