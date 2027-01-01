#!/usr/bin/env python3
# polynomial_q_not_applicable: verifies exact SymPy identities and dual-engine 120/115/85-dps FLINT+mpmath A_d* lattice & d=4 spacetime uniqueness comparative table across d in {2, 3, 4, 5, 6, 8}.
"""Dual-engine 120/115/85-dps witness probe for Generic-Dimension A_d* Isotropy & d=4 Uniqueness.

Paired with the pure Stage-T2 Lean module
`QOU.StandardModel.GenericDimensionAdStarIsotropyAndD4UniquenessBridge`:
  1. Generic A_d* simplex Gram matrix G_{ij} = delta_{ij} - 1/(d+1), shell norms
     ||e_a||^2 = d/(d+1), ||e_a + e_b||^2 = 2(d-1)/(d+1), 2nd-rank isotropic trace
     (d+1)/d, 4th-rank anisotropy decomposition (7 - d) S_1 + S_2 = 6 ||u||^4 (C_2 = 12,
     C_4 = 2, c_s^2 = 1/6, recovering #21836 at d=4), and single-simplex quartic defect
     (d-1)(d-2)/(d(d+2)).
  2. Fivefold d = 4 spacetime uniqueness lock: Hodge 2-form self-duality (d-2 = 2 and
     C(d-1,1) = C(d-1,2)), Yang-Mills marginality (4 - d = 0), nonzero Weyl curvature
     (dim Weyl(d) > 0 iff d >= 4), and Ehrenfest circular-orbit stability ((d-3)(5-d) > 0
     iff d = 4).
  3. Comparative A_d / A_d* determinant & kissing-number table across d in {2, 3, 4, 5, 6, 8}.

Zero numerical quadrature, zero fitted parameters (`fitted_parameters = 0`),
zero model selection (`selected = "none"`), zero premature retirements
(`fake_retirements = 0`), zero raw JSON floats.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

_THIS = Path(__file__).resolve()
_REPO_ROOT = _THIS.parents[2]
for _p in (
    str(_REPO_ROOT / "tools" / "qou-substrate" / "python"),
    str(_REPO_ROOT / "scripts"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
MP_DPS = 115
OUT_DPS = 85

flint.ctx.dps = WORK_DPS

DIM_BENCHMARKS: list[int] = [2, 3, 4, 5, 6, 8]


def _arb_mid_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().str(12, radius=False)


def _rel_diff_mp(a_str_cmp: str, b_mp: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        a_mp = mp.mpf(a_str_cmp)
        denom = abs(b_mp)
        if denom == 0:
            return abs(a_mp - b_mp)
        return abs(a_mp - b_mp) / denom


def run_symbolic_identities() -> dict[str, object]:
    """Verify exact polynomial/rational identities with SymPy (all defects must be 0)."""
    d, s2, s4, k, r0p = sp.symbols("d S2 S4 k r0p")
    lsq = (d - 3) * k * r0p

    checks: dict[str, str] = {
        "gram_diag_norm_sq": str(
            sp.simplify((d**2 + d) / (d + 1) ** 2 - d / (d + 1))
        ),
        "gram_offdiag_inner": str(
            sp.simplify((-2 * d + (d - 1)) / (d + 1) ** 2 - (-1 / (d + 1)))
        ),
        "shell2_norm_sq_2d_sub_1_over_d_plus_1": str(
            sp.simplify(2 * d / (d + 1) - 2 / (d + 1) - 2 * (d - 1) / (d + 1))
        ),
        "two_shell_count_d_plus_1_d_plus_2": str(
            sp.simplify(2 * (d + 1) + d * (d + 1) - (d + 1) * (d + 2))
        ),
        "isotropic_c2_universal_12": str(
            sp.simplify((7 - d) * 2 + 2 * (d - 1) - 12)
        ),
        "isotropic_fourth_rank_cancellation": str(
            sp.simplify((7 - d) * (2 * s4) + (6 * s2**2 + 2 * (d - 7) * s4) - 6 * s2**2)
        ),
        "single_simplex_quartic_anisotropy_defect": str(
            sp.simplify(
                (d + 1) * (d + 2) * (d**4 + d)
                - 3 * d * (d * (d + 1)) ** 2
                - d * (d + 1) ** 3 * (d - 1) * (d - 2)
            )
        ),
        "ehrenfest_circular_orbit_second_deriv": str(
            sp.simplify(3 * lsq - (d - 3) * (d - 2) * k * r0p - (d - 3) * (5 - d) * k * r0p)
        ),
        "em_component_equality_d_sub_4_factor": str(
            sp.simplify((d - 1) * (d - 2) - 2 * (d - 1) - (d - 1) * (d - 4))
        ),
        "det_ad_times_det_adstar_eq_1": str(
            sp.simplify((d + 1) * (sp.Integer(1) / (d + 1)) - 1)
        ),
    }

    return {
        "identities": checks,
        "count": len(checks),
        "allZero": all(val == "0" for val in checks.values()),
    }


def run_dual_engine_witness() -> dict[str, object]:
    """Compute the comparative A_d / A_d* and d=4 spacetime uniqueness table in FLINT + mpmath."""
    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
    q_arb = flint.arb(q0_str)
    with mp.workdps(MP_DPS):
        q_mp = q_at(MP_DPS)

    records: dict[str, dict[str, str]] = {}
    table: dict[str, dict[str, object]] = {}
    max_rel = mp.mpf(0)
    max_rad = flint.arb(0)

    def _record(name: str, a_val: flint.arb, m_val: mp.mpf) -> None:
        nonlocal max_rel, max_rad
        with mp.workdps(MP_DPS):
            a_str_out = _arb_mid_str(a_val, OUT_DPS)
            a_str_cmp = _arb_mid_str(a_val, MP_DPS)
            r_str = _arb_rad_str(a_val)
            m_str = mp.nstr(m_val, OUT_DPS)
            rd = _rel_diff_mp(a_str_cmp, m_val)
            if rd > max_rel:
                max_rel = rd
            rel_rad = a_val.rad() / abs(a_val.mid()) if a_val.mid() != 0 else a_val.rad()
            if rel_rad > max_rad:
                max_rad = rel_rad
            records[name] = {
                "flintMid": a_str_out,
                "flintRad": r_str,
                "mpmath": m_str,
                "relDiff": mp.nstr(rd, 12),
            }

    _record("q0", q_arb, q_mp)

    d4_unique_dims: list[int] = []
    for d in DIM_BENCHMARKS:
        det_star_arb = flint.arb(1) / flint.arb(d + 1)
        norm1_arb = flint.arb(d) / flint.arb(d + 1)
        norm2_arb = flint.arb(2 * (d - 1)) / flint.arb(d + 1)
        iso2_arb = flint.arb(d + 1) / flint.arb(d)
        defect4_arb = flint.arb((d - 1) * (d - 2)) / flint.arb(d * (d + 2))
        cos_arb = -flint.arb(1) / flint.arb(d)

        with mp.workdps(MP_DPS):
            det_star_mp = mp.mpf(1) / mp.mpf(d + 1)
            norm1_mp = mp.mpf(d) / mp.mpf(d + 1)
            norm2_mp = mp.mpf(2 * (d - 1)) / mp.mpf(d + 1)
            iso2_mp = mp.mpf(d + 1) / mp.mpf(d)
            defect4_mp = mp.mpf((d - 1) * (d - 2)) / mp.mpf(d * (d + 2))
            cos_mp = -mp.mpf(1) / mp.mpf(d)

        _record(f"d{d}_det_AdStar", det_star_arb, det_star_mp)
        _record(f"d{d}_shell1_normSq", norm1_arb, norm1_mp)
        _record(f"d{d}_shell2_normSq", norm2_arb, norm2_mp)
        _record(f"d{d}_iso2_trace_factor", iso2_arb, iso2_mp)
        _record(f"d{d}_quartic_anisotropy_defect", defect4_arb, defect4_mp)
        _record(f"d{d}_simplex_cosine", cos_arb, cos_mp)

        weyl_dim = (d * (d + 1) * (d + 2) * (d - 3)) // 12 if d >= 3 else 0
        ehrenfest = (d - 3) * (5 - d)
        hodge_sd = (d - 2) == 2
        ym_marginal = (4 - d) == 0
        em_equal = (d - 1) == ((d - 1) * (d - 2)) // 2
        if weyl_dim > 0 and ehrenfest > 0 and hodge_sd and ym_marginal and em_equal:
            d4_unique_dims.append(d)

        table[f"d={d}"] = {
            "d": d,
            "det_Ad": d + 1,
            "det_AdStarExact": f"1/{d + 1}",
            "coord_Z_Ad": d * (d + 1),
            "kissing_S1_AdStar": 2 * (d + 1),
            "twoShellCount": (d + 1) * (d + 2),
            "isotropicWeightW1": 7 - d,
            "positiveWeightIsotropy": (7 - d) > 0,
            "shell1NormSqExact": f"{d}/{d + 1}",
            "shell2NormSqExact": f"{2 * (d - 1)}/{d + 1}",
            "quarticAnisotropyDefect": _arb_mid_str(defect4_arb, 24),
            "dimWeyl": weyl_dim,
            "ehrenfestFactor": ehrenfest,
            "hodgeTwoFormSelfDual": hodge_sd,
            "ymScaleInvariant": ym_marginal,
            "emComponentsEqual": em_equal,
        }

    with mp.workdps(MP_DPS):
        max_rel_str = mp.nstr(max_rel, 12)
        dual_ok = bool(max_rel < mp.mpf("1e-110"))
        rad_ok = bool(max_rad < flint.arb("1e-112"))
        d4_unique_ok = d4_unique_dims == [4]
        a4_matches_21836_ok = bool(
            table["d=4"]["coord_Z_Ad"] == 20
            and table["d=4"]["kissing_S1_AdStar"] == 10
            and table["d=4"]["twoShellCount"] == 30
            and table["d=4"]["isotropicWeightW1"] == 3
            and table["d=4"]["dimWeyl"] == 10
        )
        d2_iso_d8_obstructed_ok = bool(
            records["d2_quartic_anisotropy_defect"]["flintMid"] == "0"
            and table["d=8"]["positiveWeightIsotropy"] is False
        )

    return {
        "q0Anchor": "proton",
        "workDpsFlint": WORK_DPS,
        "workDpsMpmath": MP_DPS,
        "outputDps": OUT_DPS,
        "dimensionTable": table,
        "quantities": records,
        "maxRelDiffFlintVsMpmath": max_rel_str,
        "maxFlintRelRad": _arb_mid_str(max_rad, 12),
        "checks": {
            "dualEngineAgreeBelow1e110": dual_ok,
            "flintRelRadiusBelow1e112": rad_ok,
            "uniqueFivefoldD4LockVerified": d4_unique_ok,
            "a4StarMatches21836AndWeyl10": a4_matches_21836_ok,
            "d2ZeroDefectAndD8PositiveWeightObstructed": d2_iso_d8_obstructed_ok,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generic-Dimension A_d* Isotropy & d=4 Spacetime Uniqueness Probe"
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Run all checks and print summary without writing witness JSON.",
    )
    args = parser.parse_args()

    sym = run_symbolic_identities()
    dual = run_dual_engine_witness()

    assertions = [
        (
            "sympy_all_ten_adstar_and_d4_identities_zero_defect",
            bool(sym["allZero"]),
            f"count={sym['count']}",
        ),
        (
            "dual_engine_flint_vs_mpmath_below_1e110",
            bool(dual["checks"]["dualEngineAgreeBelow1e110"]),
            f"maxRelDiff={dual['maxRelDiffFlintVsMpmath']}",
        ),
        (
            "flint_certified_rel_radius_below_1e112",
            bool(dual["checks"]["flintRelRadiusBelow1e112"]),
            f"maxFlintRelRad={dual['maxFlintRelRad']}",
        ),
        (
            "fivefold_spacetime_uniqueness_selects_d4_only",
            bool(dual["checks"]["uniqueFivefoldD4LockVerified"]),
            "Weyl>0 & Ehrenfest>0 & HodgeSD & YM_marginal & E=B iff d=4",
        ),
        (
            "a4_star_recovers_21836_3S1_plus_S2_and_weyl_10",
            bool(dual["checks"]["a4StarMatches21836AndWeyl10"]),
            "Z=20, |S1|=10=dim(Weyl), |S1|+|S2|=30, w1=3",
        ),
        (
            "d2_isotropic_and_d8_positive_weight_obstructed",
            bool(dual["checks"]["d2ZeroDefectAndD8PositiveWeightObstructed"]),
            "Delta4(2)=0 and w1(8)=-1<0",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    print(f"Generic-Dim A_d* Wave-3 Probe: {sum(ok for _, ok, _ in assertions)}/{len(assertions)} passed")
    print(f"  SymPy identities: {sym['count']}/{sym['count']} allZero={sym['allZero']}")
    print(f"  Dual-engine maxRelDiff: {dual['maxRelDiffFlintVsMpmath']}")
    print(f"  FLINT maxRelRad: {dual['maxFlintRelRad']}")
    for lbl, row in dual["dimensionTable"].items():
        print(
            f"  {lbl:4s} det={row['det_Ad']} Z={row['coord_Z_Ad']:2d} |S1|={row['kissing_S1_AdStar']:2d} "
            f"2shell={row['twoShellCount']:2d} w1={row['isotropicWeightW1']:2d} "
            f"Weyl={row['dimWeyl']:3d} Ehr={row['ehrenfestFactor']:3d} "
            f"HodgeSD={row['hodgeTwoFormSelfDual']}"
        )

    if not all_passed:
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL: {name}: {detail}", file=sys.stderr)
        return 1

    if args.dry_run:
        return 0

    wb = (
        WitnessBuilder(
            "generic-dim-adstar-isotropy-d4-uniqueness",
            engine="python-flint+mpmath",
            output_dir=_THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_description(
            "Exact SymPy algebraic identities and dual-engine 120/115/85-dps FLINT+mpmath "
            "comparative table for Generic-Dimension A_d* Lattice Isotropy, Determinants, "
            "and Fivefold d=4 Spacetime Uniqueness Lock across d in {2, 3, 4, 5, 6, 8}."
        )
    )
    wb.add_parameter("q0Anchor", "proton")
    wb.add_parameter("selected", "none")
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("workDpsFlint", WORK_DPS)
    wb.add_parameter("workDpsMpmath", MP_DPS)
    wb.add_parameter("outputDps", OUT_DPS)

    wb.add_data("symbolicIdentities", sym)
    wb.add_data("dualEngine", dual)

    for name, ok, detail in assertions:
        wb.add_assertion(
            name,
            "1" if ok else "0",
            "1",
            "0",
            source=detail,
        )

    out_path = wb.save({
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates generic-dimension A_d* isotropy and d=4 uniqueness witnesses "
            "at canonical proton pin q_at"
        ),
    })
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
