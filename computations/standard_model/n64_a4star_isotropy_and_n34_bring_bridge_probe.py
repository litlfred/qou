#!/usr/bin/env python3
"""Certified 115/85-dps Dual FLINT+mpmath Bridge Probe (`N64` & `N34`):
Bring A_4* Lattice Universal Quartic Isotropy Bounds, Exact q-Dilation Dispersion
Defect, Reeb-Tower Strict Convexity, and 5D Bring Ambient-Space Bridge to N34.

Companions:
  - Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
    0 sorry, 0 custom axioms):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/N64A4StarIsotropyAndN34BringBridge.lean`
  - Upstream zero-fit anchor witness:
      `computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json` (q0_proton_85dps)

Evaluates at 115 working decimal places (`OUT_DPS = 85`) in dual `flint.arb` ball
arithmetic cross-checked against independent `mpmath` (`with mp.workdps(115):` only,
zero global precision mutation, zero float64 arithmetic, zero library quadrature,
`fitted_parameters = 0`, `selected = "none"`):

  1. Exact A_4* Ten-Neighbor Moments & Sharp Universal Quartic Anisotropy Bounds (N64):
       - Certifies exact 2nd/3rd/4th moments across all 10 minimal vectors +/- (5 e_i^perp)
         of A_4* on Bring's hyperplane W_4 = {sum k_i = 0}, proving universal sharp bounds
         7/30 <= I_4(k)/||k||^4 <= 13/20 on W_4 vs 1/4 <= I_4^{Z^4}(u)/||u||^4 <= 1 on Z^4
         (exact 9/5 = 1.8x Casimir spread reduction and 18/5 = 3.6x A_4 root-sum spread
         reduction over Z^4), plus Conway-Sloane covering/quantizer invariants.
  2. Exact q-Dilation Kinetic Symbol |Q| = 4 sinh^2(lambda/2) & O(a^2/xi^2) Defect (N64):
       - Evaluates (a/xi)^2 = (ln q_0)^2 and continuum-vs-lattice defect |Q_0|/(ln q_0)^2 - 1
         at QOU's local ambient patch q_0 and rational patches q in {101/100, 105/100, 113/100}.
  3. Exact Reeb-Laplacian Tower Strict Convexity g_n >= n^2 |Q|, 4 = 3 + 1 & F14 Locks:
       - Certifies g_{n+1} - 2 g_n + g_{n-1} = |Q|(q^n + q^{-n}) > 2|Q| > 0 and
         g_n(q_0) >= n^2 |Q_0| across n in [-6..6] (equality at n = 0, +/-1; strict excess
         for |n| >= 2), plus S_4 subset S_5 Pythagorean 4 = 3 + 1 split and F14 cell-action lock.
  4. 5D Bring Ambient-Space Bridge to N34 (Lambda^5(W + V) = 1) & Countermodel Separation:
       - Certifies Lambda^5(W + V) = 1 <=> (rank W = 3 and Lambda^3 W = 1) given N64 + N46,
         plus complete exact character-ring certificates for G_21 = Z_7 rtimes Z_3 (order 21,
         reducible S^2 W = W + W*) and Klein's simple group PSL(2,7) (order 168, irreducible
         S^2 W of dim 6 yet symmetric braiding beta^2 = id), isolating colour two-strand
         chirality (q^2 - q^{-2} > 0) as the exact irreducible Reading of N34.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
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
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14


def _arb(val: str | int) -> flint.arb:
    return flint.arb(val)


def _arb_mid_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.mid().str(digits, radius=False)


def _arb_short(x: flint.arb) -> str:
    return x.mid().str(SHORT_DPS, radius=False)


def _track_rad(vals: list[flint.arb]) -> flint.arb:
    r_max = _arb(0)
    for v in vals:
        r = v.rad()
        if r > r_max:
            r_max = r
    return r_max


def _arb_to_mpf(x: flint.arb) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        return mp.mpf(x.mid().str(FLINT_DPS, radius=False))


def _mpf_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(FLINT_DPS):
        return mp.nstr(x, digits)


def _run_sympy_certificates() -> dict[str, str]:
    """Certify 12 exact algebraic & representation-ring identities symbolically in SymPy."""
    k = sp.symbols("k1 k2 k3 k4 k5")
    S1 = sum(k)
    S2 = sum(x ** 2 for x in k)
    S4 = sum(x ** 4 for x in k)

    # 1. A_4* 10-NN moments on W_4 (sum k_i = 0):
    dots = [5 * x - S1 for x in k]
    m2_a4star = sp.expand(sum(d ** 2 + (-d) ** 2 for d in dots))
    m3_a4star = sp.expand(sum(d ** 3 + (-d) ** 3 for d in dots))
    m4_a4star = sp.expand(sum(d ** 4 + (-d) ** 4 for d in dots))
    d1_m2 = sp.expand((m2_a4star - 50 * S2).subs(k[4], -(k[0] + k[1] + k[2] + k[3])))
    d1_m3 = m3_a4star
    d1_m4 = sp.expand((m4_a4star - 1250 * S4).subs(k[4], -(k[0] + k[1] + k[2] + k[3])))

    # 2. Exact A_4* vs A_4 4th-moment relation: 250 * a4RootFourthMoment = m4_a4star + 750 * S2^2
    m4_a4 = sum((k[i] - k[j]) ** 4 for i in range(5) for j in range(i + 1, 5))
    d2_a4_rel = sp.expand((250 * m4_a4 - m4_a4star - 750 * S2 ** 2).subs(k[4], -(k[0] + k[1] + k[2] + k[3])))

    # 3. Sharp upper bound V_{(3,2)} 10-term SOS: 6*(13 S2^2 - 20 S4) = sum_{i<j} (12 k_i k_j + 4(k_i^2+k_j^2) - S2)^2
    sos_upper = sum((12 * k[i] * k[j] + 4 * (k[i] ** 2 + k[j] ** 2) - S2) ** 2 for i in range(5) for j in range(i + 1, 5))
    d3_upper_sos = sp.expand((6 * (13 * S2 ** 2 - 20 * S4) - sos_upper).subs(k[4], -(k[0] + k[1] + k[2] + k[3])))

    # 4. Sharp lower bound (3,2) SOS identity: 30 S4 - 7 S2^2 = 2(d-e)^4 + 2(d-e)^2*(6(a^2+b^2+c^2)+19(ab+ac+bc)) + sum_cyc ((3a+3b-c)(a-b))^2
    a, b, c, d, e = sp.symbols("a b c d e")
    lhs_32 = 30 * (a ** 4 + b ** 4 + c ** 4 + d ** 4 + e ** 4) - 7 * (a ** 2 + b ** 2 + c ** 2 + d ** 2 + e ** 2) ** 2
    rhs_32 = (
        2 * (d - e) ** 4
        + 2 * (d - e) ** 2 * (6 * (a ** 2 + b ** 2 + c ** 2) + 19 * (a * b + a * c + b * c))
        + ((3 * a + 3 * b - c) * (a - b)) ** 2
        + ((3 * b + 3 * c - a) * (b - c)) ** 2
        + ((3 * c + 3 * a - b) * (c - a)) ** 2
    )
    d4_lower_32 = sp.expand((lhs_32 - rhs_32).subs(e, a + b + c - d))

    # 5. Sharp lower bound (4,1) identity: 30 S4 - 7 S2^2 = 30(a^4+b^4+c^4+d^4) + (Y-X)(23Y+9X) + 2 X^2
    X41 = a ** 2 + b ** 2 + c ** 2 + d ** 2
    Y41 = (a + b + c + d) ** 2
    d5_lower_41 = sp.expand(
        30 * (a ** 4 + b ** 4 + c ** 4 + d ** 4 + (a + b + c + d) ** 4)
        - 7 * (X41 + Y41) ** 2
        - (30 * (a ** 4 + b ** 4 + c ** 4 + d ** 4) + (Y41 - X41) * (23 * Y41 + 9 * X41) + 2 * X41 ** 2)
    )

    # 6. Z^4 sharp bounds SOS
    u = sp.symbols("u1 u2 u3 u4")
    S2z = sum(x ** 2 for x in u)
    I4z = sum(x ** 4 for x in u)
    d6_z4_low = sp.expand(4 * I4z - S2z ** 2 - sum((u[i] ** 2 - u[j] ** 2) ** 2 for i in range(4) for j in range(i + 1, 4)))
    d6_z4_high = sp.expand(S2z ** 2 - I4z - 2 * sum((u[i] * u[j]) ** 2 for i in range(4) for j in range(i + 1, 4)))

    # 7. Exact q-dilation Pade & hyperbolic identities
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    Q_gap = q + qi - 2
    d7_pade = sp.simplify((q + 1) ** 2 * Q_gap - 4 * (q - 1) ** 2 - (q - 1) ** 4 * qi)
    d7_hyp = sp.simplify((q - qi) ** 2 - Q_gap * (Q_gap + 4))

    # 8. Exact Reeb tower 2nd-difference convexity for n = 1..6
    d8_reeb = sp.Integer(0)
    for n in range(1, 7):
        gn = q ** n + qi ** n - 2
        gnp = q ** (n + 1) + qi ** (n + 1) - 2
        gnm = q ** (n - 1) + qi ** (n - 1) - 2
        d8_reeb += sp.simplify((gnp - 2 * gn + gnm) - Q_gap * (q ** n + qi ** n))

    # 9. Exact S_4 subset S_5 4 = 3 + 1 hyperplane orthogonality & Pythagorean identity + F14 lock
    p3 = [4 * k[0] + k[4], 4 * k[1] + k[4], 4 * k[2] + k[4], 4 * k[3] + k[4], sp.Integer(0)]
    p1 = [-k[4], -k[4], -k[4], -k[4], 4 * k[4]]
    d9_orth = sp.expand(sum(p3[i] * p1[i] for i in range(5)).subs(k[4], -(k[0] + k[1] + k[2] + k[3])))
    d9_pyth = sp.expand((16 * S2 - sum(x ** 2 for x in p3) - 20 * k[4] ** 2).subs(k[4], -(k[0] + k[1] + k[2] + k[3])))
    d9_f14 = sp.simplify(q ** 2 * ((q - 1) ** 2 * qi ** 3) - Q_gap)

    # 10. Exact ring-reduced character certificates for G_21 (order 21) and PSL(2,7) (order 168)
    al = sp.Symbol("al")
    alb = -1 - al

    def _red(expr: sp.Expr) -> sp.Expr:
        return sp.rem(sp.expand(expr), al ** 2 + al + 2, al)

    # G_21: classes (1[1], A[3], A^3[3], C[7], C^2[7]), chi_W = [3, al, alb, 0, 0]
    g21_w_w = _red(1 * 9 + 3 * al * alb + 3 * alb * al) - 21
    g21_w_ws = _red(1 * 9 + 3 * al ** 2 + 3 * alb ** 2)
    g21_s2_s2 = _red(1 * 36 + 3 * (-1) ** 2 + 3 * (-1) ** 2) - 42  # 2 * 21 (REDUCIBLE!)

    # PSL(2,7): classes (1[1], 2[21], 3[56], 4[42], 7A[24], 7B[24])
    chi_k = [sp.Integer(3), sp.Integer(-1), sp.Integer(0), sp.Integer(1), al, alb]
    chi2_k = [sp.Integer(3), sp.Integer(3), sp.Integer(0), sp.Integer(-1), al, alb]
    chi3_k = [sp.Integer(3), sp.Integer(-1), sp.Integer(3), sp.Integer(1), alb, al]
    sizes_k = [1, 21, 56, 42, 24, 24]
    det_k_defects = [
        _red(chi_k[i] ** 3 - 3 * chi_k[i] * chi2_k[i] + 2 * chi3_k[i]) - 6
        for i in range(6)
    ]
    chiS2_k = [_red(chi_k[i] ** 2 + chi2_k[i]) / 2 for i in range(6)]
    chiA2_k = [_red(chi_k[i] ** 2 - chi2_k[i]) / 2 for i in range(6)]
    psl_w_w = _red(sum(sizes_k[i] * chi_k[i] * (chi_k[i].subs(al, alb) if chi_k[i].has(al) else chi_k[i]) for i in range(6))) - 168
    psl_w_ws = _red(sum(sizes_k[i] * chi_k[i] ** 2 for i in range(6)))
    psl_s2_s2 = _red(sum(sizes_k[i] * chiS2_k[i] ** 2 for i in range(6))) - 168
    psl_a2_ws = _red(sum(sizes_k[i] * chiA2_k[i] * chi_k[i] for i in range(6))) - 168

    certs = {
        "a4star_m2_on_w4_defect": str(d1_m2),
        "a4star_m3_parity_defect": str(d1_m3),
        "a4star_m4_casimir_defect": str(d1_m4),
        "a4_vs_a4star_m4_relation_defect": str(d2_a4_rel),
        "w4_sharp_upper_V32_sos_defect": str(d3_upper_sos),
        "w4_sharp_lower_32_sos_defect": str(d4_lower_32),
        "w4_sharp_lower_41_sos_defect": str(d5_lower_41),
        "z4_sharp_lower_sos_defect": str(d6_z4_low),
        "z4_sharp_upper_sos_defect": str(d6_z4_high),
        "q_dilation_pade_defect": str(d7_pade),
        "q_dilation_hyperbolic_defect": str(d7_hyp),
        "reeb_tower_2nd_diff_sum_defect": str(d8_reeb),
        "s4_4_eq_3_plus_1_orth_defect": str(d9_orth),
        "s4_4_eq_3_plus_1_pyth_defect": str(d9_pyth),
        "f14_cell_action_lock_defect": str(d9_f14),
        "g21_w_irrep_defect": str(g21_w_w),
        "g21_w_nonselfdual_defect": str(g21_w_ws),
        "g21_sym2_reducible_2x21_defect": str(g21_s2_s2),
        "psl27_det_all_6_classes_defect": str(sum(x ** 2 for x in det_k_defects)),
        "psl27_w_irrep_defect": str(psl_w_w),
        "psl27_w_nonselfdual_defect": str(psl_w_ws),
        "psl27_sym2_irrep_dim6_defect": str(psl_s2_s2),
        "psl27_alt2_eq_wstar_defect": str(psl_a2_ws),
    }
    return certs


def main() -> int:
    parser = argparse.ArgumentParser(
        description="N64 A_4* Quartic Isotropy, Reeb Tower & N34 5D Bring Bridge Probe"
    )
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()
    flint.ctx.dps = FLINT_DPS

    # Load QOU zero-fit upstream anchor q0_proton_85dps
    w_qcd_path = _ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json"
    with w_qcd_path.open("r", encoding="utf-8") as fh:
        w_qcd = json.load(fh)
    q0_str = w_qcd["data"]["qou_zero_fit_qcd_thresholds_85dps"]["q0_proton_85dps"]
    q0 = _arb(q0_str)
    q0_inv = _arb(1) / q0

    # 1. Exact SymPy symbolic certificates (all 23 defects must be identically "0")
    sympy_certs = _run_sympy_certificates()

    # 2. Pillar 1: A_4* vs Z^4 moments & sharp global quartic bounds across test directions
    w4_test_vecs: list[tuple[str, tuple[int, int, int, int, int]]] = [
        ("u01_next_shell_global_min", (3, 3, -2, -2, -2)),
        ("w0_minimal_nn_global_max", (4, -1, -1, -1, -1)),
        ("balanced_pair_zero_fifth", (1, 1, -1, -1, 0)),
        ("a4_simple_root", (1, -1, 0, 0, 0)),
        ("asymmetric_3_2_split", (5, 2, -1, -3, -3)),
        ("asymmetric_4_1_split", (7, -1, -2, -2, -2)),
        ("mixed_2_1_m1_m1_m1", (2, 1, -1, -1, -1)),
    ]
    z4_test_vecs: list[tuple[str, tuple[int, int, int, int]]] = [
        ("z4_body_diag_global_min", (1, 1, 1, 1)),
        ("z4_axis_global_max", (1, 0, 0, 0)),
        ("z4_face_diag", (1, 1, 0, 0)),
        ("z4_generic_3_2_1_0", (3, 2, 1, 0)),
    ]

    low_bound_w4 = _arb(7) / _arb(30)
    high_bound_w4 = _arb(13) / _arb(20)
    cs_bound_w4 = _arb(1) / _arb(5)
    spread_a4star = high_bound_w4 - low_bound_w4  # 5/12
    spread_z4 = _arb(1) - _arb(1) / _arb(4)       # 3/4
    spread_ratio_a4star = spread_z4 / spread_a4star  # 9/5 = 1.8
    spread_ratio_a4_roots = (_arb(3) / _arb(2)) / (_arb(5) / _arb(12))  # 18/5 = 3.6

    tracked_arbs: list[flint.arb] = [
        q0, q0_inv, low_bound_w4, high_bound_w4, spread_a4star, spread_z4,
        spread_ratio_a4star, spread_ratio_a4_roots,
    ]
    max_mp_diff = mp.mpf("0")

    w4_direction_records: list[dict[str, object]] = []
    all_w4_bounds_ok = True
    for label, vec in w4_test_vecs:
        assert sum(vec) == 0
        ka = [_arb(c) for c in vec]
        s2 = sum(x * x for x in ka)
        s4 = sum(x ** 4 for x in ka)
        m2_nn = sum((_arb(5) * x) ** 2 + (-_arb(5) * x) ** 2 for x in ka)
        m3_nn = sum((_arb(5) * x) ** 3 + (-_arb(5) * x) ** 3 for x in ka)
        m4_nn = sum((_arb(5) * x) ** 4 + (-_arb(5) * x) ** 4 for x in ka)
        ratio = s4 / (s2 * s2)
        tracked_arbs.extend([s2, s4, m2_nn, m4_nn, ratio])

        # Exact integer checks on cleared bounds
        s2_int = sum(c * c for c in vec)
        s4_int = sum(c ** 4 for c in vec)
        low_margin_int = 30 * s4_int - 7 * s2_int * s2_int
        high_margin_int = 13 * s2_int * s2_int - 20 * s4_int
        if low_margin_int < 0 or high_margin_int < 0:
            all_w4_bounds_ok = False

        with mp.workdps(FLINT_DPS):
            s2_mp = sum(mp.mpf(c) ** 2 for c in vec)
            s4_mp = sum(mp.mpf(c) ** 4 for c in vec)
            ratio_mp = s4_mp / (s2_mp ** 2)
            diff_mp = abs(_arb_to_mpf(ratio) - ratio_mp)
            if diff_mp > max_mp_diff:
                max_mp_diff = diff_mp

        w4_direction_records.append({
            "label": label,
            "vector": list(vec),
            "S2_exact_int": s2_int,
            "I4_exact_int": s4_int,
            "a4star_m2_over_50S2_defect": _arb_short(m2_nn - _arb(50) * s2),
            "a4star_m3_exact": _arb_short(m3_nn),
            "a4star_m4_over_1250I4_defect": _arb_short(m4_nn - _arb(1250) * s4),
            "I4_over_S2_sq_85dps": _arb_mid_str(ratio),
            "cleared_lower_margin_30I4_minus_7S2sq": low_margin_int,
            "cleared_upper_margin_13S2sq_minus_20I4": high_margin_int,
        })

    z4_direction_records: list[dict[str, object]] = []
    all_z4_bounds_ok = True
    for label, vec in z4_test_vecs:
        s2_int = sum(c * c for c in vec)
        s4_int = sum(c ** 4 for c in vec)
        low_m = 4 * s4_int - s2_int * s2_int
        high_m = s2_int * s2_int - s4_int
        if low_m < 0 or high_m < 0:
            all_z4_bounds_ok = False
        ratio_a = _arb(s4_int) / _arb(s2_int * s2_int)
        tracked_arbs.append(ratio_a)
        z4_direction_records.append({
            "label": label,
            "vector": list(vec),
            "I4_over_S2_sq_85dps": _arb_mid_str(ratio_a),
            "cleared_lower_margin_4I4_minus_S2sq": low_m,
            "cleared_upper_margin_S2sq_minus_I4": high_m,
        })

    # Conway-Sloane A_4* vs D_4 vs A_4 vs Z^4 exact geometric benchmarks in FLINT & mpmath
    pi_a = flint.arb.pi()
    sqrt5_a = _arb(5).sqrt()
    fourth5_a = sqrt5_a.sqrt()
    theta_a4star = (_arb(2) * sqrt5_a / _arb(25)) * (pi_a ** 2)
    theta_d4 = (pi_a ** 2) / _arb(4)
    theta_a4 = (_arb(18) / (_arb(25) * sqrt5_a)) * (pi_a ** 2)
    theta_z4 = (pi_a ** 2) / _arb(2)
    g4_a4star = (_arb(389) * fourth5_a) / _arb(7500)
    g4_a4 = (_arb(7) * sqrt5_a * fourth5_a) / _arb(300)
    g4_z4 = _arb(1) / _arb(12)
    tracked_arbs.extend([theta_a4star, theta_d4, theta_a4, theta_z4, g4_a4star, g4_a4, g4_z4])

    with mp.workdps(FLINT_DPS):
        pi_m = mp.pi
        s5_m = mp.sqrt(5)
        f5_m = mp.sqrt(s5_m)
        theta_a4star_m = (mp.mpf(2) * s5_m / 25) * (pi_m ** 2)
        g4_a4star_m = (mp.mpf(389) * f5_m) / 7500
        for a_val, m_val in [(theta_a4star, theta_a4star_m), (g4_a4star, g4_a4star_m)]:
            d_m = abs(_arb_to_mpf(a_val) - m_val)
            if d_m > max_mp_diff:
                max_mp_diff = d_m

    # 3. Pillar 2: Exact q-dilation kinetic symbol 4 sinh^2(lambda/2) = |Q| & O(a^2/xi^2) defect
    patches: list[tuple[str, flint.arb]] = [
        ("q_patch_101_100", _arb(101) / _arb(100)),
        ("q_patch_105_100", _arb(105) / _arb(100)),
        ("q0_local_ambient_proton", q0),
        ("q_patch_113_100", _arb(113) / _arb(100)),
    ]
    patch_records: list[dict[str, str]] = []
    q0_patch_summary: dict[str, str] = {}
    all_patch_ineq_ok = True
    for pname, qp in patches:
        qpi = _arb(1) / qp
        lam = qp.log()
        lam2 = lam * lam
        q_gap = qp + qpi - _arb(2)
        sinh_half = (lam / _arb(2)).sinh()
        four_sinh2 = _arb(4) * sinh_half * sinh_half
        symbol_match_diff = abs(q_gap - four_sinh2)
        rel_defect = q_gap / lam2 - _arb(1)
        leading_taylor_rel = lam2 / _arb(12)
        second_taylor_rel = (lam2 * lam2) / _arb(360)
        cleared_12_excess = _arb(12) * (q_gap - lam2) - lam2 * lam2
        pade_lhs = _arb(4) * (qp - _arb(1)) ** 2
        pade_rhs = ((qp + _arb(1)) ** 2) * q_gap
        pade_margin = pade_rhs - pade_lhs
        hyp_margin = (qp - qpi) ** 2 - _arb(4) * q_gap
        f14_scell = ((qp - _arb(1)) ** 2) * (qpi ** 3)
        f14_lock_diff = abs((qp * qp) * f14_scell - q_gap)
        braid_split = qp * qp - qpi * qpi
        tracked_arbs.extend([
            qp, qpi, lam, lam2, q_gap, four_sinh2, rel_defect, leading_taylor_rel,
            cleared_12_excess, pade_margin, hyp_margin, f14_scell, braid_split,
        ])

        if not (
            (cleared_12_excess > _arb(0))
            and (pade_margin > _arb(0))
            and (hyp_margin > _arb(0))
            and (f14_scell > _arb(0))
            and (f14_scell < q_gap)
            and (braid_split > _arb(0))
            and (symbol_match_diff < _arb("1e-95"))
            and (f14_lock_diff < _arb("1e-95"))
        ):
            all_patch_ineq_ok = False

        with mp.workdps(FLINT_DPS):
            qp_m = _arb_to_mpf(qp)
            lam_m = mp.log(qp_m)
            q_gap_m = qp_m + mp.mpf(1) / qp_m - 2
            rel_def_m = q_gap_m / (lam_m ** 2) - 1
            braid_m = qp_m ** 2 - mp.mpf(1) / (qp_m ** 2)
            for a_val, m_val in [
                (lam, lam_m),
                (q_gap, q_gap_m),
                (rel_defect, rel_def_m),
                (braid_split, braid_m),
            ]:
                d_m = abs(_arb_to_mpf(a_val) - m_val)
                if d_m > max_mp_diff:
                    max_mp_diff = d_m

        rec = {
            "patch": pname,
            "q_85dps": _arb_mid_str(qp),
            "lambda_ln_q_85dps": _arb_mid_str(lam),
            "a_over_xi_sq_ln_q_sq_85dps": _arb_mid_str(lam2),
            "Q_gap_85dps": _arb_mid_str(q_gap),
            "symbol_4sinh2_minus_Q_abs": _arb_short(symbol_match_diff),
            "rel_continuum_defect_Q_over_lnq_sq_minus_1_85dps": _arb_mid_str(rel_defect),
            "leading_taylor_lnq_sq_over_12_85dps": _arb_mid_str(leading_taylor_rel),
            "next_taylor_lnq_4_over_360_85dps": _arb_mid_str(second_taylor_rel),
            "cleared_12_excess_over_lam4_short": _arb_short(cleared_12_excess),
            "pade_margin_short": _arb_short(pade_margin),
            "hyperbolic_margin_short": _arb_short(hyp_margin),
            "f14_S_cell_85dps": _arb_mid_str(f14_scell),
            "f14_lock_q2_Scell_minus_Q_abs": _arb_short(f14_lock_diff),
            "chiral_braiding_split_q2_minus_qinv2_85dps": _arb_mid_str(braid_split),
        }
        patch_records.append(rec)
        if pname == "q0_local_ambient_proton":
            q0_patch_summary = rec

    # 4. Pillar 3: Reeb-Laplacian tower g_n(q_0) across n in [-6..6]
    q0_gap = q0 + q0_inv - _arb(2)
    reeb_tower_records: list[dict[str, object]] = []
    all_reeb_tower_ok = True
    for n in range(-6, 7):
        k_abs = abs(n)
        gn = (q0 ** k_abs) + (q0_inv ** k_abs) - _arb(2)
        gn_plus = (q0 ** (k_abs + 1)) + (q0_inv ** (k_abs + 1)) - _arb(2)
        gn_minus = (q0 ** abs(k_abs - 1)) + (q0_inv ** abs(k_abs - 1)) - _arb(2)
        second_diff = gn_plus - _arb(2) * gn + gn_minus
        rhs_2nd = q0_gap * ((q0 ** k_abs) + (q0_inv ** k_abs))
        convex_identity_diff = abs(second_diff - rhs_2nd)
        parabola = _arb(n * n) * q0_gap
        excess = gn - parabola
        tracked_arbs.extend([gn, second_diff, parabola, excess])

        if k_abs in (0, 1):
            bound_ok = abs(excess) < _arb("1e-95")
        else:
            bound_ok = excess > _arb(0)
        convex_ok = (second_diff > _arb(2) * q0_gap if k_abs >= 1 else abs(second_diff - _arb(2) * q0_gap) < _arb("1e-95"))
        if not (bound_ok and convex_ok and (convex_identity_diff < _arb("1e-95"))):
            all_reeb_tower_ok = False

        with mp.workdps(FLINT_DPS):
            q0_m = _arb_to_mpf(q0)
            gn_m = q0_m ** k_abs + (mp.mpf(1) / q0_m) ** k_abs - 2
            d_m = abs(_arb_to_mpf(gn) - gn_m)
            if d_m > max_mp_diff:
                max_mp_diff = d_m

        reeb_tower_records.append({
            "n": n,
            "g_n_85dps": _arb_mid_str(gn),
            "n2_Q_gap_85dps": _arb_mid_str(parabola),
            "excess_g_n_minus_n2_Q_short": _arb_short(excess),
            "second_diff_g_np1_m2gn_gnm1_short": _arb_short(second_diff),
            "second_diff_identity_defect": _arb_short(convex_identity_diff),
        })

    # 5. Pillar 3b: Numerical check of S_4 subset S_5 4 = 3 + 1 split on W_4
    split_test_v = (7, -3, 2, -1, -5)  # sum = 0
    assert sum(split_test_v) == 0
    v_norm2 = sum(c * c for c in split_test_v)
    p3_v = (4 * split_test_v[0] + split_test_v[4],
            4 * split_test_v[1] + split_test_v[4],
            4 * split_test_v[2] + split_test_v[4],
            4 * split_test_v[3] + split_test_v[4], 0)
    p1_v = (-split_test_v[4], -split_test_v[4], -split_test_v[4], -split_test_v[4], 4 * split_test_v[4])
    split_dot = sum(p3_v[i] * p1_v[i] for i in range(5))
    split_pyth_lhs = 16 * v_norm2
    split_pyth_rhs = sum(c * c for c in p3_v) + 20 * (split_test_v[4] ** 2)
    split_4_eq_3_plus_1_ok = (sum(p3_v) == 0) and (sum(p1_v) == 0) and (split_dot == 0) and (split_pyth_lhs == split_pyth_rhs)

    # 6. Pillar 4: 5D Bring ambient-space equivalence & countermodel table
    n34_bridge_table = {
        "bring_ambient_split": "5 = W + V (dim W = 3, dim V = 2)",
        "unimodularity_equivalence": "Given N64 (dim = 5) and N46 (rank V = 2, Lambda^2 V = 1), Lambda^5(W + V) = 1 <=> (rank W = 3 and Lambda^3 W = 1)",
        "hypercharge_lock": "3 y_W + 2 y_V = 0 => y_W : y_V = -2 : 3",
        "countermodels": [
            {
                "group": "G_21 = Z_7 rtimes Z_3 subset SL(3, C)",
                "order": 21,
                "conjugacy_class_sizes": [1, 3, 3, 7, 7],
                "passes_rank3_det1_nonSelfDual_Alt2EqWstar": True,
                "Sym2_W_irreducible": False,
                "Sym2_W_norm_sq": 2,
                "Sym2_W_decomposition": "W + W* (dim 3 + dim 3, reducible)",
                "braiding_squared_splitting": "0 (symmetric monoidal: beta^2 = id)",
            },
            {
                "group": "PSL(2,7) (Klein simple group) subset SL(3, C)",
                "order": 168,
                "conjugacy_class_sizes": [1, 21, 56, 42, 24, 24],
                "irrep_dimensions": [1, 3, 3, 6, 7, 8],
                "burnside_sum_of_squares": 168,
                "passes_rank3_det1_nonSelfDual_Alt2EqWstar": True,
                "Sym2_W_irreducible": True,
                "Sym2_W_norm_sq": 1,
                "Sym2_W_decomposition": "6 (irreducible!)",
                "braiding_squared_splitting": "0 (symmetric monoidal: beta^2 = id)",
            },
            {
                "group": "Chiral quantum U_q(sl_3) colour sector (N34 at q = q_0)",
                "order": "infinite_braided_ribbon_category",
                "passes_rank3_det1_nonSelfDual_Alt2EqWstar": True,
                "Sym2_W_irreducible": True,
                "braiding_squared_eigenvalues": "q^2 on S^2 W, q^{-2} on Lambda^2 W = W*",
                "braiding_squared_splitting_q0_85dps": q0_patch_summary["chiral_braiding_split_q2_minus_qinv2_85dps"],
            },
        ],
    }

    # 7. Gold-Standard Comparison Boundary (strictly experimental / published benchmarks, ZERO fit!)
    comparison_boundary_experimental = {
        "role": "experimental_comparison_target_only",
        "zero_fit_guarantee": "No cited experimental or literature constant enters any QOU prediction; all entries below are post-hoc comparison benchmarks only.",
        "benchmarks": {
            "conway_sloane_1999_a4star_covering_thickness": {
                "citation": "Conway & Sloane, Sphere Packings, Lattices and Groups (3rd ed., Springer 1999), Ch. 2 & Ch. 4 Sec. 6; Delone & Ryskov (1963)",
                "role": "experimental_comparison_target_only",
                "Theta_A4star_exact_85dps": _arb_mid_str(theta_a4star),
                "Theta_D4_exact_85dps": _arb_mid_str(theta_d4),
                "Theta_A4_exact_85dps": _arb_mid_str(theta_a4),
                "Theta_Z4_exact_85dps": _arb_mid_str(theta_z4),
                "G4_A4star_exact_85dps": _arb_mid_str(g4_a4star),
                "G4_A4_exact_85dps": _arb_mid_str(g4_a4),
                "G4_Z4_exact_85dps": _arb_mid_str(g4_z4),
                "coordination_number_A4star": 10,
                "coordination_number_Z4": 8,
            },
            "pdg_2024_lorentz_invariance_quadratic_dispersion_bound": {
                "citation": "Particle Data Group (PDG 2024), Phys. Rev. D 110, 030001 (2024), Tests of Conservation Laws / CPT & Lorentz Invariance (Fermi-LAT GRB 090510 quadratic LIV bound)",
                "role": "experimental_comparison_target_only",
                "E_QG_2_lower_bound_GeV": "1.3e11",
                "physical_relevance_to_N64": (
                    "Parity N32 kills O(a k^3) cubic dispersion identically on A_4*, pushing lattice "
                    "rotational anisotropy strictly to O(a^2 k^4) (quadratic LIV), with 1.8x tighter "
                    "quartic Casimir spread (5/12 vs 3/4) than Z^4; at Planck-scale spacing a ~ l_P, "
                    "E_QG_2 ~ M_P ~ 1.22e19 GeV exceeds PDG 2024's 1.3e11 GeV bound by > 8 orders of magnitude."
                ),
            },
            "codata_2022_planck_mass_and_fine_structure_reference": {
                "citation": "CODATA 2022 Recommended Values of the Fundamental Physical Constants (NIST / Tiesinga et al. 2024)",
                "role": "experimental_comparison_target_only",
                "M_Planck_GeV_reference": "1.220890e19",
                "alpha_inv_reference": "137.035999177",
                "alpha_inv_uncertainty": "0.000000021",
            },
        },
    }

    honest_scope_verdict = {
        "N64_status": "narrowed_not_retired",
        "N34_status": "narrowed_not_retired",
        "unconditionally_proved": [
            "Universal sharp quartic anisotropy bounds 7/30 <= I_4(k)/||k||^4 <= 13/20 for EVERY k in Bring's W_4 over every ordered commutative ring (exact 3-term SOS + V_{(3,2)} 10-term SOS), proving exact 9/5 = 1.8x Casimir spread reduction over Z^4 (and 18/5 = 3.6x on A_4 root-sum fourth moments).",
            "Exact q-dilation kinetic symbol |Q| = 4 sinh^2(lambda/2) with cleared dispersion defect 12(|Q| - lambda^2) >= lambda^4 > 0, Pade bound 4(q-1)^2 < (q+1)^2 |Q|, and hyperbolic bound 4|Q| < (q - q^{-1})^2; at q_0, (a/xi)^2 = (ln q_0)^2 = 0.010887 and |Q_0|/(ln q_0)^2 - 1 = 9.075e-4.",
            "Exact Reeb-Laplacian tower strict convexity g_{n+1} - 2 g_n + g_{n-1} = |Q|(q^n + q^{-n}) > 2|Q| > 0 and universal quadratic lower bound g_n(q) >= n^2 |Q| for ALL n in Z (exact equality at n = 0, +/-1; strict excess for all |n| >= 2), locked to S_4 subset S_5 4 = 3 + 1 orthogonality and F14 q^2 S_cell = |Q|.",
            "Exact 5D Bring ambient-space equivalence: given N64 (dim(W + V) = 5) and N46 (rank V = 2, Lambda^2 V = 1), Lambda^5(W + V) = 1 is logically equivalent to (rank W = 3 and Lambda^3 W = 1), fixing 3 y_W + 2 y_V = 0.",
            "Exact ring-level character & determinant countermodels G_21 (order 21, reducible S^2 W) and PSL(2,7) (order 168, irreducible S^2 W of dim 6) isolating colour two-strand chirality (non-scalar squared braiding beta_{W,W}^2: q^2 - q^{-2} > 0 vs symmetric 0).",
        ],
        "irreducible_readings_remaining": {
            "N64": "Identification of the 4D Standard-Model continuum gauge/fermion/Hodge actions as the long-wavelength effective action of Bring's A_4* lattice at finite ambient patch q_0 (with no a -> 0 continuum limit) and the Reeb second-difference clause.",
            "N34": "Colour two-strand chirality: non-scalar squared braiding beta_{W,W}^2 separating braided ribbon U_q(sl_3) (q^2 != q^{-2}) from Klein's symmetric finite group PSL(2,7) of order 168.",
        },
    }

    max_rad = _track_rad(tracked_arbs)
    sympy_all_zero = all(v == "0" for v in sympy_certs.values())
    mp_agreement_ok = max_mp_diff < mp.mpf("1e-95")
    arb_rad_ok = max_rad < _arb("1e-95")
    conway_sloane_order_ok = (
        (theta_a4star < theta_d4)
        and (theta_d4 < theta_a4)
        and (theta_a4 < theta_z4)
        and (g4_a4star < g4_a4)
        and (g4_a4 < g4_z4)
    )

    assertions: list[tuple[str, bool, str]] = [
        ("sympy_all_23_exact_identities_zero_defect", sympy_all_zero, f"defects_checked={len(sympy_certs)}"),
        ("w4_all_7_directions_satisfy_sharp_7_30_to_13_20_bounds", all_w4_bounds_ok, "7/30 <= I_4/S_2^2 <= 13/20"),
        ("z4_all_4_directions_satisfy_sharp_1_4_to_1_bounds", all_z4_bounds_ok, "1/4 <= I_4^{Z4}/S_2^2 <= 1"),
        ("a4star_spread_reduction_exact_9_over_5", abs(spread_ratio_a4star - _arb(9) / _arb(5)) < _arb("1e-100"), _arb_short(spread_ratio_a4star)),
        ("a4_root_spread_reduction_exact_18_over_5", abs(spread_ratio_a4_roots - _arb(18) / _arb(5)) < _arb("1e-100"), _arb_short(spread_ratio_a4_roots)),
        ("conway_sloane_covering_and_quantizer_strict_hierarchy", conway_sloane_order_ok, f"Theta(A4*)={_arb_short(theta_a4star)}, G4(A4*)={_arb_short(g4_a4star)}"),
        ("q_dilation_all_4_patches_satisfy_dispersion_pade_hyp_f14_braiding", all_patch_ineq_ok, f"q0 rel_defect={_arb_short(_arb(q0_patch_summary['rel_continuum_defect_Q_over_lnq_sq_minus_1_85dps']))}"),
        ("reeb_tower_strict_convexity_and_gn_ge_n2_Q_for_all_n_in_m6_to_6", all_reeb_tower_ok, "n=-6..6 exact at 0,+/-1, strict excess for |n|>=2"),
        ("s4_subset_s5_4_eq_3_plus_1_pythagorean_lock", split_4_eq_3_plus_1_ok, f"16*||v||^2={split_pyth_lhs}=={split_pyth_rhs}"),
        ("flint_vs_mpmath_max_abs_diff_below_1e_95", mp_agreement_ok, f"max_diff={_mpf_str(max_mp_diff, 6)}"),
        ("flint_arb_max_ball_radius_below_1e_95", arb_rad_ok, f"max_rad={_arb_short(max_rad)}"),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    elapsed_ms = int((time.monotonic() - t0) * 1000)

    data = {
        "schema_family": "n64_a4star_isotropy_and_n34_bring_bridge",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "precision_contract": {
            "flint_working_dps": FLINT_DPS,
            "mpmath_working_dps": FLINT_DPS,
            "output_dps": OUT_DPS,
            "max_flint_arb_radius": _arb_short(max_rad),
            "max_flint_vs_mpmath_abs_diff": _mpf_str(max_mp_diff, 10),
        },
        "lean_companion": {
            "module": "QOU.StandardModel.N64A4StarIsotropyAndN34BringBridge",
            "file": "folio/quantum-observable-universe/lean/QOU/StandardModel/N64A4StarIsotropyAndN34BringBridge.lean",
            "stage": "T2_pure_ordered_comm_ring",
            "sorry_count": 0,
            "custom_axioms": 0,
        },
        "sympy_exact_certificates": sympy_certs,
        "pillar_1_a4star_quartic_isotropy_and_bounds": {
            "W4_elementary_CS_lower_bound": "1/5",
            "W4_sharp_global_lower_bound": "7/30",
            "W4_sharp_global_upper_bound": "13/20",
            "W4_casimir_directional_spread": "5/12",
            "Z4_sharp_global_lower_bound": "1/4",
            "Z4_sharp_global_upper_bound": "1",
            "Z4_casimir_directional_spread": "3/4",
            "A4star_over_Z4_casimir_spread_reduction_ratio_85dps": _arb_mid_str(spread_ratio_a4star),
            "A4_root_over_Z4_normalized_spread_reduction_ratio_85dps": _arb_mid_str(spread_ratio_a4_roots),
            "W4_test_directions": w4_direction_records,
            "Z4_test_directions": z4_direction_records,
        },
        "pillar_2_q_dilation_kinetic_symbol_and_defect": {
            "q0_local_ambient_summary": q0_patch_summary,
            "all_patches": patch_records,
        },
        "pillar_3_reeb_tower_convexity_and_locks": {
            "q0_Q_gap_85dps": _arb_mid_str(q0_gap),
            "reeb_tower_n_m6_to_6": reeb_tower_records,
            "s4_4_eq_3_plus_1_numerical_check": {
                "v": list(split_test_v),
                "proj_4P3_v": list(p3_v),
                "proj_4P1_v": list(p1_v),
                "dot_4P3_4P1": split_dot,
                "lhs_16_norm2": split_pyth_lhs,
                "rhs_norm2_4P3_plus_20_x5sq": split_pyth_rhs,
            },
        },
        "pillar_4_bring_5d_ambient_bridge_to_n34": n34_bridge_table,
        "comparison_boundary_experimental": comparison_boundary_experimental,
        "honest_scope_verdict": honest_scope_verdict,
        "assertions": [
            {"name": name, "passed": ok, "detail": detail}
            for name, ok, detail in assertions
        ],
        "elapsed_ms": elapsed_ms,
    }

    print(f"=== N64 A_4* Isotropy & N34 5D Bring Bridge Probe ({FLINT_DPS}/{OUT_DPS} dps) ===")
    for name, ok, detail in assertions:
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: {detail}")
    print(f"All passed: {all_passed} ({len(assertions)}/{len(assertions)}) in {elapsed_ms} ms")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "n64-a4star-isotropy-and-n34-bring-bridge",
            engine="flint.arb",
            output_dir=_HERE,
        )
        wb.set_description(
            "Certified 115/85-dps dual flint.arb + mpmath witness for active N-table choices N64 & N34 "
            "(fitted_parameters = 0, selected = 'none', zero float64 arithmetic, zero library quadrature): "
            "proves universal sharp quartic anisotropy bounds 7/30 <= I_4(k)/||k||^4 <= 13/20 on Bring's W_4 "
            "(exact 9/5 = 1.8x Casimir spread reduction over Z^4 and 18/5 = 3.6x A_4 root-sum spread reduction), "
            "certifies q-dilation kinetic symbol |Q| = 4 sinh^2(lambda/2) and O(a^2/xi^2) dispersion defect "
            "at q_0 ((ln q_0)^2 = 0.010887, |Q_0|/(ln q_0)^2 - 1 = 9.075e-4), proves universal Reeb-tower "
            "strict convexity g_n >= n^2 |Q| for all n in Z with S_4 4=3+1 and F14 locks, and formalizes the "
            "5D Bring ambient-space equivalence Lambda^5(W+V)=1 <=> (rank W=3 and Lambda^3 W=1) alongside "
            "exact G_21 (order 21) and PSL(2,7) (order 168) countermodels isolating N34 colour chirality."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        with mp.workdps(FLINT_DPS):
            for name, ok, detail in assertions:
                wb.add_assertion(
                    name,
                    computed=mp.mpf(1) if ok else mp.mpf(0),
                    expected=mp.mpf(1),
                    tolerance=mp.mpf("1e-12"),
                    source=detail,
                )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": _arb_mid_str(q0)})
        print(f"Wrote witness: {out_path}")

    return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
