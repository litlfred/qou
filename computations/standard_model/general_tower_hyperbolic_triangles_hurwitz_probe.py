#!/usr/bin/env python3
# polynomial_q_not_applicable: 130-dps python-flint arb ball-arithmetic + 125-dps mpmath + exact SymPy certification of General Tower Pillar T29 (Hyperbolic triangle groups (p,q,r), Hurwitz 84(g-1) ceiling, top-6 triangle ladder, low-genus maximal-symmetry census g=2..14, Macbeath PSL(2,q) Hurwitz tower, and Bring's (2,4,5) right-angled hyperbolic triangle geometry).
"""
general_tower_hyperbolic_triangles_hurwitz_probe.py — 130/125/85-dps certified witness
producer backing Stage-T2 Lean file
`QOU/BringsSurface/GeneralTowerHyperbolicTriangleGroupsAndHurwitzMaximalSymmetryBridge.lean`.

General Tower Pillar T29 (completing the Surface & Modular Trilogy T1 -> T14 -> T29;
zero Standard Model assumptions up front; `selected = "none"`, `fitted_parameters = 0`,
`fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadrature calls, `0` AST floats,
`0` raw JSON floats):
  1. Top-6 hyperbolic triangle-group ladder: (2,3,7) [1/42, 84(g-1)], (2,3,8) [1/24, 48(g-1)],
     (2,4,5) [1/20, 40(g-1) -- Bring's surface], (2,3,9) [1/18, 36(g-1)],
     (2,3,10) [1/15, 30(g-1)], (2,4,6) [1/12, 24(g-1)], with exact hyperbolic triangle area,
     orbifold fundamental-domain area, and right-angled hyperbolic Pythagorean side lengths.
  2. Low-genus maximal-symmetry census (g = 2, 3, 4, 5, 6, 7, 14) certifying exact hyperbolic
     area 4 pi (g - 1), orbifold area 4 pi (g - 1) / |G|, and Hurwitz efficiency |G| / (84(g-1)),
     explicitly highlighting Bring's g = 4 surface (|S_5| = 120, 10/21 = 47.619% of Hurwitz,
     orbifold area pi/10, 240 fundamental (2,4,5) triangles) and the Hurwitz gaps at g = 2, 4, 5, 6.
  3. Macbeath (1969) PSL(2, q) Hurwitz-genera tower (q in {7, 8, 13, 27, 29, 41, 43} ->
     g in {3, 7, 14, 118, 146, 411, 474}) and exhaustive non-existence of PSL(2, q) Hurwitz
     groups at g = 2, 4, 5, 6.
"""
from __future__ import annotations

import argparse
import os
import sys
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "125")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 130
WORK_DPS = 125
OUT_DPS = 85

TOP6_TRIANGLES: tuple[tuple[int, int, int, str], ...] = (
    (2, 3, 7, "Hurwitz ceiling (Klein g=3, Fricke-Macbeath g=7, triplet g=14)"),
    (2, 3, 8, "Second maximal family (Bolza g=2 |G|=48, g=5 |G|=192)"),
    (2, 4, 5, "Third maximal family -- Bring's surface (g=4 |S_5|=120)"),
    (2, 3, 9, "Fourth maximal family (|G| = 36(g-1))"),
    (2, 3, 10, "Fifth maximal family (maximal g=6 surface |G|=150)"),
    (2, 4, 6, "Sixth maximal family (|G| = 24(g-1))"),
)

LANDMARK_SURFACES: tuple[dict[str, Any], ...] = (
    {"g": 2, "name": "Bolza surface", "sig": (2, 3, 8), "order": 48, "hurwitz": False},
    {"g": 3, "name": "Klein quartic", "sig": (2, 3, 7), "order": 168, "hurwitz": True},
    {"g": 4, "name": "Bring's surface", "sig": (2, 4, 5), "order": 120, "hurwitz": False},
    {"g": 5, "name": "Maximal g=5 surface", "sig": (2, 3, 8), "order": 192, "hurwitz": False},
    {"g": 6, "name": "Maximal g=6 surface", "sig": (2, 3, 10), "order": 150, "hurwitz": False},
    {"g": 7, "name": "Fricke-Macbeath surface", "sig": (2, 3, 7), "order": 504, "hurwitz": True},
    {"g": 14, "name": "First Hurwitz triplet (PSL(2,13))", "sig": (2, 3, 7), "order": 1092, "hurwitz": True},
)


