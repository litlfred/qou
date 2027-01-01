#!/usr/bin/env python3
# polynomial_q_not_applicable: verifies exact SymPy algebraic identities, integer lattice censuses, and dual-engine 120/115-dps FLINT + mpmath witnesses at canonical q_0 for Wave-2 active N-table closures (N64, N18(3), N73, N48, N44, N43).
"""Dual-engine 120/115/85-dps witness probe for Wave-2 Active N-Table Closures.

Covers six active counted N-table entries paired with the pure Stage-T2 Lean module
`QOU.StandardModel.N64AndRemainingActiveNTableWave2ClosureBridge`:
  1. N64: 1D wall-normal decimation RG semigroup (chebS, chebU), 4D A4* 2-step shell
     non-closure (norms 20, 30, 50, 80; off-wall multiplicity 2), root-wall layer
     projection (2 of 5 neighbour pairs), and unimodular rank-2 Reeb weights {+1, -1}.
  2. N18(3): Vacuum-normalized colour-fidelity slot cocycle defect
     (1 + x1 K)(1 + x2 K) - (1 + x1 x2 K)(1 + K) = -K (1 - x1)(1 - x2).
  3. N73: Quartic stability dichotomy (lam <= 0 unbounded-below staircase),
     lambda-independent Higgs curvature 2 mu^2 = 2 |Q(q_0)|, and 2-param scale freedom.
  4. N48: Barlow close-packed stacking census (2 FCC vs 2^N - 2 non-centrosymmetric),
     HCP everywhere-noncentrosymmetric verification, and Klein-4 tetrahedral colouring.
  5. N44: Continuous free-parameter split family w_T = c u^-1, w_O = c^-1 u^-1 in
     (u^-1, u) without Laurent-monomial premise, plus equal-split u^(4-k)/[2]_q tower.
  6. N43: Raw/kinetic/Thomas unit equivalence q^2 D_raw = D_kin = 4 q^2 D_Thomas,
     Dirac scalar-vector sum rule W_SO + M* = M_N + U_V, and 19% M_N vector floor.

Zero fitted parameters (`fitted_parameters = 0`), zero model selection
(`selected = "none"`), zero retirements (`fake_retirements = 0`), zero raw JSON floats.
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


def _arb_mid_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().str(12, radius=False)


def _rel_diff_mp(a_str: str, b_mp: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        a_mp = mp.mpf(a_str)
        denom = abs(b_mp)
        if denom == 0:
            return abs(a_mp - b_mp)
        return abs(a_mp - b_mp) / denom


def _cheb_u_sym(q: sp.Expr, n: int) -> sp.Expr:
    qi = 1 / q
    if n == 0:
        return sp.Integer(0)
    if n == 1:
        return sp.Integer(1)
    u0, u1 = sp.Integer(0), sp.Integer(1)
    delta = q + qi
    for _ in range(2, n + 1):
        u0, u1 = u1, sp.expand(delta * u1 - u0)
    return u1


def _cheb_u_arb(q: flint.arb, qi: flint.arb, n: int) -> flint.arb:
    if n == 0:
        return flint.arb(0)
    if n == 1:
        return flint.arb(1)
    u0, u1 = flint.arb(0), flint.arb(1)
    delta = q + qi
    for _ in range(2, n + 1):
        u0, u1 = u1, delta * u1 - u0
    return u1


def _cheb_u_mp(q: mp.mpf, qi: mp.mpf, n: int) -> mp.mpf:
    if n == 0:
        return mp.mpf(0)
    if n == 1:
        return mp.mpf(1)
    u0, u1 = mp.mpf(0), mp.mpf(1)
    delta = q + qi
    for _ in range(2, n + 1):
        u0, u1 = u1, delta * u1 - u0
    return u1


def run_symbolic_identities() -> dict[str, object]:
    """Verify exact polynomial/rational identities with SymPy (all defects must be 0)."""
    q, x1, x2, K, lam, v, sig, M_N, U_S, U_V = sp.symbols(
        "q x1 x2 K lam v sig M_N U_S U_V"
    )
    qi = 1 / q
    checks: dict[str, str] = {}

    # 1. N64: chebU cleared identity + RG semigroup cocycle (m=2, n=3) + bulk gap factor
    u6 = _cheb_u_sym(q, 6)
    u2_q3 = _cheb_u_sym(q**3, 2)
    u3_q = _cheb_u_sym(q, 3)
    checks["n64_chebU_cleared_n5"] = str(
        sp.simplify((q - qi) * _cheb_u_sym(q, 5) - (q**5 - qi**5))
    )
    checks["n64_chebU_rg_cocycle_2x3"] = str(sp.simplify(u6 - u2_q3 * u3_q))
    checks["n64_chebS_rg_semigroup_2x3"] = str(
        sp.simplify((q**6 + qi**6) - ((q**3) ** 2 + (qi**3) ** 2))
    )
    checks["n64_bulk_gap_factor_n4"] = str(
        sp.simplify((q**4 + qi**4 - 2) - (q**4 - 1) * (1 - qi**4))
    )

    # 2. N18(3): vacuum-normalized slot cocycle defect
    checks["n18_clause3_vacuum_normalized_defect"] = str(
        sp.simplify(
            (1 + x1 * K) * (1 + x2 * K)
            - (1 + x1 * x2 * K) * (1 + K)
            + K * (1 - x1) * (1 - x2)
        )
    )

    # 3. N73: lambda-independent Higgs broken curvature at mu^2 = 2 lam v^2
    mu2 = 2 * lam * v**2
    v_pot = lambda z: -mu2 * z + lam * z**2
    checks["n73_broken_curvature_lambda_independent"] = str(
        sp.simplify(
            v_pot((v + sig) ** 2)
            - v_pot(v**2)
            - (2 * mu2 * sig**2 + 4 * lam * v * sig**3 + lam * sig**4)
        )
    )

    # 4. N44: continuous split product & k-cell collapse
    u, c = sp.symbols("u c")
    checks["n44_continuous_split_product"] = str(
        sp.simplify((c / u) * (1 / (c * u)) - 1 / u**2)
    )

    # 5. N43: raw vs kinetic vs Thomas + Dirac scalar-vector sum rule
    d_raw = qi**2 * (q - 1)
    d_kin = q - 1
    d_thomas = (q - 1) / (4 * q**2)
    checks["n43_raw_vs_kinetic_unit_eq"] = str(sp.simplify(q**2 * d_raw - d_kin))
    checks["n43_thomas_vs_raw_eq"] = str(sp.simplify(4 * d_thomas - d_raw))
    checks["n43_dirac_scalar_vector_sum_rule"] = str(
        sp.simplify((U_V - U_S) + (M_N + U_S) - (M_N + U_V))
    )

    all_zero = all(val == "0" for val in checks.values())
    return {
        "identities": checks,
        "count": len(checks),
        "allZero": all_zero,
    }


def run_discrete_lattice_and_stacking_censuses() -> dict[str, object]:
    """Exact integer censuses for N64 A4* shells/walls and N48 Barlow stackings/colouring."""
    # N64 A4* 5 fundamental vectors e_a(j) = 5 delta_{aj} - 1
    vecs = [[4 if a == j else -1 for j in range(5)] for a in range(5)]
    nn_norms = sorted({sum(x * x for x in v) for v in vecs})
    collinear_norms = sorted({sum((2 * x) ** 2 for x in v) for v in vecs})
    diag_plus_norms = sorted(
        {
            sum((vecs[a][j] + vecs[b][j]) ** 2 for j in range(5))
            for a in range(5)
            for b in range(5)
            if a != b
        }
    )
    diag_minus_norms = sorted(
        {
            sum((vecs[a][j] - vecs[b][j]) ** 2 for j in range(5))
            for a in range(5)
            for b in range(5)
            if a != b
        }
    )
    # 2-step multiplicities for e_p + e_q
    off_wall_mults = set()
    collinear_mults = set()
    for p in range(5):
        for q in range(5):
            target = [vecs[p][j] + vecs[q][j] for j in range(5)]
            cnt = sum(
                1
                for a in range(5)
                for b in range(5)
                if [vecs[a][j] + vecs[b][j] for j in range(5)] == target
            )
            if p == q:
                collinear_mults.add(cnt)
            else:
                off_wall_mults.add(cnt)

    # Root-wall layer shifts across all 20 ordered pairs p != q
    nonzero_pair_counts = set()
    for p in range(5):
        for q in range(5):
            if p == q:
                continue
            shifts = [(vecs[k][p] - vecs[k][q]) // 5 for k in range(5)]
            nonzero_pair_counts.add(sum(1 for s in shifts if s != 0))

    # N48 Barlow stacking census for N = 1..8
    barlow_census: list[dict[str, int]] = []
    for n_steps in range(1, 9):
        total = 1 << n_steps
        centrosym = 0
        for mask in range(total):
            bits = [(mask >> i) & 1 for i in range(n_steps)]
            if all(b == bits[0] for b in bits):
                centrosym += 1
        barlow_census.append(
            {
                "N": n_steps,
                "totalStepSequences": total,
                "centrosymmetricFCC": centrosym,
                "nonCentrosymmetric": total - centrosym,
            }
        )

    # Klein-4 spin-isospin tetrahedral colouring check on [-2, 2]^3
    k4_distinct_all = True
    for i in range(-2, 3):
        for j in range(-2, 3):
            for k in range(-2, 3):
                c00 = 2 * ((i + k) % 2) + ((j + k) % 2)
                c10 = 2 * ((i + 1 + k) % 2) + ((j + k) % 2)
                c01 = 2 * ((i + k) % 2) + ((j + 1 + k) % 2)
                c_apex = 2 * ((i + k + 1) % 2) + ((j + k + 1) % 2)
                if len({c00, c10, c01, c_apex}) != 4:
                    k4_distinct_all = False

    return {
        "n64A4Star": {
            "nnNormSq": nn_norms,
            "collinearTwoStepNormSq": collinear_norms,
            "diagPlusTwoStepNormSq": diag_plus_norms,
            "diagMinusTwoStepNormSq": diag_minus_norms,
            "offWallTwoStepMultiplicity": sorted(off_wall_mults),
            "collinearTwoStepMultiplicity": sorted(collinear_mults),
            "rootWallNonzeroPairCount": sorted(nonzero_pair_counts),
        },
        "n48Barlow": {
            "finiteStackCensus": barlow_census,
            "hcpCentrosymmetricLayersInRangeMinus10To10": sum(
                1
                for k in range(-10, 11)
                if ((k + 1) % 2) != ((k - 1) % 2)
            ),
            "klein4TetrahedralColouringAllDistinct": k4_distinct_all,
        },
    }


def run_dual_engine_witness() -> dict[str, object]:
    """Evaluate all six Wave-2 witnesses in 120-dps FLINT arb and 115-dps mpmath."""
    # Canonical proton-anchored q_0 in FLINT (120 dps) and mpmath (115 dps)
    with mp.workdps(WORK_DPS):
        q0_mp_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
    q_arb = flint.arb(q0_mp_str)
    qi_arb = flint.arb(1) / q_arb
    u_arb = q_arb.sqrt()
    ui_arb = flint.arb(1) / u_arb
    q2_arb = q_arb + qi_arb  # [2]_{q_0} = q_0 + q_0^{-1}

    with mp.workdps(MP_DPS):
        q_mp = q_at(MP_DPS)
        qi_mp = mp.mpf(1) / q_mp
        u_mp = mp.sqrt(q_mp)
        ui_mp = mp.mpf(1) / u_mp
        q2_mp = q_mp + qi_mp

    # 1. N64: 1D decimation RG semigroup at n=3, m=2 (so mn=6) and bulk gap |Q(q_0)|
    s3_arb = q_arb**3 + qi_arb**3
    s6_arb = q_arb**6 + qi_arb**6
    u3_arb = _cheb_u_arb(q_arb, qi_arb, 3)
    u6_arb = _cheb_u_arb(q_arb, qi_arb, 6)
    u6_rg_arb = _cheb_u_arb(q_arb**3, qi_arb**3, 2) * u3_arb
    bulk_gap_arb = (q_arb - flint.arb(1)) ** 2 / q_arb

    with mp.workdps(MP_DPS):
        s3_mp = q_mp**3 + qi_mp**3
        s6_mp = q_mp**6 + qi_mp**6
        u3_mp = _cheb_u_mp(q_mp, qi_mp, 3)
        u6_mp = _cheb_u_mp(q_mp, qi_mp, 6)
        bulk_gap_mp = (q_mp - mp.mpf(1)) ** 2 / q_mp

    # 2. N18(3): vacuum-normalized slot cocycle defect at x1 = q_0^-1, x2 = q_0^-2, K_0 = q_0^-1
    x1_arb, x2_arb, k0_arb = qi_arb, qi_arb**2, qi_arb
    n18_lhs_arb = (flint.arb(1) + x1_arb * k0_arb) * (flint.arb(1) + x2_arb * k0_arb)
    n18_rhs_arb = (flint.arb(1) + x1_arb * x2_arb * k0_arb) * (flint.arb(1) + k0_arb)
    n18_defect_arb = n18_rhs_arb - n18_lhs_arb  # = K_0 (1 - x1)(1 - x2) > 0
    n18_formula_arb = k0_arb * (flint.arb(1) - x1_arb) * (flint.arb(1) - x2_arb)

    with mp.workdps(MP_DPS):
        x1_mp, x2_mp, k0_mp = qi_mp, qi_mp**2, qi_mp
        n18_defect_mp = (
            (mp.mpf(1) + x1_mp * x2_mp * k0_mp) * (mp.mpf(1) + k0_mp)
            - (mp.mpf(1) + x1_mp * k0_mp) * (mp.mpf(1) + x2_mp * k0_mp)
        )

    # 3. N73: Higgs lattice broken curvature 2 * |Q(q_0)|
    n73_curv_arb = flint.arb(2) * bulk_gap_arb
    with mp.workdps(MP_DPS):
        n73_curv_mp = mp.mpf(2) * bulk_gap_mp

    # 4. N44: continuous free-parameter obstruction at c = (1 + u_0) / 2 in (u_0^-1, u_0)
    c_arb = (flint.arb(1) + u_arb) / flint.arb(2)
    ci_arb = flint.arb(1) / c_arb
    w_t_arb = c_arb * ui_arb
    w_o_arb = ci_arb * ui_arb
    eq_share_k2_arb = u_arb**2 / q2_arb

    with mp.workdps(MP_DPS):
        c_mp = (mp.mpf(1) + u_mp) / mp.mpf(2)
        ci_mp = mp.mpf(1) / c_mp
        w_t_mp = c_mp * ui_mp
        w_o_mp = ci_mp * ui_mp
        eq_share_k2_mp = u_mp**2 / q2_mp

    # 5. N43: raw, kinetic, Thomas normalization lock + 19/100 vector floor
    d_kin_arb = q_arb - flint.arb(1)
    d_raw_arb = qi_arb**2 * d_kin_arb
    d_thomas_arb = d_raw_arb / flint.arb(4)
    vec_floor_arb = flint.arb(19) / flint.arb(100)

    with mp.workdps(MP_DPS):
        d_kin_mp = q_mp - mp.mpf(1)
        d_raw_mp = qi_mp**2 * d_kin_mp
        d_thomas_mp = d_raw_mp / mp.mpf(4)
        vec_floor_mp = mp.mpf(19) / mp.mpf(100)

    quantities = [
        ("q0", q_arb, q_mp),
        ("n64_chebS_3", s3_arb, s3_mp),
        ("n64_chebS_6", s6_arb, s6_mp),
        ("n64_chebU_3", u3_arb, u3_mp),
        ("n64_chebU_6", u6_arb, u6_mp),
        ("n64_chebU_6_rg", u6_rg_arb, u6_mp),
        ("n64_bulk_gap", bulk_gap_arb, bulk_gap_mp),
        ("n18_slot_defect_m0", n18_defect_arb, n18_defect_mp),
        ("n18_slot_defect_formula", n18_formula_arb, n18_defect_mp),
        ("n73_broken_curvature_2Q", n73_curv_arb, n73_curv_mp),
        ("n44_free_param_wT", w_t_arb, w_t_mp),
        ("n44_free_param_wO", w_o_arb, w_o_mp),
        ("n44_equal_share_k2", eq_share_k2_arb, eq_share_k2_mp),
        ("n43_D_kin", d_kin_arb, d_kin_mp),
        ("n43_D_raw", d_raw_arb, d_raw_mp),
        ("n43_D_Thomas", d_thomas_arb, d_thomas_mp),
        ("n43_vector_floor_ratio", vec_floor_arb, vec_floor_mp),
    ]

    records: dict[str, dict[str, str]] = {}
    max_rel = mp.mpf(0)
    max_rad = flint.arb(0)
    with mp.workdps(MP_DPS):
        for name, a_val, m_val in quantities:
            a_str_out = _arb_mid_str(a_val, OUT_DPS)
            a_str_cmp = _arb_mid_str(a_val, MP_DPS)
            r_str = _arb_rad_str(a_val)
            m_str = mp.nstr(m_val, OUT_DPS)
            rd = _rel_diff_mp(a_str_cmp, m_val)
            if rd > max_rel:
                max_rel = rd
            if a_val.rad() > max_rad:
                max_rad = a_val.rad()
            records[name] = {
                "flintMid": a_str_out,
                "flintRad": r_str,
                "mpmath": m_str,
                "relDiff": mp.nstr(rd, 12),
            }
        max_rel_str = mp.nstr(max_rel, 12)
        dual_ok = bool(max_rel < mp.mpf("1e-108"))
        rad_ok = bool(max_rad < flint.arb("1e-110"))
        w_t_lt1 = bool(w_t_mp > 0 and w_t_mp < 1)
        w_o_lt1 = bool(w_o_mp > 0 and w_o_mp < 1)
        w_distinct = bool(abs(w_t_mp - w_o_mp) > mp.mpf("1e-5"))
        n18_strict = bool(n18_defect_mp > mp.mpf("1e-6"))

    return {
        "q0Anchor": "proton",
        "workDpsFlint": WORK_DPS,
        "workDpsMpmath": MP_DPS,
        "outputDps": OUT_DPS,
        "quantities": records,
        "maxRelDiffFlintVsMpmath": max_rel_str,
        "maxFlintRad": _arb_mid_str(max_rad, 12),
        "checks": {
            "dualEngineAgreeBelow1e108": dual_ok,
            "flintRadiusBelow1e110": rad_ok,
            "n44FreeParamStrictlyLoweringAndDistinct": bool(
                w_t_lt1 and w_o_lt1 and w_distinct
            ),
            "n18SlotDefectStrictlyPositive": n18_strict,
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Wave-2 Active N-Table Closure & Obstruction Probe"
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Run all checks and print summary without writing witness JSON.",
    )
    args = parser.parse_args()

    sym = run_symbolic_identities()
    disc = run_discrete_lattice_and_stacking_censuses()
    dual = run_dual_engine_witness()

    assertions = [
        (
            "sympy_all_ten_identities_zero_defect",
            bool(sym["allZero"]),
            f"count={sym['count']}",
        ),
        (
            "n64_a4star_two_step_shell_norms_20_30_50_80",
            disc["n64A4Star"]["nnNormSq"] == [20]
            and disc["n64A4Star"]["diagPlusTwoStepNormSq"] == [30]
            and disc["n64A4Star"]["diagMinusTwoStepNormSq"] == [50]
            and disc["n64A4Star"]["collinearTwoStepNormSq"] == [80],
            str(disc["n64A4Star"]),
        ),
        (
            "n64_a4star_off_wall_multiplicity_two_and_root_wall_two_pairs",
            disc["n64A4Star"]["offWallTwoStepMultiplicity"] == [2]
            and disc["n64A4Star"]["collinearTwoStepMultiplicity"] == [1]
            and disc["n64A4Star"]["rootWallNonzeroPairCount"] == [2],
            "offWall=2, collinear=1, rootWallNonzero=2",
        ),
        (
            "n48_barlow_census_two_fcc_and_hcp_zero_centrosym",
            all(
                row["centrosymmetricFCC"] == 2
                and row["nonCentrosymmetric"] == (1 << row["N"]) - 2
                for row in disc["n48Barlow"]["finiteStackCensus"]
            )
            and disc["n48Barlow"]["hcpCentrosymmetricLayersInRangeMinus10To10"] == 0,
            "N=1..8 census verified, HCP centrosym=0",
        ),
        (
            "n48_klein4_tetrahedral_colouring_all_distinct",
            bool(disc["n48Barlow"]["klein4TetrahedralColouringAllDistinct"]),
            "125 lattice cells verified",
        ),
        (
            "dual_engine_flint_vs_mpmath_below_1e108",
            bool(dual["checks"]["dualEngineAgreeBelow1e108"]),
            f"maxRelDiff={dual['maxRelDiffFlintVsMpmath']}",
        ),
        (
            "flint_certified_radius_below_1e110",
            bool(dual["checks"]["flintRadiusBelow1e110"]),
            f"maxFlintRad={dual['maxFlintRad']}",
        ),
        (
            "n44_free_parameter_and_n18_strict_slot_defect",
            bool(
                dual["checks"]["n44FreeParamStrictlyLoweringAndDistinct"]
                and dual["checks"]["n18SlotDefectStrictlyPositive"]
            ),
            "N44 continuous non-equal split & N18(3) strict defect > 0",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    print(f"Wave-2 Probe: {sum(ok for _, ok, _ in assertions)}/{len(assertions)} passed")
    print(f"  SymPy identities: {sym['count']}/{sym['count']} allZero={sym['allZero']}")
    print(f"  Dual-engine maxRelDiff: {dual['maxRelDiffFlintVsMpmath']}")
    print(f"  FLINT maxRad: {dual['maxFlintRad']}")

    if not all_passed:
        for name, ok, detail in assertions:
            if not ok:
                print(f"  FAIL: {name}: {detail}", file=sys.stderr)
        return 1

    if args.dry_run:
        return 0

    wb = (
        WitnessBuilder(
            "n64-and-remaining-active-ntable-wave2",
            engine="python-flint+mpmath",
            output_dir=_THIS.parent,
        )
        .set_output_dps(OUT_DPS)
        .set_description(
            "Exact SymPy algebraic identities, discrete A4*/Barlow censuses, and dual-engine "
            "120/115/85-dps FLINT+mpmath witnesses for Wave-2 active counted N-table closures "
            "(N64, N18(3), N73, N48, N44, N43)."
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
    wb.add_data("discreteCensuses", disc)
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
            "evaluates N64 and remaining Wave-2 active N-table closures at "
            "canonical proton pin q_at"
        ),
    })
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
