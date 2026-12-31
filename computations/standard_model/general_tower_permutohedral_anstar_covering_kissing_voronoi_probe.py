"""General-Tower Pillar T13: Permutohedral A_n* Lattice Geometry, Covering Thickness theta(A_n*),
Quantizer Second Moment G(A_n*), Voronoi Volumes, Kissing Numbers, and E_8 / D_n Comparison
Across Dimensions n = 1..8.

Zero-fit, dual-engine (SymPy exact rational facet-pyramid recursion + python-flint arb 500-bit +
mpmath 135-dps) certification backing:
  folio/quantum-observable-universe/lean/QOU/Geometry/
    GeneralTowerPermutohedralAnStarCoveringKissingAndVoronoiBridge.lean

Anti-fit invariants:
  - selected = "none"
  - fitted_parameters = 0
  - fake_retirements = 0
  - zero AST float literals, zero float64 arithmetic, zero quadrature, zero raw JSON floats
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
SUBSTRATE_PY = REPO_ROOT / "tools" / "qou-substrate" / "python"
if str(SUBSTRATE_PY) not in sys.path:
    sys.path.insert(0, str(SUBSTRATE_PY))

from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 135
OUT_DPS = 90
FLINT_PREC_BITS = 500  # ~150 decimal digits


def _mp_str(val: mp.mpf, dps: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS + 20):
        return mp.nstr(val, dps, strip_zeros=False)


def _arb_str(val: flint.arb, dps: int = OUT_DPS) -> str:
    flint.ctx.prec = FLINT_PREC_BITS
    return val.str(dps, radius=False)


def _rel_diff_mp_arb(val_mp: mp.mpf, val_arb: flint.arb) -> mp.mpf:
    with mp.workdps(WORK_DPS + 20):
        arb_mid = mp.mpf(val_arb.str(WORK_DPS + 12, radius=False))
        diff = abs(val_mp - arb_mid)
        denom = abs(val_mp)
        if denom == 0:
            return diff
        return diff / denom


def _rat_to_mp(r: sp.Rational) -> mp.mpf:
    with mp.workdps(WORK_DPS + 20):
        return mp.mpf(int(r.p)) / mp.mpf(int(r.q))


def _rat_to_arb(r: sp.Rational) -> flint.arb:
    flint.ctx.prec = FLINT_PREC_BITS
    return flint.arb(int(r.p)) / flint.arb(int(r.q))


def _unit_ball_vol_dual(n: int) -> tuple[mp.mpf, flint.arb]:
    """Exact n-dimensional unit-ball volume V_n = pi^(n/2) / Gamma(n/2 + 1)."""
    flint.ctx.prec = FLINT_PREC_BITS
    pi_arb = flint.arb.pi()
    nh_arb = flint.arb(n) / flint.arb(2)
    vn_arb = (pi_arb**nh_arb) / (nh_arb + flint.arb(1)).gamma()
    with mp.workdps(WORK_DPS + 20):
        nh_mp = mp.mpf(n) / mp.mpf(2)
        vn_mp = mp.power(mp.pi, nh_mp) / mp.gamma(nh_mp + mp.mpf(1))
    return vn_mp, vn_arb


def _permutohedron_exact_moments_n1_to_n8() -> tuple[dict[int, sp.Expr], dict[int, sp.Rational]]:
    """Exact first-principles SymPy pyramid recursion over the 2^(n+1)-2 facets of
    the permutohedron V(A_n*): each facet F_S (|S|=k) is the orthogonal product
      c_S + (k/(n+1)) V(A_{k-1}*) x ((n+1-k)/(n+1)) V(A_{n-k}*)
    with distance h_k = sqrt(k(n+1-k) / (4(n+1))) from the origin.
    Simultaneously derives Vol(V(A_n*)) = 1/sqrt(n+1) and exact rational <||x||^2>_{V(A_n*)}.
    """
    vol: dict[int, sp.Expr] = {0: sp.Integer(1)}
    i2: dict[int, sp.Expr] = {0: sp.Integer(0)}
    avg_r2: dict[int, sp.Rational] = {}

    for n in range(1, 9):
        big_n = n + 1
        tot_vol = sp.Integer(0)
        tot_i2 = sp.Integer(0)
        for k in range(1, big_n):
            m = big_n - k
            num_facets = sp.binomial(big_n, k)
            a = sp.Rational(k, big_n)
            b = sp.Rational(m, big_n)
            c_sq = sp.Rational(k * m, 4 * big_n)
            h = sp.sqrt(c_sq)
            vol_b = (a ** (k - 1) * vol[k - 1]) * (b ** (m - 1) * vol[m - 1])
            i2_b = (
                (a ** (k + 1) * i2[k - 1]) * (b ** (m - 1) * vol[m - 1])
                + (a ** (k - 1) * vol[k - 1]) * (b ** (m + 1) * i2[m - 1])
            )
            tot_vol += num_facets * (h / n) * vol_b
            tot_i2 += num_facets * (h / (n + 2)) * (c_sq * vol_b + i2_b)
        vol[n] = sp.simplify(tot_vol)
        i2[n] = sp.simplify(tot_i2)
        ratio = sp.simplify(i2[n] / vol[n])
        assert isinstance(ratio, sp.Rational)
        avg_r2[n] = ratio
        assert sp.simplify(vol[n] - 1 / sp.sqrt(big_n)) == 0
    return vol, avg_r2


def _build_anstar_and_classical_audit() -> tuple[dict[str, Any], list[mp.mpf]]:
    """Complete n = 1..8 permutohedral A_n* geometry + comparison against Z^n and
    optimal sphere-packing lattices (Z, A_2, D_3, D_4, D_5, E_6, E_7, E_8).
    """
    flint.ctx.prec = FLINT_PREC_BITS
    _, avg_r2_map = _permutohedron_exact_moments_n1_to_n8()
    rel_diffs: list[mp.mpf] = []

    # Classical optimal sphere-packing reference lattices (Conway-Sloane SPLAG Tables 1.2 & 2.1):
    # (name, det, kissing, R_pack_sq, R_cov_sq)
    opt_pack_specs: dict[int, tuple[str, sp.Rational, int, sp.Rational, sp.Rational]] = {
        1: ("Z_1", sp.Rational(1), 2, sp.Rational(1, 4), sp.Rational(1, 4)),
        2: ("A_2", sp.Rational(3), 6, sp.Rational(1, 2), sp.Rational(2, 3)),
        3: ("D_3_FCC", sp.Rational(4), 12, sp.Rational(1, 2), sp.Rational(1)),
        4: ("D_4", sp.Rational(4), 24, sp.Rational(1, 2), sp.Rational(1)),
        5: ("D_5", sp.Rational(4), 40, sp.Rational(1, 2), sp.Rational(5, 4)),
        6: ("E_6", sp.Rational(3), 72, sp.Rational(1, 2), sp.Rational(4, 3)),
        7: ("E_7", sp.Rational(2), 126, sp.Rational(1, 2), sp.Rational(3, 2)),
        8: ("E_8", sp.Rational(1), 240, sp.Rational(1, 2), sp.Rational(1)),
    }

    rows: list[dict[str, Any]] = []

    for n in range(1, 9):
        big_n = n + 1
        vn_mp, vn_arb = _unit_ball_vol_dual(n)

        k_dual = 2 if n == 1 else 2 * (n + 1)
        k_primal = n * (n + 1)
        facets = 2 ** (n + 1) - 2
        r_cov_sq = sp.Rational(n * (n + 2), 12 * big_n)
        r_pack_sq = sp.Rational(n, 4 * big_n)
        ratio_sq = sp.Rational(n + 2, 3)
        avg_r2_rat = avg_r2_map[n]
        g_coeff_rat = sp.Rational(avg_r2_rat, n)

        # Verify exact deep-hole sum-of-squares formula directly
        dh_sum = sum((2 * k - n) ** 2 for k in range(n + 1))
        assert 3 * dh_sum == n * (n + 1) * (n + 2)

        opt_name, opt_det, opt_kiss, opt_rpack_sq, opt_rcov_sq = opt_pack_specs[n]

        with mp.workdps(WORK_DPS + 20):
            # A_n* invariants
            sqrt_n1_mp = mp.sqrt(mp.mpf(big_n))
            sqrt_n1_arb = flint.arb(big_n).sqrt()
            vol_mp = mp.mpf(1) / sqrt_n1_mp
            vol_arb = flint.arb(1) / sqrt_n1_arb

            rcov_mp = mp.sqrt(_rat_to_mp(r_cov_sq))
            rcov_arb = _rat_to_arb(r_cov_sq).sqrt()
            rpack_mp = mp.sqrt(_rat_to_mp(r_pack_sq))
            rpack_arb = _rat_to_arb(r_pack_sq).sqrt()

            theta_an_mp = vn_mp * mp.power(rcov_mp, n) * sqrt_n1_mp
            theta_an_arb = vn_arb * (rcov_arb**n) * sqrt_n1_arb
            delta_an_mp = vn_mp * mp.power(rpack_mp, n) * sqrt_n1_mp
            delta_an_arb = vn_arb * (rpack_arb**n) * sqrt_n1_arb

            # Exact quantizer dimensionless second moment G(A_n*) = (avg_r2 / n) * (n+1)^(1/n)
            g_an_mp = _rat_to_mp(g_coeff_rat) * mp.power(mp.mpf(big_n), mp.mpf(1) / mp.mpf(n))
            g_an_arb = _rat_to_arb(g_coeff_rat) * (flint.arb(big_n) ** (flint.arb(1) / flint.arb(n)))

            # Zador n-sphere lower bound G(S_n) = (1 / (n + 2)) * V_n^(-2/n)
            g_ball_mp = (mp.mpf(1) / mp.mpf(n + 2)) * mp.power(vn_mp, mp.mpf(-2) / mp.mpf(n))
            g_ball_arb = (flint.arb(1) / flint.arb(n + 2)) * (vn_arb ** (flint.arb(-2) / flint.arb(n)))

            # Hypercubic Z^n covering thickness & packing density
            theta_zn_mp = vn_mp * mp.power(mp.sqrt(mp.mpf(n)) / mp.mpf(2), n)
            theta_zn_arb = vn_arb * ((flint.arb(n).sqrt() / flint.arb(2)) ** n)
            delta_zn_mp = vn_mp / mp.power(mp.mpf(2), n)
            delta_zn_arb = vn_arb / (flint.arb(2) ** n)

            # Optimal packing reference lattice covering thickness & packing density
            opt_sqrt_det_mp = mp.sqrt(_rat_to_mp(opt_det))
            opt_sqrt_det_arb = _rat_to_arb(opt_det).sqrt()
            theta_opt_mp = vn_mp * mp.power(mp.sqrt(_rat_to_mp(opt_rcov_sq)), n) / opt_sqrt_det_mp
            theta_opt_arb = vn_arb * ((_rat_to_arb(opt_rcov_sq).sqrt()) ** n) / opt_sqrt_det_arb
            delta_opt_mp = vn_mp * mp.power(mp.sqrt(_rat_to_mp(opt_rpack_sq)), n) / opt_sqrt_det_mp
            delta_opt_arb = vn_arb * ((_rat_to_arb(opt_rpack_sq).sqrt()) ** n) / opt_sqrt_det_arb

            # Covering advantage ratio theta(opt_pack) / theta(A_n*) and theta(Z^n) / theta(A_n*)
            cov_ratio_opt_over_an_mp = theta_opt_mp / theta_an_mp
            cov_ratio_opt_over_an_arb = theta_opt_arb / theta_an_arb
            cov_ratio_zn_over_an_mp = theta_zn_mp / theta_an_mp
            cov_ratio_zn_over_an_arb = theta_zn_arb / theta_an_arb
            pack_ratio_opt_over_an_mp = delta_opt_mp / delta_an_mp
            pack_ratio_opt_over_an_arb = delta_opt_arb / delta_an_arb

            rds = [
                _rel_diff_mp_arb(vol_mp, vol_arb),
                _rel_diff_mp_arb(theta_an_mp, theta_an_arb),
                _rel_diff_mp_arb(delta_an_mp, delta_an_arb),
                _rel_diff_mp_arb(g_an_mp, g_an_arb),
                _rel_diff_mp_arb(g_ball_mp, g_ball_arb),
                _rel_diff_mp_arb(theta_zn_mp, theta_zn_arb),
                _rel_diff_mp_arb(delta_zn_mp, delta_zn_arb),
                _rel_diff_mp_arb(theta_opt_mp, theta_opt_arb),
                _rel_diff_mp_arb(delta_opt_mp, delta_opt_arb),
                _rel_diff_mp_arb(cov_ratio_opt_over_an_mp, cov_ratio_opt_over_an_arb),
                _rel_diff_mp_arb(cov_ratio_zn_over_an_mp, cov_ratio_zn_over_an_arb),
                _rel_diff_mp_arb(pack_ratio_opt_over_an_mp, pack_ratio_opt_over_an_arb),
            ]
            rel_diffs.extend(rds)

            rows.append(
                {
                    "n_dim": n,
                    "lattice": f"A_{n}^*",
                    "det_primal_An": big_n,
                    "det_dual_AnStar_exact": f"1/{big_n}",
                    "voronoi_volume_mp": _mp_str(vol_mp, OUT_DPS),
                    "voronoi_volume_arb": _arb_str(vol_arb, OUT_DPS),
                    "kissing_AnStar": k_dual,
                    "kissing_An_primal": k_primal,
                    "voronoi_facets_2pow_n1_minus_2": facets,
                    "R_cov_sq_exact": str(r_cov_sq),
                    "R_pack_sq_exact": str(r_pack_sq),
                    "R_cov_sq_over_R_pack_sq_exact": str(ratio_sq),
                    "theta_AnStar_mp": _mp_str(theta_an_mp, OUT_DPS),
                    "theta_AnStar_arb": _arb_str(theta_an_arb, OUT_DPS),
                    "delta_AnStar_mp": _mp_str(delta_an_mp, OUT_DPS),
                    "delta_AnStar_arb": _arb_str(delta_an_arb, OUT_DPS),
                    "avg_r2_permutohedron_exact": str(avg_r2_rat),
                    "G_AnStar_rational_prefactor_exact": str(g_coeff_rat),
                    "G_AnStar_mp": _mp_str(g_an_mp, OUT_DPS),
                    "G_AnStar_arb": _arb_str(g_an_arb, OUT_DPS),
                    "G_ball_Zador_lower_bound_mp": _mp_str(g_ball_mp, OUT_DPS),
                    "beats_Zn_quantizer_1_over_12": bool(g_an_mp < mp.mpf(1) / mp.mpf(12)) if n >= 2 else False,
                    "theta_Zn_mp": _mp_str(theta_zn_mp, OUT_DPS),
                    "delta_Zn_mp": _mp_str(delta_zn_mp, OUT_DPS),
                    "optimal_packing_ref": opt_name,
                    "optimal_packing_kissing": opt_kiss,
                    "theta_opt_pack_ref_mp": _mp_str(theta_opt_mp, OUT_DPS),
                    "theta_opt_pack_ref_arb": _arb_str(theta_opt_arb, OUT_DPS),
                    "delta_opt_pack_ref_mp": _mp_str(delta_opt_mp, OUT_DPS),
                    "delta_opt_pack_ref_arb": _arb_str(delta_opt_arb, OUT_DPS),
                    "covering_ratio_theta_opt_over_theta_AnStar_mp": _mp_str(cov_ratio_opt_over_an_mp, OUT_DPS),
                    "covering_ratio_theta_Zn_over_theta_AnStar_mp": _mp_str(cov_ratio_zn_over_an_mp, OUT_DPS),
                    "packing_ratio_delta_opt_over_delta_AnStar_mp": _mp_str(pack_ratio_opt_over_an_mp, OUT_DPS),
                    "anstar_beats_opt_pack_ref_in_covering": bool(theta_an_mp < theta_opt_mp),
                    "max_rung_rel_diff": mp.nstr(max(rds), 12),
                }
            )

    # Exact closed-form check for A_4* covering thickness 2*pi^2 / (5*sqrt(5))
    with mp.workdps(WORK_DPS + 20):
        theta_a4_closed_mp = (mp.mpf(2) * mp.pi**2) / (mp.mpf(5) * mp.sqrt(mp.mpf(5)))
        theta_a4_closed_arb = (flint.arb(2) * flint.arb.pi() ** 2) / (
            flint.arb(5) * flint.arb(5).sqrt()
        )
        d4_over_a4_closed_mp = (mp.mpf(5) * mp.sqrt(mp.mpf(5))) / mp.mpf(8)
        d4_over_a4_closed_arb = (flint.arb(5) * flint.arb(5).sqrt()) / flint.arb(8)
        rel_diffs.extend(
            [
                _rel_diff_mp_arb(theta_a4_closed_mp, theta_a4_closed_arb),
                _rel_diff_mp_arb(d4_over_a4_closed_mp, d4_over_a4_closed_arb),
            ]
        )
        closed_checks = {
            "theta_A4Star_2pi2_over_5sqrt5_mp": _mp_str(theta_a4_closed_mp, OUT_DPS),
            "theta_A4Star_2pi2_over_5sqrt5_arb": _arb_str(theta_a4_closed_arb, OUT_DPS),
            "theta_D4_over_theta_A4Star_5sqrt5_over_8_mp": _mp_str(d4_over_a4_closed_mp, OUT_DPS),
            "theta_D4_over_theta_A4Star_5sqrt5_over_8_arb": _arb_str(d4_over_a4_closed_arb, OUT_DPS),
        }

    return {
        "rungs_n1_to_n8": rows,
        "a4star_closed_form_checks": closed_checks,
        "honest_covering_vs_packing_summary": {
            "anstar_proven_optimal_lattice_covering_dims": [1, 2, 3, 4, 5],
            "n6_to_n8_note": (
                "A_n* is the provably optimal lattice sphere covering in n = 1..5 (Voronoi 1908, "
                "Bambah 1954, Delone-Ryskov 1963, Ryshkov-Baranovskii 1975) and strictly beats "
                "every optimal packing lattice in covering across n = 3..8 (1.431x vs D_3, 1.398x "
                "vs D_4, 2.164x vs D_5, 2.772x vs E_6, 4.514x vs E_7, and 1.107x vs E_8 where "
                "theta(A_8*) = 3.665848 < 4.058712 = theta(E_8) = pi^4/24) and beats Z^n for all "
                "n >= 2 (by 2.795x at n = 4 and 17.715x at n = 8). Conversely, D_n and E_n "
                "dominate A_n* in sphere packing (e.g. Delta(E_8) = pi^4/384 = 0.25367 vs "
                "Delta(A_8*) = 0.02969, an 8.543x advantage, K(E_8) = 240 vs K(A_8*) = 18), and "
                "for n >= 6 Schurmann-Vallentin (2006) proved non-A_n* lattices (L_6^c, theta ~ 2.465) "
                "beat A_6* (theta = 2.5511) in covering."
            ),
        },
    }, rel_diffs


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for witness JSON (default: script directory)",
    )
    args = parser.parse_args()

    audit, rds = _build_anstar_and_classical_audit()

    with mp.workdps(WORK_DPS + 20):
        max_rel_diff = max(rds)
        max_rel_diff_str = mp.nstr(max_rel_diff, 12)

    wb = WitnessBuilder(
        name="general-tower-permutohedral-anstar-covering-kissing-voronoi",
        engine="python",
        output_dir=args.out_dir,
        _script_path=THIS,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_description(
        "General-Tower Pillar T13: Permutohedral A_n* lattice invariants, covering thickness "
        "theta(A_n*), packing density Delta(A_n*), first-principles permutohedral pyramid "
        "quantizer second moment G(A_n*), kissing numbers, Voronoi facets, and D_n/E_n/Z^n "
        "comparison across n = 1..8 at 135-dps dual FLINT+mpmath precision."
    )

    rows = audit["rungs_n1_to_n8"]
    cc = audit["a4star_closed_form_checks"]

    # Exact structural assertions
    wb.add_assertion("n1_A1star_kissing_equals_2", str(rows[0]["kissing_AnStar"]), "2", tolerance="0")
    wb.add_assertion("n4_A4star_kissing_equals_10", str(rows[3]["kissing_AnStar"]), "10", tolerance="0")
    wb.add_assertion("n4_A4star_voronoi_facets_equals_30", str(rows[3]["voronoi_facets_2pow_n1_minus_2"]), "30", tolerance="0")
    wb.add_assertion("n4_A4star_RcovSq_over_RpackSq_equals_2", rows[3]["R_cov_sq_over_R_pack_sq_exact"], "2", tolerance="0")
    wb.add_assertion("n8_A8star_kissing_equals_18", str(rows[7]["kissing_AnStar"]), "18", tolerance="0")
    wb.add_assertion("n8_A8star_voronoi_facets_equals_510", str(rows[7]["voronoi_facets_2pow_n1_minus_2"]), "510", tolerance="0")
    wb.add_assertion("n8_E8_kissing_equals_240", str(rows[7]["optimal_packing_kissing"]), "240", tolerance="0")

    # Exact permutohedral pyramid quantizer rational assertions
    wb.add_assertion("n1_avg_r2_equals_1_over_24", rows[0]["avg_r2_permutohedron_exact"], "1/24", tolerance="0")
    wb.add_assertion("n2_avg_r2_equals_5_over_54", rows[1]["avg_r2_permutohedron_exact"], "5/54", tolerance="0")
    wb.add_assertion("n3_avg_r2_equals_19_over_128", rows[2]["avg_r2_permutohedron_exact"], "19/128", tolerance="0")
    wb.add_assertion("n4_avg_r2_equals_389_over_1875", rows[3]["avg_r2_permutohedron_exact"], "389/1875", tolerance="0")

    # Dual-engine 135-dps parity assertions across n = 1..8
    wb.add_assertion(
        "n4_theta_A4star_matches_2pi2_over_5sqrt5",
        rows[3]["theta_AnStar_mp"],
        cc["theta_A4Star_2pi2_over_5sqrt5_arb"],
        tolerance="1e-120",
    )
    wb.add_assertion(
        "n4_theta_D4_over_theta_A4star_matches_5sqrt5_over_8",
        rows[3]["covering_ratio_theta_opt_over_theta_AnStar_mp"],
        cc["theta_D4_over_theta_A4Star_5sqrt5_over_8_arb"],
        tolerance="1e-120",
    )
    for idx in (1, 2, 3, 4, 5, 6, 7):
        n_val = idx + 1
        wb.add_assertion(
            f"n{n_val}_theta_AnStar_dual_engine_parity",
            rows[idx]["theta_AnStar_mp"],
            rows[idx]["theta_AnStar_arb"],
            tolerance="1e-120",
        )
        wb.add_assertion(
            f"n{n_val}_G_AnStar_dual_engine_parity",
            rows[idx]["G_AnStar_mp"],
            rows[idx]["G_AnStar_arb"],
            tolerance="1e-120",
        )
    wb.add_assertion(
        "n8_delta_E8_dual_engine_parity",
        rows[7]["delta_opt_pack_ref_mp"],
        rows[7]["delta_opt_pack_ref_arb"],
        tolerance="1e-120",
    )
    wb.add_assertion(
        "n8_theta_E8_dual_engine_parity",
        rows[7]["theta_opt_pack_ref_mp"],
        rows[7]["theta_opt_pack_ref_arb"],
        tolerance="1e-120",
    )

    payload = {
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "General-Tower Pillar T13 certifies pure lattice geometry of A_n*, Z^n, D_n, and E_n "
            "across dimensions n = 1..8; no substrate q_0 value is read."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "parameters": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "dimensions": [1, 2, 3, 4, 5, 6, 7, 8],
        },
        "permutohedral_anstar_geometry_n1_to_n8": audit,
        "max_dual_engine_rel_diff": max_rel_diff_str,
    }

    out_path = wb.save(payload)

    # Normalize scriptFile for witness-parity.py and prune absent cvxpy key
    doc = json.loads(out_path.read_text(encoding="utf-8"))
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    if doc.get("environment", {}).get("cvxpy") == "absent":
        doc["environment"].pop("cvxpy", None)
    out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")

    print(
        f"Wrote {out_path} | allPassed={doc.get('allPassed')} | "
        f"assertions={len(doc.get('assertions', []))} | "
        f"max_dual_engine_rel_diff={max_rel_diff_str}"
    )
    return 0 if doc.get("allPassed") else 1


if __name__ == "__main__":
    raise SystemExit(main())