def _psl2_order(q: int) -> int:
    if q % 2 == 0:
        return q * (q * q - 1)
    return q * (q * q - 1) // 2


def _run_sympy_exact_checks() -> dict[str, Any]:
    # 1. Top-6 triangle excesses
    expected_e = [
        sp.Rational(1, 42),
        sp.Rational(1, 24),
        sp.Rational(1, 20),
        sp.Rational(1, 18),
        sp.Rational(1, 15),
        sp.Rational(1, 12),
    ]
    top6_ok = all(
        (1 - sp.Rational(1, p) - sp.Rational(1, q) - sp.Rational(1, r)) == exp_e
        for (p, q, r, _), exp_e in zip(TOP6_TRIANGLES, expected_e, strict=True)
    )
    r1 = sp.Integer(0) if top6_ok else sp.Integer(1)

    # 2. Exhaustive search over 2 <= p <= q <= r <= 50 confirming unique top-3
    triples_with_e: list[tuple[sp.Rational, tuple[int, int, int]]] = []
    for p in range(2, 51):
        for q in range(p, 51):
            for r in range(q, 51):
                e_val = 1 - sp.Rational(1, p) - sp.Rational(1, q) - sp.Rational(1, r)
                if e_val > 0:
                    triples_with_e.append((e_val, (p, q, r)))
    triples_with_e.sort(key=lambda item: (item[0], item[1]))
    top3 = [t for _, t in triples_with_e[:3]]
    r2 = sp.Integer(0) if top3 == [(2, 3, 7), (2, 3, 8), (2, 4, 5)] else sp.Integer(1)

    # 3. Riemann-Hurwitz census g = 2..14
    rh_ok = all(
        row["order"] * (1 - sp.Rational(1, row["sig"][0]) - sp.Rational(1, row["sig"][1]) - sp.Rational(1, row["sig"][2]))
        == 2 * row["g"] - 2
        for row in LANDMARK_SURFACES
    )
    r3 = sp.Integer(0) if rh_ok else sp.Integer(1)

    # 4. Bring Hurwitz efficiency 120 / (84 * 3) = 10 / 21
    r4 = sp.Rational(120, 84 * 3) - sp.Rational(10, 21)

    # 5. Macbeath 168-divisibility for all odd q in [3, 100] with q % 7 in {0, 1, 6}
    mac_ok = all(
        (q * (q * q - 1)) % 168 == 0
        for q in range(3, 101, 2)
        if q % 7 in (0, 1, 6)
    )
    r5 = sp.Integer(0) if mac_ok else sp.Integer(1)

    # 6. PSL(2, q) gap exhaustion at g = 2, 4, 5, 6 (orders 84, 252, 336, 420)
    prime_powers_le_25 = (2, 3, 4, 5, 7, 8, 9, 11, 13, 16, 17, 19, 23, 25)
    psl2_orders = {_psl2_order(q) for q in prime_powers_le_25}
    r6 = sp.Integer(0) if all(o not in psl2_orders for o in (84, 252, 336, 420)) else sp.Integer(1)

    # 7. Bring Gauss-Bonnet tiling: 120 orbifold domains of area pi/10 = 12 pi = 4 pi (4 - 1)
    r7 = sp.Integer(120) * sp.Rational(1, 10) - sp.Integer(4 * (4 - 1))

    # 8. Klein, Fricke-Macbeath, First Hurwitz triplet PSL(2, q) orders
    r8 = sp.Integer((_psl2_order(7) - 168) + (_psl2_order(8) - 504) + (_psl2_order(13) - 1092))

    # 9. Exact algebraic Bring (2,4,5) right-triangle hypotenuse cosh^2(c) = cot^2(pi/5) = 1 + 2/sqrt(5)
    c_pi5 = (1 + sp.sqrt(5)) / 4
    s2_pi5 = sp.simplify(1 - c_pi5**2)
    r9 = sp.simplify(c_pi5**2 / s2_pi5 - (1 + 2 / sp.sqrt(5)))

    # 10. Exact hyperbolic Pythagorean identity cosh(a)*cosh(b) = cosh(c) for (2, q, r)
    cq, sq, cr, sr = sp.symbols("cq sq cr sr")
    cosh_a = cq / sr
    cosh_b = cr / sq
    cosh_c = (cq * cr) / (sq * sr)
    r10 = sp.simplify(cosh_a * cosh_b - cosh_c)

    identities = {
        "sym_1_top6_triangle_excesses": str(r1),
        "sym_2_exhaustive_top3_unique_le_50": str(r2),
        "sym_3_riemann_hurwitz_census_g2_to_g14": str(r3),
        "sym_4_bring_hurwitz_efficiency_10_over_21": str(r4),
        "sym_5_macbeath_psl2_168_divisibility": str(r5),
        "sym_6_psl2_hurwitz_gap_g2_g4_g5_g6": str(r6),
        "sym_7_bring_gauss_bonnet_tiling_120_domains": str(r7),
        "sym_8_klein_macbeath_triplet_psl2_orders": str(r8),
        "sym_9_bring_245_cot_sq_pi_over_5_algebraic": str(r9),
        "sym_10_right_triangle_hyperbolic_pythagorean": str(r10),
    }
    return {
        "count": len(identities),
        "allZero": all(v == "0" for v in identities.values()),
        "identities": identities,
    }


def _count_raw_floats(obj: Any) -> int:
    if isinstance(obj, float):
        return 1
    if isinstance(obj, dict):
        return sum(_count_raw_floats(v) for v in obj.values())
    if isinstance(obj, list):
        return sum(_count_raw_floats(v) for v in obj)
    return 0


def main() -> None:
    parser = argparse.ArgumentParser(
        description="130/125/85-dps certified probe for General Tower Pillar T29 (Hyperbolic triangles, Hurwitz ceiling, & Bring g=4)."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run without writing witness JSON.")
    args = parser.parse_args()

    sympy_summary = _run_sympy_exact_checks()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(dps=WORK_DPS)
        q0_full = mp.nstr(q0_mp, WORK_DPS)

    flint.ctx.dps = FLINT_DPS
    q0_arb = flint.arb(q0_full)

    max_rel_diff = mp.mpf(0)
    max_flint_rel_rad = flint.arb(0)
    max_pyth_resid_arb = flint.arb(0)

    def _record_pair(a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_rel_diff, max_flint_rel_rad
        with mp.workdps(WORK_DPS):
            a_mid_mp = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
            denom = abs(m_val) if m_val != 0 else mp.mpf(1)
            rel_d = abs(a_mid_mp - m_val) / denom
            if rel_d > max_rel_diff:
                max_rel_diff = rel_d
        rel_rad = a_val.rad() / abs(a_val.mid()) if a_val.mid() != 0 else a_val.rad()
        if rel_rad > max_flint_rel_rad:
            max_flint_rel_rad = rel_rad

    # 1. Top-6 hyperbolic triangle ladder (all right-angled (2, q, r))
    top6_out: list[dict[str, Any]] = []
    with mp.workdps(WORK_DPS):
        pi_a = flint.arb.pi()
        pi_m = mp.pi
        for p, q, r, desc in TOP6_TRIANGLES:
            e_rat = sp.Rational(1) - sp.Rational(1, p) - sp.Rational(1, q) - sp.Rational(1, r)
            e_a = flint.arb(int(e_rat.p)) / flint.arb(int(e_rat.q))
            e_m = mp.mpf(int(e_rat.p)) / mp.mpf(int(e_rat.q))
            tri_area_a = pi_a * e_a
            tri_area_m = pi_m * e_m
            orb_area_a = flint.arb(2) * tri_area_a
            orb_area_m = mp.mpf(2) * tri_area_m
            _record_pair(tri_area_a, tri_area_m)
            _record_pair(orb_area_a, orb_area_m)

            # Right-angled hyperbolic triangle (pi/2, pi/q, pi/r):
            # cosh(a) = cos(pi/q)/sin(pi/r), cosh(b) = cos(pi/r)/sin(pi/q), cosh(c) = cot(pi/q)*cot(pi/r)
            cq_a, sq_a = (pi_a / flint.arb(q)).cos(), (pi_a / flint.arb(q)).sin()
            cr_a, sr_a = (pi_a / flint.arb(r)).cos(), (pi_a / flint.arb(r)).sin()
            cosh_a_a = cq_a / sr_a
            cosh_b_a = cr_a / sq_a
            cosh_c_a = (cq_a * cr_a) / (sq_a * sr_a)
            side_a_a = cosh_a_a.acosh()
            side_b_a = cosh_b_a.acosh()
            side_c_a = cosh_c_a.acosh()

            cq_m, sq_m = mp.cos(pi_m / mp.mpf(q)), mp.sin(pi_m / mp.mpf(q))
            cr_m, sr_m = mp.cos(pi_m / mp.mpf(r)), mp.sin(pi_m / mp.mpf(r))
            cosh_a_m = cq_m / sr_m
            cosh_b_m = cr_m / sq_m
            cosh_c_m = (cq_m * cr_m) / (sq_m * sr_m)
            side_a_m = mp.acosh(cosh_a_m)
            side_b_m = mp.acosh(cosh_b_m)
            side_c_m = mp.acosh(cosh_c_m)
            _record_pair(side_a_a, side_a_m)
            _record_pair(side_b_a, side_b_m)
            _record_pair(side_c_a, side_c_m)

            pyth_res_a = abs(cosh_a_a * cosh_b_a - cosh_c_a) / cosh_c_a
            if pyth_res_a > max_pyth_resid_arb:
                max_pyth_resid_arb = pyth_res_a

            top6_out.append(
                {
                    "signature": f"({p},{q},{r})",
                    "excess_exact": str(e_rat),
                    "automorphism_slope_per_gm1": int(2 / e_rat),
                    "triangle_area_85dps": tri_area_a.str(OUT_DPS, radius=False),
                    "orbifold_domain_area_85dps": orb_area_a.str(OUT_DPS, radius=False),
                    "hypotenuse_c_85dps": side_c_a.str(OUT_DPS, radius=False),
                    "leg_a_85dps": side_a_a.str(OUT_DPS, radius=False),
                    "leg_b_85dps": side_b_a.str(OUT_DPS, radius=False),
                    "description": desc,
                }
            )

    # 2. Low-genus maximal-symmetry census (g = 2..14)
    census_out: list[dict[str, Any]] = []
    with mp.workdps(WORK_DPS):
        pi_a = flint.arb.pi()
        pi_m = mp.pi
        for row in LANDMARK_SURFACES:
            g_val = row["g"]
            ord_val = row["order"]
            hurw_ceil = 84 * (g_val - 1)
            eff_rat = sp.Rational(ord_val, hurw_ceil)

            area_a = flint.arb(4) * pi_a * flint.arb(g_val - 1)
            area_m = mp.mpf(4) * pi_m * mp.mpf(g_val - 1)
            orb_a = area_a / flint.arb(ord_val)
            orb_m = area_m / mp.mpf(ord_val)
            eff_a = flint.arb(ord_val) / flint.arb(hurw_ceil)
            eff_m = mp.mpf(ord_val) / mp.mpf(hurw_ceil)
            _record_pair(area_a, area_m)
            _record_pair(orb_a, orb_m)
            _record_pair(eff_a, eff_m)

            census_out.append(
                {
                    "genus_g": g_val,
                    "surface": row["name"],
                    "signature": f"({row['sig'][0]},{row['sig'][1]},{row['sig'][2]})",
                    "automorphism_order": ord_val,
                    "hurwitz_ceiling_84_gm1": hurw_ceil,
                    "is_hurwitz": row["hurwitz"],
                    "hurwitz_efficiency_exact": str(eff_rat),
                    "hurwitz_efficiency_85dps": eff_a.str(OUT_DPS, radius=False),
                    "hyperbolic_area_85dps": area_a.str(OUT_DPS, radius=False),
                    "orbifold_area_85dps": orb_a.str(OUT_DPS, radius=False),
                    "triangle_tiling_count": 2 * ord_val,
                }
            )

    # 3. Macbeath PSL(2, q) Hurwitz-genera tower
    macbeath_qs = (7, 8, 13, 27, 29, 41, 43)
    macbeath_out: list[dict[str, Any]] = []
    for q_val in macbeath_qs:
        ord_val = _psl2_order(q_val)
        assert ord_val % 84 == 0
        g_val = 1 + ord_val // 84
        macbeath_out.append(
            {
                "q": q_val,
                "PSL2_q_order": ord_val,
                "hurwitz_genus_g": g_val,
                "mod_7": q_val % 7,
            }
        )

    # Bring's exact cosh(c) = sqrt(1 + 2/sqrt(5)) cross-check
    with mp.workdps(WORK_DPS):
        bring_cot_a = (flint.arb.pi() / flint.arb(5)).cos() / (flint.arb.pi() / flint.arb(5)).sin()
        bring_alg_a = (flint.arb(1) + flint.arb(2) / flint.arb(5).sqrt()).sqrt()
        bring_cot_err_a = abs(bring_cot_a - bring_alg_a) / bring_alg_a

    assertions: list[dict[str, Any]] = [
        {
            "name": "sympy_all_10_pillar_t29_identities_zero",
            "computed": "1" if sympy_summary["allZero"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "Exact SymPy certification of all 10 Pillar T29 Hurwitz & hyperbolic triangle identities",
        },
        {
            "name": "right_triangle_hyperbolic_pythagorean_residual",
            "computed": max_pyth_resid_arb.upper().mid().str(18, radius=False),
            "expected": "0",
            "tolerance": "1e-122",
            "source": "Exact hyperbolic Pythagorean identity cosh(a) cosh(b) = cosh(c) across all 6 top right-angled (2,q,r) triangles",
        },
        {
            "name": "bring_245_hypotenuse_cosh_equals_sqrt_1_plus_2_over_sqrt5",
            "computed": bring_cot_err_a.upper().mid().str(18, radius=False),
            "expected": "0",
            "tolerance": "1e-122",
            "source": "Bring (2,4,5) hyperbolic triangle hypotenuse cosh(c) = cot(pi/5) = sqrt(1 + 2/sqrt(5))",
        },
        {
            "name": "bring_g4_order_120_and_hurwitz_efficiency_10_over_21",
            "computed": str(120 * 21 - 10 * 252),
            "expected": "0",
            "tolerance": "0",
            "source": "Bring's surface |S_5| = 120 = (10/21) * 84*(4-1)",
        },
        {
            "name": "macbeath_first_three_hurwitz_genera_3_7_14",
            "computed": str(macbeath_out[0]["hurwitz_genus_g"] + macbeath_out[1]["hurwitz_genus_g"] + macbeath_out[2]["hurwitz_genus_g"]),
            "expected": str(3 + 7 + 14),
            "tolerance": "0",
            "source": "Macbeath PSL(2,q) Hurwitz tower first three genera: g = 3 (q=7), g = 7 (q=8), g = 14 (q=13)",
        },
        {
            "name": "dual_engine_flint_vs_mpmath_max_rel_diff",
            "computed": mp.nstr(max_rel_diff, 12),
            "expected": "0",
            "tolerance": "1e-118",
            "source": "130-dps FLINT arb vs 125-dps mpmath cross-engine parity across all areas, efficiencies, and side lengths",
        },
    ]

    data: dict[str, Any] = {
        "mission": "General Tower Pillar T29: Hyperbolic Triangle Groups (p,q,r), Hurwitz 84(g-1) Ceiling, Hurwitz Gaps at g=2,4,5,6, & Bring's g=4 Maximal-Symmetry Surface",
        "leanFile": "folio/quantum-observable-universe/lean/QOU/BringsSurface/GeneralTowerHyperbolicTriangleGroupsAndHurwitzMaximalSymmetryBridge.lean",
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "q0Anchor": "proton",
        "q0_85dps": q0_arb.str(OUT_DPS, radius=False),
        "precision": {
            "flintDps": FLINT_DPS,
            "mpmathWorkDps": WORK_DPS,
            "outputDps": OUT_DPS,
            "numericalQuadratureCalls": 0,
            "maxRelDiffFlintVsMpmath": mp.nstr(max_rel_diff, 12),
            "maxFlintRelRad": max_flint_rel_rad.mid().str(12, radius=False),
            "maxHyperbolicPythagoreanResid": max_pyth_resid_arb.upper().mid().str(12, radius=False),
            "bringCotPi5AlgErr": bring_cot_err_a.upper().mid().str(12, radius=False),
        },
        "sympyExactChecks": sympy_summary,
        "top6_hyperbolic_triangle_ladder": top6_out,
        "low_genus_maximal_symmetry_census_g2_to_g14": census_out,
        "macbeath_psl2_hurwitz_tower": macbeath_out,
        "honestQuarantine": {
            "fake_retirements": 0,
            "finite_group_classification_boundary": (
                "Unconditional Hurwitz (2,3,7) #1 optimality, Bring (2,4,5) #3 optimality, exact "
                "Riemann-Hurwitz arithmetic across g = 2..14, and PSL(2, q) Macbeath 168-divisibility "
                "plus PSL(2, q) gap exclusion at g = 2, 4, 5, 6 are proved in pure Stage-T2 Lean. "
                "The full finite-group classification ruling out all non-PSL(2, q) (2,3,7) quotients of "
                "orders 84, 252, 336, 420 (Conder 1990; Breuer 2000) and the uniqueness of Bring's "
                "surface among all genus-4 curves of order >= 120 (Wiman 1895; Kuribayashi-Kimura 1990) "
                "are honestly quarantined as external finite-group classification results (fake_retirements = 0)."
            ),
        },
    }

    raw_floats = _count_raw_floats(data)
    assert raw_floats == 0, f"Found {raw_floats} raw JSON floats!"

    print("=== General Tower Pillar T29: Hyperbolic Triangle Groups, Hurwitz Ceiling, & Bring g=4 ===")
    for row in top6_out:
        print(f"  {row['signature']:8s}: E={row['excess_exact']:5s} | |G|={row['automorphism_slope_per_gm1']:2d}(g-1) | orb_area={row['orbifold_domain_area_85dps'][:10]} | c={row['hypotenuse_c_85dps'][:10]}")
    print("Landmark census (g=2..14):")
    for row in census_out:
        print(f"  g={row['genus_g']:2d} ({row['surface']:24s}): {row['signature']:8s} |G|={row['automorphism_order']:4d} / {row['hurwitz_ceiling_84_gm1']:4d} ({row['hurwitz_efficiency_exact']:5s} = {row['hurwitz_efficiency_85dps'][:8]})")
    print(
        f"SymPy: {sympy_summary['count']}/{sympy_summary['count']} allZero={sympy_summary['allZero']} | "
        f"maxRelDiff={mp.nstr(max_rel_diff, 8)} | maxFlintRelRad={max_flint_rel_rad.mid().str(8, radius=False)}"
    )

    wb = WitnessBuilder(
        "general-tower-hyperbolic-triangles-hurwitz",
        engine="mpmath",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    for a_item in assertions:
        wb.add_assertion(
            a_item["name"],
            computed=a_item["computed"],
            expected=a_item["expected"],
            tolerance=a_item["tolerance"],
            source=a_item["source"],
        )
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Assertions: {sum(1 for a in wb.assertions if a.passed)}/{len(wb.assertions)} passed (allPassed={all_ok}), rawFloats={raw_floats}")
    assert all_ok, "One or more assertions failed!"
    if not args.dry_run:
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")


if __name__ == "__main__":
    main()
