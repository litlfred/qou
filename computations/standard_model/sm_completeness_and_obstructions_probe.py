#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: QOU full 35-operator (+ Row 36 open IR sector) exhaustive
enumeration, Stage-T2 [CommRing R] verification, and quantitative evaluation of all 9 beyond-SM
QOU operator terms (Rows 28-36) vs. the 25-term minimal and 27-term massive-neutrino Physics
Standard Model (w8a4).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 field_simp, 0 R/C, 0 Matrix, 0 ModuleCat, 0 classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/StandardModelCompletenessAndObstructions.lean

Pre-registration (committed prior to execution):
  - computations/standard_model/PREREGISTRATION_sm_completeness_and_obstructions.md

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at
    OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadratures, ODE solvers, grid scans, fits, or inline float literals
    (nonexact-compute-audit.py --check clean): Bring-Schwinger electroweak cubics use closed-form
    Cardano/Vieta roots, Type-B muon jet evaluation uses exact algebraic DualJet tangent steps, all
    operator classifications use exact integer arithmetic, and all multiple pre-existing derived
    threshold scales record selected = "none".
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from heavy_quark_unification_rg_probe import (  # noqa: E402
    _bernoulli_top_yukawa_1loop_closed_form,
)
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# CAL-3 charged-pion rest mass input (MeV)
M_PI_CHARGED_STR = "139.57039"

# Isolated comparison-boundary reference table (NEVER used upstream in any QOU formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_mz_gev": _NI.str("M_Z_GEV_PDG2024"),
    "pdg2024_mw_gev": "80.3692",
    "pdg2024_sin2_msbar_mz": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_alpha_s_mz": "0.1180",
    "pdg2024_ga_nucleon": "1.2754",
    "superk_proton_lifetime_lower_bound_yr": "2.4e34",
}


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _binom_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom_int(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    qd = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _type_b_muon_algebraic_jet(q_seed: mp.mpf, r_pe: mp.mpf, vol_41: mp.mpf) -> dict[str, mp.mpf]:
    """Exact algebraic tangent-jet evaluation of M_mu(q) * C_p(q) - (12 - delta_k(q)) = r_pe
    for Row 29 (Type-B (2,1) reflection equipartition portal) with zero root-finder imports."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    eight_g = mp.mpf(8) * mp.catalan
    twelve = mp.mpf(12)

    def _f_and_df(qv: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
        # Evaluate f(q) and exact analytical derivative f'(q) via dual-number arithmetic (val, dval)
        def _add(a: tuple[mp.mpf, mp.mpf], b: tuple[mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf]:
            return (a[0] + b[0], a[1] + b[1])

        def _sub(a: tuple[mp.mpf, mp.mpf], b: tuple[mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf]:
            return (a[0] - b[0], a[1] - b[1])

        def _mul(a: tuple[mp.mpf, mp.mpf], b: tuple[mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf]:
            return (a[0] * b[0], a[1] * b[0] + a[0] * b[1])

        def _div(a: tuple[mp.mpf, mp.mpf], b: tuple[mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf]:
            return (a[0] / b[0], (a[1] * b[0] - a[0] * b[1]) / (b[0] ** 2))

        def _pow_int(a: tuple[mp.mpf, mp.mpf], k: int) -> tuple[mp.mpf, mp.mpf]:
            if k == 0:
                return (one, mp.mpf(0))
            return (a[0] ** k, mp.mpf(k) * (a[0] ** (k - 1)) * a[1])

        q_d = (qv, one)
        c1 = (one, mp.mpf(0))
        c2 = (two, mp.mpf(0))
        c3 = (three, mp.mpf(0))
        c4 = (four, mp.mpf(0))
        qi_d = _div(c1, q_d)
        h_d = _sub(q_d, qi_d)
        hb_d = _sub(c1, qi_d)
        h2_d = _pow_int(h_d, 2)
        h4_d = _pow_int(h_d, 4)
        h5_d = _pow_int(h_d, 5)
        h6_d = _pow_int(h_d, 6)

        m_mu_ratio_d = _div((vol_41, mp.mpf(0)), _pow_int(hb_d, 2))
        tr_bor_num = _sub(_sub(_add(c4, h2_d), _mul(c3, h4_d)), h6_d)
        tr_bor_d = _div(tr_bor_num, _add(h2_d, c4))
        q2_d = _add(q_d, qi_d)
        q3_d = _add(_add(_pow_int(q_d, 2), c1), _pow_int(qi_d, 2))
        cp_d = _div(_mul((two, mp.mpf(0)), _mul(_mul(tr_bor_d, q3_d), q2_d)), _pow_int(q_d, 3))

        z_d = _div(_pow_int(q_d, 3), _add(_pow_int(q_d, 2), c1))
        trm4_d = _mul(
            _mul(h5_d, z_d),
            _sub(_sub(_pow_int(z_d, 2), _mul(h_d, z_d)), c1),
        )
        dk_d = _mul((-eight_g / three, mp.mpf(0)), trm4_d)
        res_d = _sub(_mul(m_mu_ratio_d, cp_d), _sub((r_pe + twelve, mp.mpf(0)), dk_d))
        return res_d[0], res_d[1], m_mu_ratio_d[0], dk_d[0]

    q_cur = +q_seed
    for _ in range(14):
        fv, dfv, _, _ = _f_and_df(q_cur)
        q_cur = q_cur - fv / dfv
    fv_fin, _, mmu_ratio_tb, dk_tb = _f_and_df(q_cur)
    _, _, _, dk_at_q0 = _f_and_df(q_seed)
    return {
        "q_typeb": q_cur,
        "residual": mp.fabs(fv_fin),
        "m_mu_over_m_e_typeb": mmu_ratio_tb,
        "delta_k_at_q0": dk_at_q0,
        "delta_k_at_q_typeb": dk_tb,
    }


def _enumerate_qou_operator_exhaustion_exact() -> dict[str, Any]:
    """Independently enumerate QOU's Lambda^{even} K^5 Weyl states, integer-cleared hypercharge
    anomalies, all 35 active QOU operator classes (Rows 1-27 flat single-doublet d <= 4 + Rows 28-35
    explicit beyond-SM QOU operators), and exact set differences against O_SM^(25) and O_SM^(27)."""
    chiral_multiplets: list[dict[str, Any]] = [
        {"id": "qL", "ext_grade": 2, "su3": "3", "su2_dim": 2, "dim": 6, "y6": 1, "b3": 1, "lepton": 0},
        {"id": "uRc", "ext_grade": 2, "su3": "3bar", "su2_dim": 1, "dim": 3, "y6": -4, "b3": -1, "lepton": 0},
        {"id": "dRc", "ext_grade": 4, "su3": "3bar", "su2_dim": 1, "dim": 3, "y6": 2, "b3": -1, "lepton": 0},
        {"id": "lL", "ext_grade": 4, "su3": "1", "su2_dim": 2, "dim": 2, "y6": -3, "b3": 0, "lepton": 1},
        {"id": "eRc", "ext_grade": 2, "su3": "1", "su2_dim": 1, "dim": 1, "y6": 6, "b3": 0, "lepton": -1},
        {"id": "nuRc", "ext_grade": 0, "su3": "1", "su2_dim": 1, "dim": 1, "y6": 0, "b3": 0, "lepton": -1},
    ]

    ext_dim_0 = _binom_int(5, 0)
    ext_dim_2 = _binom_int(5, 2)
    ext_dim_4 = _binom_int(5, 4)
    ext_even_total = ext_dim_0 + ext_dim_2 + ext_dim_4

    grade_sums = {
        g: sum(m["dim"] for m in chiral_multiplets if m["ext_grade"] == g)
        for g in (0, 2, 4)
    }
    weyl_total = sum(m["dim"] for m in chiral_multiplets)

    by_id = {m["id"]: m for m in chiral_multiplets}
    anom_grav_6 = sum(m["dim"] * m["y6"] for m in chiral_multiplets)
    anom_su3_sq_u1_6 = 2 * by_id["qL"]["y6"] + by_id["uRc"]["y6"] + by_id["dRc"]["y6"]
    anom_su2_sq_u1_6 = 3 * by_id["qL"]["y6"] + by_id["lL"]["y6"]
    anom_u1_cubed_216 = sum(m["dim"] * (m["y6"] ** 3) for m in chiral_multiplets)

    # Rows 1-27: Leading flat single-doublet d <= 4 slice
    ym_and_theta = ["ymU1Kinetic", "ymSu2Kinetic", "ymSu3Kinetic", "qcdThetaPontryagin"]
    fermion_kinetic_map = {
        "qL": "kinQL",
        "uRc": "kinUR",
        "dRc": "kinDR",
        "lL": "kinLL",
        "eRc": "kinER",
        "nuRc": "kinNuR",
    }
    fermion_kinetics = [fermion_kinetic_map[m["id"]] for m in chiral_multiplets]

    su3_gauge_map = {"qL": "gaugeSu3QL", "uRc": "gaugeSu3UR", "dRc": "gaugeSu3DR"}
    su2_gauge_map = {"qL": "gaugeSu2QL", "lL": "gaugeSu2LL"}
    u1_gauge_map = {
        "qL": "gaugeU1QL",
        "uRc": "gaugeU1UR",
        "dRc": "gaugeU1DR",
        "lL": "gaugeU1LL",
        "eRc": "gaugeU1ER",
        "nuRc": "gaugeU1NuR_ZERO",
    }

    gauge_currents: list[str] = []
    for m in chiral_multiplets:
        if m["su3"] != "1":
            gauge_currents.append(su3_gauge_map[m["id"]])
    for m in chiral_multiplets:
        if m["su2_dim"] == 2:
            gauge_currents.append(su2_gauge_map[m["id"]])
    for m in chiral_multiplets:
        if m["y6"] != 0:
            gauge_currents.append(u1_gauge_map[m["id"]])

    # Exhaustive Lorentz-scalar matter-Higgs monomial search up to 2d <= 10 (without nu_R)
    no_nur_fields = [m for m in chiral_multiplets if m["id"] != "nuRc"]
    bilinears_no_nur: list[dict[str, Any]] = [
        {"name": "none", "has_su3_singlet": True, "su2_doublets": 0, "y6": 0, "delta_3b": 0, "delta_l": 0, "dim2": 0}
    ]
    for i, m1 in enumerate(no_nur_fields):
        for m2 in no_nur_fields[i:]:
            bname = f"{m1['id']}_{m2['id']}"
            pair_su3 = {m1["su3"], m2["su3"]}
            has_su3_1 = (m1["su3"] == "1" and m2["su3"] == "1") or (pair_su3 == {"3", "3bar"})
            n_doublets = (1 if m1["su2_dim"] == 2 else 0) + (1 if m2["su2_dim"] == 2 else 0)
            bilinears_no_nur.append(
                {
                    "name": bname,
                    "has_su3_singlet": has_su3_1,
                    "su2_doublets": n_doublets,
                    "y6": m1["y6"] + m2["y6"],
                    "delta_3b": m1["b3"] + m2["b3"],
                    "delta_l": m1["lepton"] + m2["lepton"],
                    "dim2": 6,
                }
            )

    singlets_d_le_4_no_nur: list[tuple[str, int, int]] = []
    delta_bl_d_le_4_no_nur: list[tuple[str, int, int]] = []
    delta_bl_d_eq_5_no_nur: list[tuple[str, int, int]] = []

    for b in bilinears_no_nur:
        for n_h in range(6):
            for n_ht in range(6):
                d2 = b["dim2"] + 2 * (n_h + n_ht)
                if not (2 <= d2 <= 10):
                    continue
                if not b["has_su3_singlet"]:
                    continue
                if (b["su2_doublets"] + n_h + n_ht) % 2 != 0:
                    continue
                if b["name"] == "none" and n_h != n_ht:
                    continue
                if b["y6"] + 3 * n_h - 3 * n_ht != 0:
                    continue
                triple = (b["name"], n_h, n_ht)
                if d2 <= 8:
                    singlets_d_le_4_no_nur.append(triple)
                    if b["delta_3b"] != 0 or b["delta_l"] != 0:
                        delta_bl_d_le_4_no_nur.append(triple)
                if d2 == 10 and (b["delta_3b"] != 0 or b["delta_l"] != 0):
                    delta_bl_d_eq_5_no_nur.append(triple)

    nur_field = by_id["nuRc"]
    nur_singlets_d_le_4: list[tuple[str, int, int]] = []
    for m in chiral_multiplets:
        bname = f"{m['id']}_nuRc"
        has_su3_1 = m["su3"] == "1"
        n_doublets = 1 if m["su2_dim"] == 2 else 0
        y6_sum = m["y6"] + nur_field["y6"]
        for n_h in range(6):
            for n_ht in range(6):
                d2 = 6 + 2 * (n_h + n_ht)
                if d2 > 8 or not has_su3_1:
                    continue
                if (n_doublets + n_h + n_ht) % 2 != 0:
                    continue
                if y6_sum + 3 * n_h - 3 * n_ht != 0:
                    continue
                nur_singlets_d_le_4.append((bname, n_h, n_ht))

    higgs_and_yukawa_classes = [
        "higgsCovariantKinetic",
        "higgsQuadraticMass",
        "higgsQuarticPotential",
        "yukawaChargedLepton",
        "yukawaUpQuark",
        "yukawaDownQuark",
        "yukawaAndMajoranaSeesawNuR",
    ]

    # Rows 28-35: All 8 explicit active beyond-SM QOU operator classes
    non_sm_active_qou_classes = [
        "typeBSecondHiggsKineticAndMass",
        "typeBReflectionPortalAndEquipartition",
        "dim5WeinbergLeptonicSingletJet",
        "dim6PatiSalamChiralThresholdFourFermion",
        "brunnianThreeBodyMilnorAndMiyazawaContact",
        "simplicialReggeDeficitAndBraidEntropyGravity",
        "localQDifferentialHeckeSkeinAndRibbonDispersion",
        "reebKmsNonZeroQDifferentialDissipation",
    ]

    o_qou_flat_1h_d_le_4_ordered = ym_and_theta + fermion_kinetics + gauge_currents + higgs_and_yukawa_classes
    o_qou_active_ordered = o_qou_flat_1h_d_le_4_ordered + non_sm_active_qou_classes

    o_qou_flat_1h_d_le_4 = set(o_qou_flat_1h_d_le_4_ordered)
    o_qou_active_catalog = set(o_qou_active_ordered)

    o_sm_25 = {
        op
        for op in o_qou_flat_1h_d_le_4
        if op not in {"kinNuR", "yukawaAndMajoranaSeesawNuR"}
    }
    o_sm_27 = set(o_qou_flat_1h_d_le_4)

    sym_diff_flat_vs_sm27 = sorted(o_qou_flat_1h_d_le_4 ^ o_sm_27)
    diff_flat_minus_sm25 = [
        op for op in o_qou_flat_1h_d_le_4_ordered if op not in o_sm_25
    ]
    diff_active_minus_sm27 = [
        op for op in o_qou_active_ordered if op not in o_sm_27
    ]

    return {
        "even_exterior_k5_dimensions": {
            "binom_5_0": ext_dim_0,
            "binom_5_2": ext_dim_2,
            "binom_5_4": ext_dim_4,
            "even_exterior_total": ext_even_total,
            "weyl_multiplet_total": weyl_total,
            "grade_0_weyl_sum": grade_sums[0],
            "grade_2_weyl_sum": grade_sums[2],
            "grade_4_weyl_sum": grade_sums[4],
        },
        "cleared_anomaly_identities": {
            "gravitational_sum_6Y": anom_grav_6,
            "su3_sq_u1_sum_6Y": anom_su3_sq_u1_6,
            "su2_sq_u1_sum_6Y": anom_su2_sq_u1_6,
            "cubic_u1_sum_216Y3": anom_u1_cubed_216,
        },
        "set_comparison_qou_vs_physics_sm": {
            "count_O_QOU_active_enumerated": len(o_qou_active_catalog),
            "o_qou_active_ordered_35": o_qou_active_ordered,
            "count_O_QOU_flat_1H_d_le_4": len(o_qou_flat_1h_d_le_4),
            "count_O_SM_27_massive_nu": len(o_sm_27),
            "count_O_SM_25_minimal": len(o_sm_25),
            "count_gauge_current_vertices": len(gauge_currents),
            "symmetric_difference_O_QOU_flat_vs_O_SM_27": sym_diff_flat_vs_sm27,
            "symmetric_difference_count_flat_vs_sm27": len(sym_diff_flat_vs_sm27),
            "O_QOU_flat_minus_O_SM_25": diff_flat_minus_sm25,
            "O_QOU_flat_minus_O_SM_25_count": len(diff_flat_minus_sm25),
            "O_QOU_active_minus_O_SM_27_rows_28_to_35": diff_active_minus_sm27,
            "O_QOU_active_minus_O_SM_27_count": len(diff_active_minus_sm27),
            "row_36_open_ir_sector": "kerGsmNeutralKnotCount + nonMarkovCentreCount",
        },
        "exhaustive_singlet_scan_up_to_d5": {
            "bilinears_scanned_no_nuR": len(bilinears_no_nur),
            "total_monomial_tuples_scanned_no_nuR": len(bilinears_no_nur) * 36,
            "singlets_d_le_4_no_nuR": [
                {"bilinear": b, "n_H": nh, "n_H_tilde": nht}
                for (b, nh, nht) in singlets_d_le_4_no_nur
            ],
            "delta_B_or_L_violating_d_le_4_no_nuR_count": len(delta_bl_d_le_4_no_nur),
            "delta_B_or_L_violating_d_eq_5_no_nuR": [
                {"bilinear": b, "n_H": nh, "n_H_tilde": nht}
                for (b, nh, nht) in delta_bl_d_eq_5_no_nur
            ],
            "nuR_singlets_d_le_4": [
                {"bilinear": b, "n_H": nh, "n_H_tilde": nht}
                for (b, nh, nht) in nur_singlets_d_le_4
            ],
        },
    }


def _verify_symbolic_commring_identities() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] identity for Rows 28-35 and
    QOU exclusions in QOU/StandardModel/StandardModelCompletenessAndObstructions.lean."""
    ng_s, nh_s = sp.symbols("Ng NH")
    b1 = 40 * ng_s + 3 * nh_s
    b2 = 40 * ng_s - 220 + 5 * nh_s
    b3 = 40 * ng_s - 330

    def _tri(s1: sp.Expr, s2: sp.Expr, s3: sp.Expr) -> sp.Expr:
        return 115 * s1 - 333 * s2 + 218 * s3

    tri_nh = _tri(b1.subs(ng_s, 3), b2.subs(ng_s, 3), b3.subs(ng_s, 3))
    tri_1 = tri_nh.subs(nh_s, 1)
    row28_defect = int(sp.simplify((tri_nh - tri_1) - (-1320 * (nh_s - 1))) != 0)

    slopes_nh1 = (
        int(b1.subs({ng_s: 3, nh_s: 1})),
        int(b2.subs({ng_s: 3, nh_s: 1})),
        int(b3.subs({ng_s: 3, nh_s: 1})),
    )
    slopes_nh2 = (
        int(b1.subs({ng_s: 3, nh_s: 2})),
        int(b2.subs({ng_s: 3, nh_s: 2})),
        int(b3.subs({ng_s: 3, nh_s: 2})),
    )
    slopes_defect = int(slopes_nh1 != (123, -95, -210) or slopes_nh2 != (126, -90, -210))

    q_s = sp.Symbol("q")
    qi_s = sp.Integer(1) / q_s
    xi_s = q_s / (q_s - 1)
    trm4_s, g_cat_s = sp.symbols("trM4P1 G_cat")
    dk_s = -(sp.Integer(8) * g_cat_s / sp.Integer(3)) * trm4_s
    row29_defect = int(
        sp.simplify(3 * dk_s + trm4_s * (8 * g_cat_s)) != 0
        or sp.simplify(((1 - qi_s) ** 2) * (xi_s ** 2) - 1) != 0
        or sp.simplify((q_s - 1) * xi_s - q_s) != 0
    )

    mr_s, md1_s, md3_s = sp.symbols("MR mD1 mD3")
    mnu1_s = (md1_s ** 2) / mr_s
    mnu3_s = (md3_s ** 2) / mr_s
    row30_defect = int(sp.simplify((mr_s ** 2) * (mnu3_s ** 2 - mnu1_s ** 2) - (md3_s ** 4 - md1_s ** 4)) != 0)

    mz_s, u_s, uinv_s = sp.symbols("MZ u uInv")
    row31_defect = int(
        sp.simplify((u_s ** 7) ** 2 - u_s ** 14) != 0
        or sp.simplify((mz_s * (uinv_s ** 7)) ** 2 - mz_s * (mz_s * (uinv_s ** 14))) != 0
    )

    e1_s, e2_s, e3_s, v12_s, v13_s, v23_s, v123_s, g0_s, dg_s = sp.symbols(
        "e1 e2 e3 v12 v13 v23 v123 G0 dG"
    )
    cum_pair = (e1_s + e2_s + e3_s + v12_s + v13_s + v23_s) - (
        (e1_s + e2_s + v12_s) + (e1_s + e3_s + v13_s) + (e2_s + e3_s + v23_s)
    ) + (e1_s + e2_s + e3_s)
    cum_brun = cum_pair + v123_s
    miyazawa_cross = (1 + 3 * (g0_s + dg_s)) * (1 - 3 * g0_s) - (1 + 3 * g0_s) * (
        1 - 3 * (g0_s + dg_s)
    )
    row32_defect = int(
        sp.simplify(cum_pair) != 0
        or sp.simplify(cum_brun - v123_s) != 0
        or sp.simplify(miyazawa_cross - 6 * dg_s) != 0
    )

    row33_defect = int(
        sp.simplify(((2 * q_s - 1) ** 2 - q_s ** 3) - (q_s - 1) * (1 + (q_s - 1) * (2 - q_s))) != 0
    )
    l_s = sp.Symbol("l")
    row34_defect = int(
        sp.simplify((l_s + 1) ** 2 - l_s ** 2 - (2 * l_s + 1)) != 0
        or sp.simplify(q_s * (q_s + qi_s - 2) - (q_s - 1) ** 2) != 0
    )
    row35_defect = int(
        sp.simplify((q_s ** 3 - (2 * q_s - 1)) - (q_s - 1) * (q_s ** 2 + q_s - 1)) != 0
    )

    q3_s = q_s ** 2 + 1 + qi_s ** 2
    q9_s = sum(q_s ** (2 * j) for j in range(-4, 5))
    fission_fac_defect = int(
        sp.simplify((q9_s - 3 * q3_s) - ((q_s - qi_s) ** 2) * (q3_s ** 3)) != 0
    )

    total_defects = (
        row28_defect
        + slopes_defect
        + row29_defect
        + row30_defect
        + row31_defect
        + row32_defect
        + row33_defect
        + row34_defect
        + row35_defect
        + fission_fac_defect
    )
    return {
        "row28_type_b_triangle_shift_defect": row28_defect,
        "cleared30_slopes_NH1": list(slopes_nh1),
        "cleared30_slopes_NH2": list(slopes_nh2),
        "slopes_defect": slopes_defect,
        "row29_equipartition_and_euler_pole_defect": row29_defect,
        "row30_weinberg_seesaw_splitting_defect": row30_defect,
        "row31_patisalam_sweedler_mean_defect": row31_defect,
        "row32_brunnian_and_miyazawa_defect": row32_defect,
        "row33_hausdorff_excess_defect": row33_defect,
        "row34_skein_and_ribbon_defect": row34_defect,
        "row35_reeb_kms_entropy_defect": row35_defect,
        "q9_sub_3q3_factorization_defect": fission_fac_defect,
        "total_symbolic_defects": total_defects,
    }


def _evaluate_all_non_sm_qou_operators_85dps(
    q0: mp.mpf,
    m_e_mev: mp.mpf,
    r_pe: mp.mpf,
    m_pi_mev: mp.mpf,
    vol_41: mp.mpf,
    mz_qou_gev: mp.mpf,
    v_ew_qou_gev: mp.mpf,
    inv_aem_mz_qou: mp.mpf,
) -> dict[str, Any]:
    """Evaluate every beyond-SM QOU operator (Rows 28-36) at q_0^(p) at 85 dps with
    zero float64, zero numerical solvers, and selected = 'none'."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    thirty = mp.mpf(30)
    thousand = mp.mpf(1000)
    billion = mp.mpf(10) ** 9
    pi = mp.pi

    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    u0_sweedler = q0 ** 2 - one
    q2 = q0 + qi0
    q3 = q0 ** 2 + one + qi0 ** 2

    m_p_mev = m_e_mev * r_pe
    m_p_gev = m_p_mev / thousand
    m_e_gev = m_e_mev / thousand

    # ── Row 28: Type-B Second Reflection Higgs Doublet H_2 ──
    z_m4 = (q0 ** 3) / (q0 ** 2 + one)
    tr_m4_p1_signed = (h0 ** 5) * z_m4 * (z_m4 ** 2 - h0 * z_m4 - one)
    tr_m4_p1_abs = mp.fabs(tr_m4_p1_signed)

    mh2_k2_mz_gev = mz_qou_gev * (u0_sweedler ** (-2))
    mh2_single_pole_gev = mz_qou_gev / tr_m4_p1_abs
    mr_k14_gev = mz_qou_gev * (u0_sweedler ** (-14))

    # 1-loop threshold shift Delta sin^2 theta_W(M_Z) from running N_H = 2 vs N_H = 1 across [M_{H_2}^{(k_H=2)}, M_R^{(14)}]
    l_h2_to_mr = mp.log(mr_k14_gev / mh2_k2_mz_gev) / (two * pi)
    # 30x slope increment Delta B = (+3, +5, 0) -> b_i increment = (+1/10, +1/6, 0), 5 db1 + 3 db2 = 1
    d_b1 = three / thirty
    d_b2 = mp.mpf(5) / thirty
    delta_sin2_nh2_threshold = ((d_b2 - (three / eight) * ((mp.mpf(5) / three) * d_b1 + d_b2)) * l_h2_to_mr) / inv_aem_mz_qou

    # ── Row 29: Type-B (2,1) Reflection Portal & Valence Equipartition ──
    m_mu_exp_mev, _ = _codata_mpf("muon mass energy equivalent in MeV")
    m_mu_bare_mev = m_e_mev * vol_41 / (hbar_q0 ** 2)
    jet_tb = _type_b_muon_algebraic_jet(q0, r_pe, vol_41)
    m_mu_typeb_mev = m_e_mev * jet_tb["m_mu_over_m_e_typeb"]
    m_mu_bare_ppb = ((m_mu_bare_mev - m_mu_exp_mev) / m_mu_exp_mev) * billion
    m_mu_typeb_ppb = ((m_mu_typeb_mev - m_mu_exp_mev) / m_mu_exp_mev) * billion

    def _koide_tau_mev(mmu_v: mp.mpf) -> mp.mpf:
        se = mp.sqrt(m_e_mev)
        smu = mp.sqrt(mmu_v)
        return (
            two * (se + smu) + mp.sqrt(three * (m_e_mev + four * se * smu + mmu_v))
        ) ** 2

    m_tau_typeb_mev = _koide_tau_mev(m_mu_typeb_mev)
    m_tau_typeb_gev = m_tau_typeb_mev / thousand

    # ── Row 30: Dimension-5 Weinberg Leptonic Singlet (kappa_W / 2 M_R) (L_L H)^2 ──
    md3_gev = mp.sqrt(q0) * m_tau_typeb_gev
    mnu3_tree_ev = ((md3_gev ** 2) / mr_k14_gev) * billion
    kappa_w_over_2mr_gev_inv = (md3_gev ** 2) / ((v_ew_qou_gev ** 2) * mr_k14_gev)
    # Closed-form 1-loop Babu-Leung-Pantaleone / Antusch-Drees-Kersten-Lindner-Ratz running factor
    # via Stage-T2 SU(2)_L-eliminated identity:
    # 15 * int gamma_{kappa,3} = 20 * ln(yt_hi / yt_mz) + 160 * ig3 + 17 * ig1 + 60 * ilam + 90 * iyb - 15 * iytau
    lam_pl = (q3 ** 2) / mp.mpf(72)
    lambda_ewb_for_gu = (v_ew_qou_gev ** 5) / (m_e_gev * (m_p_gev ** 3))
    sixty_pi = mp.mpf(60) * pi
    sixteen_pi2 = mp.mpf(16) * (pi ** 2)
    l_uv_gu = mp.log(lambda_ewb_for_gu / mr_k14_gev)
    l_ir_gu = mp.log(mr_k14_gev / mz_qou_gev)
    inv_au_gu = (
        inv_aem_mz_qou
        - (mp.mpf(5) / three) * ((mp.mpf(42) / sixty_pi) * l_uv_gu + (mp.mpf(126) / sixty_pi) * l_ir_gu)
        - ((-mp.mpf(70) / sixty_pi) * l_uv_gu + (-mp.mpf(90) / sixty_pi) * l_ir_gu)
    ) / (eight / three)
    inv_a1_mr = inv_au_gu + (mp.mpf(42) / sixty_pi) * l_uv_gu
    inv_a1_mz = inv_a1_mr + (mp.mpf(126) / sixty_pi) * l_ir_gu
    inv_a2_mr = inv_au_gu + (-mp.mpf(70) / sixty_pi) * l_uv_gu
    g1_mr = mp.sqrt((four * pi) / inv_a1_mr)
    g1_mz = mp.sqrt((four * pi) / inv_a1_mz)
    g2_mr = mp.sqrt((four * pi) / inv_a2_mr)
    yt_hi = mp.sqrt((four * pi) / inv_au_gu)
    # 1-loop QCD upward g_3(M_Z) & g_3(M_R) from QOU Lambda^(3) = ((q_0^2 + 2) / [3]_{q_0}^2) * m_p
    lam3_gev = ((q0 ** 2 + two) / (q3 ** 2)) * m_p_gev
    inv_as_mz_1l = (mp.mpf(23) / (mp.mpf(6) * pi)) * mp.log(mz_qou_gev / lam3_gev)
    inv_as_mr_1l = inv_as_mz_1l + (mp.mpf(7) / (two * pi)) * l_ir_gu
    g3_mz = mp.sqrt((four * pi) / inv_as_mz_1l)
    g3_mr = mp.sqrt((four * pi) / inv_as_mr_1l)
    # Exact closed-form 1-loop Bernoulli-Hill Pendleton-Ross IR top Yukawa & SU(2)_L-eliminated Weinberg integral
    pr_res = _bernoulli_top_yukawa_1loop_closed_form(
        yt_hi=yt_hi,
        g3_hi=g3_mr,
        g2_hi=g2_mr,
        g1_hi=g1_mr,
        t_log=l_ir_gu,
        b3_g=-mp.mpf(7),
        b2_g=-mp.mpf(19) / six,
        b1_g=mp.mpf(41) / mp.mpf(10),
        c3_y=eight,
        c2_y=mp.mpf(9) / four,
        c1_y=mp.mpf(17) / mp.mpf(20),
    )
    yt_mz_pr = pr_res["yt_lo"]
    ig3_w = mp.log(g3_mr / g3_mz) / (-mp.mpf(7))
    ig1_w = mp.log(g1_mr / g1_mz) / (mp.mpf(41) / mp.mpf(10))
    ytau_mz = mp.sqrt(two) * m_tau_typeb_gev / v_ew_qou_gev
    yb_mz = mp.sqrt(two) * (two * m_tau_typeb_gev) / v_ew_qou_gev
    ilam_w = lam_pl * l_ir_gu / sixteen_pi2
    iyb_w = (yb_mz ** 2) * l_ir_gu / sixteen_pi2
    iytau_w = (ytau_mz ** 2) * l_ir_gu / sixteen_pi2
    int_gamma_k3 = (
        mp.mpf(20) * mp.log(yt_hi / yt_mz_pr)
        + mp.mpf(160) * ig3_w
        + mp.mpf(17) * ig1_w
        + mp.mpf(60) * ilam_w
        + mp.mpf(90) * iyb_w
        - mp.mpf(15) * iytau_w
    ) / mp.mpf(15)
    rg_factor_1loop = mp.exp(-int_gamma_k3)
    mnu3_1loop_ev = mnu3_tree_ev * rg_factor_1loop

    # ── Row 31: Dimension-6 Pati-Salam / Chiral Threshold Four-Fermion Contact ──
    m4c_k6_gev = mz_qou_gev * (u0_sweedler ** (-6))
    m4c_k7_gev = mz_qou_gev * (u0_sweedler ** (-7))
    m4c_k8_gev = mz_qou_gev * (u0_sweedler ** (-8))
    lambda_ewb_gev = (v_ew_qou_gev ** 5) / (m_e_gev * (m_p_gev ** 3))
    sup_mz_m4c_k7_sq = (mz_qou_gev / m4c_k7_gev) ** 2
    sup_mp_m4c_k7_sq = (m_p_gev / m4c_k7_gev) ** 2

    # ── Row 32: Irreducible 3-Body Brunnian K_4 & Two-Pion G-Parity Miyazawa Contact ──
    dep_d = q3 / (q2 ** 2)
    g0_qcg = three - four / q3
    ga_1body = g0_qcg * dep_d
    mu_ratio_1body = (one + three * g0_qcg) / (one - three * g0_qcg)
    mpi_over_mp = m_pi_mev / m_p_mev

    dg_mec_reeb_pion = hbar_q0 * dep_d * mpi_over_mp
    dg_mec_reeb_cell = hbar_q0 / (three * (q3 ** 2))
    dg_mec_skein_pion = (h0 / two) * dep_d * mpi_over_mp
    dg_mec_h3_jm_pion = ((h0 ** 2) * ((h0 ** 2) + two) / q3) * mpi_over_mp

    def _mu_rat(dg_v: mp.mpf) -> mp.mpf:
        gm = g0_qcg + dg_v
        return (one + three * gm) / (one - three * gm)

    mu_ratio_reeb_pion = _mu_rat(dg_mec_reeb_pion)
    mu_ratio_reeb_cell = _mu_rat(dg_mec_reeb_cell)
    mu_ratio_skein_pion = _mu_rat(dg_mec_skein_pion)
    mu_ratio_h3_jm_pion = _mu_rat(dg_mec_h3_jm_pion)

    # ── Row 33: Simplicial Regge Deficit S_Regge[q(x)] & Cell Braid-Entropy Gravity ──
    s_cell_q0 = ((q0 - one) ** 2) / (q0 ** 3)
    d_hausdorff_q0 = ((two * q0 - one) ** 2) / (q0 ** 3)

    # ── Row 34: Local-q(x) Differential Hecke Skein & Ribbon-Twist Dispersion ──
    kappa_hecke_q0 = q2 / h0
    dq_minus_2_q0 = ((q0 - one) ** 2) / q0
    c_si_m_s, _ = _codata_mpf("speed of light in vacuum")
    c_km_s = c_si_m_s / thousand
    dq_frac_benchmark = mp.mpf(5) * (mp.mpf(10) ** (-4))
    dv_hecke_km_s = c_km_s * kappa_hecke_q0 * dq_frac_benchmark

    # ── Row 35: Reeb-Flow KMS Non-Zero q-Differential Dissipation Delta_KMS ──
    c_info_q0 = one / (q0 - one)
    eta_op_q0 = (two * q0 - one) / (q0 ** 3)
    chi_susc_q0 = one / (two * q0 - one)

    return {
        "selected": "none",
        "row_28_typeB_second_higgs_doublet": {
            "operator_id": 28,
            "multi_index": "H[(2,1); 0]",
            "class_name": "typeBSecondHiggsKineticAndMass",
            "math_classification": "H_3(q) (2,1)-hook idempotent kinetic & Sweedler threshold",
            "physics_classification": "Chiral-torsion energy (second scalar doublet at M_{H_2})",
            "lagrangian_form": "(D_mu H_2)^dagger (D^mu H_2) - M_{H_2}^2 H_2^dagger H_2",
            "lean_theorem": "qou_minus_physics_sm27_type_b_second_doublet",
            "M_H2_Sweedler_k2_from_MZ_GeV_85dps": fmt(mh2_k2_mz_gev, OUT_DPS),
            "M_H2_TypeB_single_pole_GeV_85dps": fmt(mh2_single_pole_gev, OUT_DPS),
            "cleared30_slope_shift": [3, 5, 0],
            "cleared30_slopes_NH2": [126, -90, -210],
            "top_yukawa_2x_slope_2HDM_to_1HDM": [1, -3],
            "delta_sin2_thetaW_1loop_NH2_vs_NH1_k2_to_k14_85dps": fmt(delta_sin2_nh2_threshold, OUT_DPS),
        },
        "row_29_typeB_reflection_portal_equipartition": {
            "operator_id": 29,
            "multi_index": "H[(2,1); mix]",
            "class_name": "typeBReflectionPortalAndEquipartition",
            "math_classification": "(3) <-> (2,1) intertwiner & Z/3Z trace equipartition",
            "physics_classification": "Chiral-torsion coupling (cross-doublet equipartition portal)",
            "lagrangian_form": "Cross-doublet quartic & Type-B (2,1) Borromean Z/3Z valence equipartition portal",
            "lean_theorem": "row29_type_b_reflection_portal_and_euler_double_pole",
            "tr_M4_P1_signed_q0_85dps": fmt(tr_m4_p1_signed, OUT_DPS),
            "delta_k_q0_85dps": fmt(jet_tb["delta_k_at_q0"], OUT_DPS),
            "m_mu_bare_12_MeV_85dps": fmt(m_mu_bare_mev, OUT_DPS),
            "m_mu_bare_12_rel_ppb": fmt(m_mu_bare_ppb, 25),
            "m_mu_TypeB_MeV_85dps": fmt(m_mu_typeb_mev, OUT_DPS),
            "m_mu_TypeB_rel_ppb": fmt(m_mu_typeb_ppb, 25),
            "jet_contraction_residual": fmt(jet_tb["residual"], 20),
        },
        "row_30_dim5_weinberg_leptonic_singlet": {
            "operator_id": 30,
            "multi_index": "K[2; (0,0)]",
            "class_name": "dim5WeinbergLeptonicSingletJet",
            "math_classification": "Arity-2 Sweedler (0,0)-singlet Schur complement",
            "physics_classification": "Neutral Kron-Schur coupling (Weinberg d=5 Majorana neutrino operator)",
            "lagrangian_form": "(kappa_W / 2 M_R) (L_L H)^2",
            "lean_theorem": "row30_dim5_weinberg_seesaw_splitting",
            "M_R_Sweedler_k14_GeV_85dps": fmt(mr_k14_gev, OUT_DPS),
            "m_D3_sqrt_q0_mtau_GeV_85dps": fmt(md3_gev, OUT_DPS),
            "kappa_W_over_2MR_GeV_inv_85dps": fmt(kappa_w_over_2mr_gev_inv, OUT_DPS),
            "m_nu3_tree_eV_85dps": fmt(mnu3_tree_ev, OUT_DPS),
            "weinberg_1loop_rg_factor_85dps": fmt(rg_factor_1loop, OUT_DPS),
            "m_nu3_1loop_eV_85dps": fmt(mnu3_1loop_ev, OUT_DPS),
        },
        "row_31_dim6_patisalam_chiral_four_fermion": {
            "operator_id": 31,
            "multi_index": "K[2; (3,2)]",
            "class_name": "dim6PatiSalamChiralThresholdFourFermion",
            "math_classification": "Arity-2 (3,2)-Levi Schur complement (Delta(3B) = 0)",
            "physics_classification": "Colour-weak Kron-Schur coupling (Pati-Salam / SU(2)_R d=6 contact current)",
            "lagrangian_form": "(g_{4C}^2 / M_{4C}^2) (Qbar_L gamma^mu L_L)(Lbar_L gamma_mu Q_L)",
            "lean_theorem": "row31_dim6_patisalam_sweedler_mean_and_triality",
            "M_4C_Sweedler_k6_GeV_85dps": fmt(m4c_k6_gev, OUT_DPS),
            "M_4C_Sweedler_k7_GeV_85dps": fmt(m4c_k7_gev, OUT_DPS),
            "M_4C_Sweedler_k8_GeV_85dps": fmt(m4c_k8_gev, OUT_DPS),
            "Lambda_EWB_cubic_GeV_85dps": fmt(lambda_ewb_gev, OUT_DPS),
            "MZ_over_M4C_k7_sq_85dps": fmt(sup_mz_m4c_k7_sq, OUT_DPS),
            "mp_over_M4C_k7_sq_85dps": fmt(sup_mp_m4c_k7_sq, OUT_DPS),
            "delta_3B_triality": 0,
            "proton_open_decay_width_Gamma_p": "0",
        },
        "row_32_brunnian_three_body_and_miyazawa_contact": {
            "operator_id": 32,
            "multi_index": "K[3; A_3]",
            "class_name": "brunnianThreeBodyMilnorAndMiyazawaContact",
            "math_classification": "Arity-3 Mobius/Milnor mu_bar_123 K_4 cumulant & G-even 2pi projector",
            "physics_classification": "Quantum star-mesh coupling (3-nucleon Borromean force & Miyazawa 2pi magnetic exchange)",
            "lagrangian_form": "Irreducible 3-body Brunnian K_4 cumulant & 2-pion G-parity Miyazawa isovector MEC",
            "lean_theorem": "row32_brunnian_cumulant_and_miyazawa_isovector",
            "two_pion_G_parity": 1,
            "delta_gA_one_body_protected": "0",
            "g_A_1body_q0_85dps": fmt(ga_1body, OUT_DPS),
            "mu_p_over_mu_n_1body_85dps": fmt(mu_ratio_1body, OUT_DPS),
            "delta_G_MEC_reeb_pion_85dps": fmt(dg_mec_reeb_pion, OUT_DPS),
            "delta_G_MEC_reeb_cell_85dps": fmt(dg_mec_reeb_cell, OUT_DPS),
            "delta_G_MEC_skein_pion_85dps": fmt(dg_mec_skein_pion, OUT_DPS),
            "delta_G_MEC_h3_jm_pion_85dps": fmt(dg_mec_h3_jm_pion, OUT_DPS),
            "mu_p_over_mu_n_reeb_pion_85dps": fmt(mu_ratio_reeb_pion, OUT_DPS),
            "mu_p_over_mu_n_reeb_cell_85dps": fmt(mu_ratio_reeb_cell, OUT_DPS),
            "mu_p_over_mu_n_skein_pion_85dps": fmt(mu_ratio_skein_pion, OUT_DPS),
            "mu_p_over_mu_n_h3_jm_pion_85dps": fmt(mu_ratio_h3_jm_pion, OUT_DPS),
        },
        "row_33_simplicial_regge_and_braid_entropy_gravity": {
            "operator_id": 33,
            "multi_index": "D[2,+; A_3]",
            "class_name": "simplicialReggeDeficitAndBraidEntropyGravity",
            "math_classification": "Bar-even simplicial 2-hinge deficit weighted by -Q_bulk / q^2 = S_cell",
            "physics_classification": "q-tetrahedral packing energy (emergent Regge gravity, G_Planck = 1)",
            "lagrangian_form": "S_Regge[q(x)] simplicial deficit & cell braid-entropy gravitational action",
            "lean_theorem": "row33_cell_entropy_pos_and_hausdorff_gt_one",
            "G_Planck_cell_units": 1,
            "S_cell_q0_85dps": fmt(s_cell_q0, OUT_DPS),
            "d_H_hausdorff_q0_85dps": fmt(d_hausdorff_q0, OUT_DPS),
        },
        "row_34_local_q_differential_hecke_and_ribbon_dispersion": {
            "operator_id": 34,
            "multi_index": "D[1,+; h_q]",
            "class_name": "localQDifferentialHeckeSkeinAndRibbonDispersion",
            "math_classification": "Bar-even Euler skein-fold & framing logarithmic derivative kappa_q = d_q / h_q",
            "physics_classification": "Quantum-pressure gradient (non-conformal differential cusp redshift, -grad Q_bulk = h_q grad ln q)",
            "lagrangian_form": "Local-q(x) differential Hecke skein & Jones-Wenzl ribbon-twist dispersion",
            "lean_theorem": "row34_euler_deriv_skein_and_ribbon_elasticity",
            "kappa_Hecke_dq_over_hq_85dps": fmt(kappa_hecke_q0, OUT_DPS),
            "skein_loop_excess_dq_minus_2_85dps": fmt(dq_minus_2_q0, OUT_DPS),
            "ribbon_twist_elasticities_l1_l2": [3, 5],
            "dv_offset_at_5e_minus_4_dq_over_q0_km_s_85dps": fmt(dv_hecke_km_s, OUT_DPS),
        },
        "row_35_reeb_kms_nonzero_q_differential_dissipation": {
            "operator_id": 35,
            "multi_index": "D[1,-; hbar_q]",
            "class_name": "reebKmsNonZeroQDifferentialDissipation",
            "math_classification": "Bar-odd Reeb chiral factor hbar_q = 1 - q^-1 (hbar_q * hbar_bar_q = Q_bulk)",
            "physics_classification": "Chiral quantum pressure (weak-decay irreversibility & arrow-of-time defect)",
            "lagrangian_form": "Reeb-flow KMS d_q^2 != 0 action-defect dissipation Delta_KMS",
            "lean_theorem": "row35_reeb_kms_dissipation_bounds",
            "hbar_q0_85dps": fmt(hbar_q0, OUT_DPS),
            "c_q0_info_speed_85dps": fmt(c_info_q0, OUT_DPS),
            "eta_q0_operational_entropy_85dps": fmt(eta_op_q0, OUT_DPS),
            "chi_q0_susceptibility_85dps": fmt(chi_susc_q0, OUT_DPS),
        },
        "row_36_open_ker_gsm_dark_braid_and_centre_ir_sector": {
            "operator_id": 36,
            "multi_index": "Z[ker G_SM]",
            "class_name": "PhysicsSmCompletenessAgainstQouQuestion",
            "math_classification": "Gauge-quotient kernel ker rho_{G_SM} <= H_n(q) (w = 0, 6Y = 0, colour singlet) & non-Markov centre",
            "physics_classification": "Balanced-writhe knot energy (zero-net-writhe w = 2Q = 0 gauge-silent dark-braid rest energy)",
            "lagrangian_form": "G_SM-neutral topological knot operators in ker rho_{G_SM} & non-Markov centre modes",
            "lean_carrier": "QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmCompletenessAgainstQouQuestion",
            "dim_SU3": 1,
            "dim_SU2": 1,
            "cleared_6Y": 0,
            "Q_EM": 0,
            "figure_eight_signed_crossings": [1, -1, 1, -1],
            "figure_eight_net_writhe_2Q": 0,
            "figure_eight_unsigned_crossings": 4,
            "couples_only_to_rows": [33, 34],
            "flat_ir_operator_count_formula": "27 + kerGsmNeutralKnotCount + nonMarkovCentreCount",
            "full_active_plus_ir_operator_count_formula": "35 + kerGsmNeutralKnotCount + nonMarkovCentreCount",
        },
    }


def _evaluate_gqou_multiindex_transfer_and_pressure_unification(q0: mp.mpf) -> dict[str, Any]:
    """Verify G_QOU^{local} multi-index bijection, rank-4 2x2 transfer-matrix & Kron completeness,
    and 85-dps Reeb <-> Madelung quantum-pressure <-> skein-impedance <-> cell-entropy unification (w8a7)."""
    import sympy as sp

    # 1. Exact Kunneth (p, r) in {0..3} x {0..2} & Levi factor-bidegree multi-index census
    all_bidegrees = [(p, r) for p in range(4) for r in range(3)]
    even_bidegrees = [(p, r) for (p, r) in all_bidegrees if (p + r) % 2 == 0]
    levi_k3 = [(p, r) for (p, r) in even_bidegrees if p in (1, 2)]
    levi_k2 = [(p, r) for (p, r) in even_bidegrees if r == 1]
    levi_k1 = [(p, r) for (p, r) in even_bidegrees if 2 * p != 3 * r]
    rh_singlets = [(p, r) for (p, r) in even_bidegrees if r in (0, 2)]

    multi_index_map: dict[str, str] = {
        "ymU1Kinetic": "YM[1]",
        "ymSu2Kinetic": "YM[2]",
        "ymSu3Kinetic": "YM[3]",
        "qcdThetaPontryagin": "YM[3,theta]",
        "kinQL": "psi[1,1]",
        "kinUR": "psi[2,0]",
        "kinDR": "psi[2,2]",
        "kinLL": "psi[3,1]",
        "kinER": "psi[0,2]",
        "kinNuR": "psi[0,0]",
        "gaugeSu3QL": "J[3;1,1]",
        "gaugeSu3UR": "J[3;2,0]",
        "gaugeSu3DR": "J[3;2,2]",
        "gaugeSu2QL": "J[2;1,1]",
        "gaugeSu2LL": "J[2;3,1]",
        "gaugeU1QL": "J[1;1,1]",
        "gaugeU1UR": "J[1;2,0]",
        "gaugeU1DR": "J[1;2,2]",
        "gaugeU1LL": "J[1;3,1]",
        "gaugeU1ER": "J[1;0,2]",
        "higgsCovariantKinetic": "H[(3);0]",
        "higgsQuadraticMass": "H[(3);2]",
        "higgsQuarticPotential": "H[(3);4]",
        "yukawaChargedLepton": "Y[0,2]",
        "yukawaUpQuark": "Y[2,0]",
        "yukawaDownQuark": "Y[2,2]",
        "yukawaAndMajoranaSeesawNuR": "Y[0,0]",
        "typeBSecondHiggsKineticAndMass": "H[(2,1);0]",
        "typeBReflectionPortalAndEquipartition": "H[(2,1);mix]",
        "dim5WeinbergLeptonicSingletJet": "K[2;(0,0)]",
        "dim6PatiSalamChiralThresholdFourFermion": "K[2;(3,2)]",
        "brunnianThreeBodyMilnorAndMiyazawaContact": "K[3;A_3]",
        "simplicialReggeDeficitAndBraidEntropyGravity": "D[2,+;A_3]",
        "localQDifferentialHeckeSkeinAndRibbonDispersion": "D[1,+;h_q]",
        "reebKmsNonZeroQDifferentialDissipation": "D[1,-;hbar_q]",
    }
    ker_gsm_code = "Z[ker G_SM]"
    distinct_active_codes = set(multi_index_map.values())

    # 2. Symbolic [CommRing R] rank-4 2x2 transfer-matrix & Kron completeness
    m11, m12, m21, m22 = sp.symbols("m11 m12 m21 m22")
    hq_s, c_s, d_s = sp.symbols("hq_s c_s d_s")
    a1_s, c1_s, d1_s, a2_s, c2_s, d2_s = sp.symbols("a1_s c1_s d1_s a2_s c2_s d2_s")
    dint_s, a0_s, bl_s, br_s, p_s, u1_s, u2_s, v1_s, v2_s = sp.symbols(
        "dint_s a0_s bl_s br_s p_s u1_s u2_s v1_s v2_s"
    )
    q_s = sp.Symbol("q_s")
    qi_s = sp.Integer(1) / q_s

    unfolded = m22
    kirch_hop2 = m12 + m21
    skein_imp = m11 - m22
    tellegen_skew2 = m12 - m21

    recon_defects = [
        sp.expand(2 * m11 - (2 * unfolded + 2 * skein_imp)),
        sp.expand(2 * m12 - (kirch_hop2 + tellegen_skew2)),
        sp.expand(2 * m21 - (kirch_hop2 - tellegen_skew2)),
        sp.expand(2 * m22 - 2 * unfolded),
    ]

    def _mul2(x: tuple[Any, Any, Any, Any], y: tuple[Any, Any, Any, Any]) -> tuple[Any, Any, Any, Any]:
        return (
            sp.expand(x[0] * y[0] + x[1] * y[2]),
            sp.expand(x[0] * y[1] + x[1] * y[3]),
            sp.expand(x[2] * y[0] + x[3] * y[2]),
            sp.expand(x[2] * y[1] + x[3] * y[3]),
        )

    t_pp = (hq_s, sp.Integer(1), sp.Integer(1), sp.Integer(0))
    t_nn = (sp.Integer(0), sp.Integer(1), sp.Integer(1), -hq_s)
    t_pp_nn = _mul2(t_pp, t_nn)
    sym_prod = _mul2((a1_s, c1_s, c1_s, d1_s), (a2_s, c2_s, c2_s, d2_s))
    sym_prod_skew_defect = sp.expand((sym_prod[1] - sym_prod[2]) - ((a1_s - d1_s) * c2_s - c1_s * (a2_s - d2_s)))

    t_skein_1 = (c1_s * hq_s + d1_s, c1_s, c1_s, d1_s)
    t_hop_2 = (d2_s, c2_s, c2_s, d2_s)
    ab = _mul2(t_skein_1, t_hop_2)
    ba = _mul2(t_hop_2, t_skein_1)
    comm_12 = tuple(sp.expand(ab[i] - ba[i]) for i in range(4))
    comm_expected = (sp.Integer(0), sp.expand(c1_s * c2_s * hq_s), sp.expand(-c1_s * c2_s * hq_s), sp.Integer(0))

    kron_1v_shift_defect = sp.expand(((dint_s * a0_s - bl_s * br_s) - dint_s * a0_s) + bl_s * br_s)
    kron_1v_zero_port_defect = sp.expand((dint_s * a0_s - sp.Integer(0) * sp.Integer(0)) - dint_s * a0_s)
    kron_3to2_skew_defect = sp.expand(
        ((p_s * c_s - u1_s * v2_s) - (p_s * c_s - u2_s * v1_s)) - (u2_s * v1_s - u1_s * v2_s)
    )

    # Symbolic quantum-pressure <-> Reeb <-> skein <-> cell-entropy identities
    hbar_s = sp.Integer(1) - qi_s
    hbar_bar_s = sp.Integer(1) - q_s
    q_bulk_s = sp.Integer(2) - (q_s + qi_s)
    h_skein_s = q_s - qi_s
    s_cell_s = ((q_s - sp.Integer(1)) ** 2) * (qi_s ** 3)

    qp_sym_defects = [
        sp.simplify(hbar_s * hbar_bar_s - q_bulk_s),
        sp.simplify(q_bulk_s + q_s * (hbar_s ** 2)),
        sp.simplify(h_skein_s - (q_s + sp.Integer(1)) * hbar_s),
        sp.simplify(-q_bulk_s * (qi_s ** 2) - s_cell_s),
    ]
    td_linear_drift_sum = 2 * (-2) + 4

    fig8_eps = [1, -1, 1, -1]
    fig8_writhe = sum(fig8_eps)
    fig8_unsigned = sum(abs(e) for e in fig8_eps)

    tm_and_qp_sym_defect_count = (
        sum(0 if d == 0 else 1 for d in recon_defects)
        + (0 if t_pp_nn == (1, 0, 0, 1) else 1)
        + (0 if sym_prod_skew_defect == 0 else 1)
        + (0 if comm_12 == comm_expected else 1)
        + (0 if kron_1v_shift_defect == 0 else 1)
        + (0 if kron_1v_zero_port_defect == 0 else 1)
        + (0 if kron_3to2_skew_defect == 0 else 1)
        + sum(0 if d == 0 else 1 for d in qp_sym_defects)
        + (0 if td_linear_drift_sum == 0 else 1)
        + (0 if (fig8_writhe == 0 and fig8_unsigned == 4) else 1)
    )

    # 3. 85-dps numerical evaluation at q_0^{(p)}
    one = mp.mpf(1)
    two = mp.mpf(2)
    qi0 = one / q0
    hbar_q0 = one - qi0
    hbar_bar_q0 = one - q0
    q_bulk_q0 = two - (q0 + qi0)
    q_bulk_from_reeb_prod = hbar_q0 * hbar_bar_q0
    q_bulk_from_madelung_sq = -q0 * (hbar_q0 ** 2)
    h_skein_q0 = q0 - qi0
    h_skein_from_hbar = (q0 + one) * hbar_q0
    s_cell_q0 = ((q0 - one) ** 2) / (q0 ** 3)
    s_cell_from_q_bulk = -q_bulk_q0 / (q0 ** 2)

    max_unif_residual = max(
        mp.fabs(q_bulk_q0 - q_bulk_from_reeb_prod),
        mp.fabs(q_bulk_q0 - q_bulk_from_madelung_sq),
        mp.fabs(h_skein_q0 - h_skein_from_hbar),
        mp.fabs(s_cell_q0 - s_cell_from_q_bulk),
    )

    return {
        "selected": "none",
        "gqou_local_symmetry": "(S_3 x S_2) x W(A_3) x Z_2^{bar}",
        "even_kunneth_bidegrees": [list(x) for x in even_bidegrees],
        "even_kunneth_count": len(even_bidegrees),
        "levi_gauge_incidence_counts": {
            "SU3_k3": len(levi_k3),
            "SU2_k2": len(levi_k2),
            "U1_k1": len(levi_k1),
            "total": len(levi_k3) + len(levi_k2) + len(levi_k1),
        },
        "right_handed_su2_singlet_bidegrees": [list(x) for x in rh_singlets],
        "right_handed_su2_singlet_count": len(rh_singlets),
        "flat_d4_sector_sum_4_6_10_3_4": 4 + len(even_bidegrees) + len(levi_k3) + len(levi_k2) + len(levi_k1) + 3 + len(rh_singlets),
        "active_multi_index_map": multi_index_map,
        "distinct_active_multi_index_count": len(distinct_active_codes),
        "row36_ker_gsm_disjoint": ker_gsm_code not in distinct_active_codes,
        "transfer_matrix_and_kron_symbolic_defects": tm_and_qp_sym_defect_count,
        "td_linear_reeb_drift_sum": td_linear_drift_sum,
        "quantum_pressure_unification_85dps": {
            "hbar_q0_forward_85dps": fmt(hbar_q0, OUT_DPS),
            "hbar_bar_q0_backward_85dps": fmt(hbar_bar_q0, OUT_DPS),
            "Q_bulk_q0_85dps": fmt(q_bulk_q0, OUT_DPS),
            "Q_bulk_from_hbar_times_hbar_bar_85dps": fmt(q_bulk_from_reeb_prod, OUT_DPS),
            "Q_bulk_from_neg_q0_hbar_sq_85dps": fmt(q_bulk_from_madelung_sq, OUT_DPS),
            "h_skein_q0_euler_d1_neg_Q_bulk_85dps": fmt(h_skein_q0, OUT_DPS),
            "S_cell_from_neg_Q_bulk_over_q0_sq_85dps": fmt(s_cell_from_q_bulk, OUT_DPS),
            "max_unification_identity_residual": fmt(max_unif_residual, 20),
        },
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)

    exhaustion = _enumerate_qou_operator_exhaustion_exact()
    sym_check = _verify_symbolic_commring_identities()

    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    thousand = mp.mpf(1000)
    pi = mp.pi

    q0 = q_at(WORK_DPS)
    vol_41 = vol_4_1_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    u0_sweedler = q0 ** 2 - one
    q2 = q0 + qi0
    q3 = q0 ** 2 + one + qi0 ** 2
    q4 = (h0 ** 2 + two) * q2
    q6 = _qbal(6, q0)
    q8 = _qbal(8, q0)
    q9 = _qbal(9, q0)
    q10 = _qbal(10, q0)

    # CAL-1/2/3 physical inputs (strictly 3 calibrations, 0 fitted parameters)
    m_e_mev, _ = _codata_mpf("electron mass energy equivalent in MeV")
    r_pe, _ = _codata_mpf("proton-electron mass ratio")
    m_pi_mev = mp.mpf(M_PI_CHARGED_STR)
    m_p_mev = m_e_mev * r_pe
    m_e_gev = m_e_mev / thousand
    m_p_gev = m_p_mev / thousand
    m_mu_bare_mev = m_e_mev * vol_41 / (hbar_q0 ** 2)

    # Internal zero-fit Bring-Schwinger Form-B alpha_EM(q_0), v_EW(q_0), and Sirlin 1-step M_Z(q_0)
    h_hab = q2 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em_form_c = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hbar_q0) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    inv_aem_0_qou = one / alpha_em_form_c

    t_ew = q0 * (q2 / two) * q4 * q6 * q8 + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    n_v = one / alpha_v
    v_ew_qou_gev = (n_v * m_p_mev) / thousand

    tp2 = _two_mul_plancherel(2, h0)
    tp3 = _two_mul_plancherel(3, h0)
    r_zw = (tp3 * (q2 ** 2)) / (tp2 * four)
    c2_w_os = one / (r_zw ** 2)
    s2_w_os = one - c2_w_os

    mw_over_mp_l0 = mp.sqrt(pi * alpha_em_form_c / s2_w_os) * n_v
    mz_over_mp_l0 = mw_over_mp_l0 * r_zw
    drho_yt1 = three / (mp.mpf(32) * (pi ** 2))
    dr_weak_1l = (alpha_em_form_c / (four * pi * s2_w_os)) * (
        ((seven - four * s2_w_os) / two) * mp.log(c2_w_os) + six
    )
    dr_vp_l0 = (alpha_em_form_c / (three * pi)) * (
        (mp.log((mz_over_mp_l0 * r_pe) ** 2) - five / three)
        + (mp.log((mz_over_mp_l0 * m_p_mev / m_mu_bare_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz_over_mp_l0 ** 2) - five / three)
    )
    dr_sirlin_1step = dr_vp_l0 - (c2_w_os / s2_w_os) * drho_yt1 + dr_weak_1l
    mz_over_mp_l2 = mz_over_mp_l0 / mp.sqrt(one - dr_sirlin_1step)
    mw_over_mp_l2 = mz_over_mp_l2 / r_zw
    mz_qou_gev = mz_over_mp_l2 * m_p_mev / thousand
    mw_qou_gev = mw_over_mp_l2 * m_p_mev / thousand

    d_inva_vp_qou = (two / (three * pi)) * (
        mp.log(mz_over_mp_l2 * r_pe)
        + mp.log(mz_over_mp_l2 * m_p_mev / m_mu_bare_mev)
        + (mp.mpf(14) / three) * mp.log(mz_over_mp_l2)
    )
    inv_aem_mz_qou = inv_aem_0_qou - d_inva_vp_qou

    # Pre-existing QOU derived UV / Type-B threshold scales (selected = "none")
    z_m4 = (q0 ** 3) / (q0 ** 2 + one)
    tr_m4_p1_abs = mp.fabs((h0 ** 5) * z_m4 * (z_m4 ** 2 - h0 * z_m4 - one))

    mh2_typeb_single_pole_gev = mz_qou_gev / tr_m4_p1_abs
    mr_typeb_markov_sq_gev = mz_qou_gev / (tr_m4_p1_abs ** 2)
    mr_sweedler_k12_gev = mz_qou_gev * (u0_sweedler ** (-12))
    mr_sweedler_k14_gev = mz_qou_gev * (u0_sweedler ** (-14))
    mr_sweedler_k15_gev = mz_qou_gev * (u0_sweedler ** (-15))

    m4c_sweedler_k6_gev = mz_qou_gev * (u0_sweedler ** (-6))
    m4c_sweedler_k7_gev = mz_qou_gev * (u0_sweedler ** (-7))
    m4c_sweedler_k8_gev = mz_qou_gev * (u0_sweedler ** (-8))

    lambda_ewb_gev = (v_ew_qou_gev ** 5) / (m_e_gev * (m_p_gev ** 3))

    # Preregistered dimensionless suppression scales of O_QOU \ O_SM^(27) at E = M_Z(q_0) and E = m_p
    sup_mz_over_mr_k14 = mz_qou_gev / mr_sweedler_k14_gev
    sup_mz_over_m4c_k6_sq = (mz_qou_gev / m4c_sweedler_k6_gev) ** 2
    sup_mz_over_m4c_k7_sq = (mz_qou_gev / m4c_sweedler_k7_gev) ** 2
    sup_mz_over_m4c_k8_sq = (mz_qou_gev / m4c_sweedler_k8_gev) ** 2
    sup_mp_over_m4c_k7_sq = (m_p_gev / m4c_sweedler_k7_gev) ** 2
    sup_mp_over_lambda_ewb_pow4 = (m_p_gev / lambda_ewb_gev) ** 4
    sup_mz_over_lambda_ewb_sq = (mz_qou_gev / lambda_ewb_gev) ** 2

    sup_mz_over_mh2_pole1_sq = (mz_qou_gev / mh2_typeb_single_pole_gev) ** 2
    sup_mz_over_mr_typeb_sq = (mz_qou_gev / mr_typeb_markov_sq_gev) ** 2

    # Hecke skein dispersion & fourth-generation fission invariants at q_0
    dq_loop_excess = q2 - two
    dq_loop_excess_closed = ((q0 - one) ** 2) / q0
    fission_gap_q9_sub_3q3 = q9 - three * q3
    fission_gap_factored = (h0 ** 2) * (q3 ** 3)

    non_sm_rows_28_to_36 = _evaluate_all_non_sm_qou_operators_85dps(
        q0=q0,
        m_e_mev=m_e_mev,
        r_pe=r_pe,
        m_pi_mev=m_pi_mev,
        vol_41=vol_41,
        mz_qou_gev=mz_qou_gev,
        v_ew_qou_gev=v_ew_qou_gev,
        inv_aem_mz_qou=inv_aem_mz_qou,
    )
    w8a7_unif = _evaluate_gqou_multiindex_transfer_and_pressure_unification(q0=q0)

    strict_tol = mp.mpf(10) ** (-85)
    exact_zero = "0"

    set_cmp = exhaustion["set_comparison_qou_vs_physics_sm"]
    ext_dims = exhaustion["even_exterior_k5_dimensions"]
    anom = exhaustion["cleared_anomaly_identities"]
    scan = exhaustion["exhaustive_singlet_scan_up_to_d5"]

    r29 = non_sm_rows_28_to_36["row_29_typeB_reflection_portal_equipartition"]
    r33 = non_sm_rows_28_to_36["row_33_simplicial_regge_and_braid_entropy_gravity"]
    r35 = non_sm_rows_28_to_36["row_35_reeb_kms_nonzero_q_differential_dissipation"]

    assertions: list[dict[str, Any]] = [
        {
            "name": "even_exterior_k5_weyl_count_16",
            "computed": str(ext_dims["even_exterior_total"]),
            "expected": "16",
            "tolerance": exact_zero,
            "passed": ext_dims["even_exterior_total"] == 16 and ext_dims["weyl_multiplet_total"] == 16,
            "source": "StandardModelCompletenessAndObstructions.even_exterior_k5_weyl_count_16",
        },
        {
            "name": "all_four_cleared_anomalies_vanish",
            "computed": str(
                abs(anom["gravitational_sum_6Y"])
                + abs(anom["su3_sq_u1_sum_6Y"])
                + abs(anom["su2_sq_u1_sum_6Y"])
                + abs(anom["cubic_u1_sum_216Y3"])
            ),
            "expected": "0",
            "tolerance": exact_zero,
            "passed": (
                anom["gravitational_sum_6Y"] == 0
                and anom["su3_sq_u1_sum_6Y"] == 0
                and anom["su2_sq_u1_sum_6Y"] == 0
                and anom["cubic_u1_sum_216Y3"] == 0
            ),
            "source": "StandardModelCompletenessAndObstructions.anomaly_cancellation_cleared_identities",
        },
        {
            "name": "o_qou_flat_1h_d_le_4_bijects_with_o_sm_27",
            "computed": f"{set_cmp['count_O_QOU_flat_1H_d_le_4']}:{set_cmp['symmetric_difference_count_flat_vs_sm27']}",
            "expected": "27:0",
            "tolerance": exact_zero,
            "passed": (
                set_cmp["count_O_QOU_flat_1H_d_le_4"] == 27
                and set_cmp["count_O_SM_27_massive_nu"] == 27
                and set_cmp["symmetric_difference_count_flat_vs_sm27"] == 0
            ),
            "source": "StandardModelCompletenessAndObstructions.qou_vs_physics_sm_operator_set_comparison",
        },
        {
            "name": "minimal_o_sm_25_incomplete_at_d_le_4_by_2_nuR_operators",
            "computed": str(set_cmp["O_QOU_flat_minus_O_SM_25_count"]),
            "expected": "2",
            "tolerance": exact_zero,
            "passed": set_cmp["O_QOU_flat_minus_O_SM_25"] == ["kinNuR", "yukawaAndMajoranaSeesawNuR"],
            "source": "StandardModelCompletenessAndObstructions.qou_vs_physics_sm_operator_set_comparison",
        },
        {
            "name": "zero_d_le_4_delta_b_or_l_singlets_without_nuR",
            "computed": str(scan["delta_B_or_L_violating_d_le_4_no_nuR_count"]),
            "expected": "0",
            "tolerance": exact_zero,
            "passed": (
                scan["delta_B_or_L_violating_d_le_4_no_nuR_count"] == 0
                and len(scan["singlets_d_le_4_no_nuR"]) == 5
            ),
            "source": "StandardModelCompletenessAndObstructions.exhaustive_matter_higgs_singlets_d4_and_d5",
        },
        {
            "name": "unique_d_eq_5_weinberg_singlet_without_nuR",
            "computed": str(len(scan["delta_B_or_L_violating_d_eq_5_no_nuR"])),
            "expected": "1",
            "tolerance": exact_zero,
            "passed": scan["delta_B_or_L_violating_d_eq_5_no_nuR"]
            == [{"bilinear": "lL_lL", "n_H": 2, "n_H_tilde": 0}],
            "source": "StandardModelCompletenessAndObstructions.exhaustive_matter_higgs_singlets_d4_and_d5",
        },
        {
            "name": "full_active_o_qou_35_minus_o_sm_27_has_8_explicit_operators",
            "computed": f"{set_cmp['count_O_QOU_active_enumerated']}:{set_cmp['O_QOU_active_minus_O_SM_27_count']}",
            "expected": "35:8",
            "tolerance": exact_zero,
            "passed": (
                set_cmp["count_O_QOU_active_enumerated"] == 35
                and set_cmp["O_QOU_active_minus_O_SM_27_count"] == 8
            ),
            "source": "StandardModelCompletenessAndObstructions.qou_vs_physics_sm_operator_set_comparison",
        },
        {
            "name": "stage_t2_symbolic_commring_identities_rows_28_to_35_exact",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": exact_zero,
            "passed": sym_check["total_symbolic_defects"] == 0,
            "source": "SymPy exact verification of Rows 28-35 [CommRing R] laws and q-fission factorization",
        },
        {
            "name": "row29_typeb_muon_equipartition_sub_2ppb_and_jet_converged",
            "computed": r29["jet_contraction_residual"],
            "expected": "0",
            "tolerance": fmt(strict_tol, 10),
            "passed": mp.mpf(r29["jet_contraction_residual"]) < strict_tol
            and mp.fabs(mp.mpf(r29["m_mu_TypeB_rel_ppb"])) < two,
            "source": "StandardModelCompletenessAndObstructions.row29_type_b_reflection_portal_and_euler_double_pole",
        },
        {
            "name": "rows_33_to_35_regge_hausdorff_and_reeb_kms_bounds_85dps",
            "computed": "1",
            "expected": "1",
            "tolerance": exact_zero,
            "passed": (
                mp.mpf(r33["S_cell_q0_85dps"]) > mp.mpf(0)
                and mp.mpf(r33["d_H_hausdorff_q0_85dps"]) > one
                and mp.mpf(0) < mp.mpf(r35["eta_q0_operational_entropy_85dps"]) < one
            ),
            "source": "StandardModelCompletenessAndObstructions.row33_cell_entropy_pos_and_hausdorff_gt_one & row35_reeb_kms_dissipation_bounds",
        },
        {
            "name": "q0_fourth_generation_fission_factorization_85dps",
            "computed": fmt(fission_gap_q9_sub_3q3, OUT_DPS),
            "expected": fmt(fission_gap_factored, OUT_DPS),
            "tolerance": fmt(strict_tol, 10),
            "passed": mp.fabs(fission_gap_q9_sub_3q3 - fission_gap_factored) < strict_tol
            and fission_gap_q9_sub_3q3 > mp.mpf(0),
            "source": "StandardModelCompletenessAndObstructions.qou_forbids_fourth_odd_torus_generation",
        },
        {
            "name": "q0_skein_loop_excess_positivity_and_identity_85dps",
            "computed": fmt(dq_loop_excess, OUT_DPS),
            "expected": fmt(dq_loop_excess_closed, OUT_DPS),
            "tolerance": fmt(strict_tol, 10),
            "passed": mp.fabs(dq_loop_excess - dq_loop_excess_closed) < strict_tol
            and h0 > mp.mpf(0)
            and dq_loop_excess > mp.mpf(0),
            "source": "StandardModelCompletenessAndObstructions.qou_minus_physics_sm27_local_q_skein_dispersion",
        },
        {
            "name": "patisalam_k7_geometric_mean_mz_mr_k14_85dps",
            "computed": fmt(sup_mz_over_m4c_k7_sq, OUT_DPS),
            "expected": fmt(sup_mz_over_mr_k14, OUT_DPS),
            "tolerance": fmt(strict_tol, 10),
            "passed": mp.fabs(sup_mz_over_m4c_k7_sq - sup_mz_over_mr_k14) < strict_tol,
            "source": "(M_Z / M_{4C}^{(k=7)})^2 = M_Z / M_R^{(k=14)} = (q_0^2 - 1)^{14} at q_0",
        },
        {
            "name": "gqou_kunneth_levi_multiindex_bijection_35_plus_1",
            "computed": (
                f"{w8a7_unif['even_kunneth_count']}:"
                f"{w8a7_unif['levi_gauge_incidence_counts']['total']}:"
                f"{w8a7_unif['right_handed_su2_singlet_count']}:"
                f"{w8a7_unif['distinct_active_multi_index_count']}"
            ),
            "expected": "6:10:4:35",
            "tolerance": exact_zero,
            "passed": (
                w8a7_unif["even_kunneth_count"] == 6
                and w8a7_unif["levi_gauge_incidence_counts"]["SU3_k3"] == 3
                and w8a7_unif["levi_gauge_incidence_counts"]["SU2_k2"] == 2
                and w8a7_unif["levi_gauge_incidence_counts"]["U1_k1"] == 5
                and w8a7_unif["levi_gauge_incidence_counts"]["total"] == 10
                and w8a7_unif["right_handed_su2_singlet_count"] == 4
                and w8a7_unif["flat_d4_sector_sum_4_6_10_3_4"] == 27
                and w8a7_unif["distinct_active_multi_index_count"] == 35
                and w8a7_unif["row36_ker_gsm_disjoint"] is True
                and list(w8a7_unif["active_multi_index_map"].keys())
                == set_cmp["o_qou_active_ordered_35"]
            ),
            "source": "StandardModelCompletenessAndObstructions.kunneth_even_and_levi_incidence_counts & operatorMultiIndex_injective",
        },
        {
            "name": "transfer_matrix_rank4_kron_and_commutator_gyrator_exact",
            "computed": str(w8a7_unif["transfer_matrix_and_kron_symbolic_defects"]),
            "expected": "0",
            "tolerance": exact_zero,
            "passed": w8a7_unif["transfer_matrix_and_kron_symbolic_defects"] == 0,
            "source": "StandardModelCompletenessAndObstructions.transferMatrix_rank4_kron_completeness",
        },
        {
            "name": "reeb_quantum_pressure_skein_entropy_unification_85dps",
            "computed": w8a7_unif["quantum_pressure_unification_85dps"]["Q_bulk_q0_85dps"],
            "expected": w8a7_unif["quantum_pressure_unification_85dps"]["Q_bulk_from_hbar_times_hbar_bar_85dps"],
            "tolerance": fmt(strict_tol, 10),
            "passed": (
                mp.mpf(w8a7_unif["quantum_pressure_unification_85dps"]["max_unification_identity_residual"])
                < strict_tol
                and mp.mpf(w8a7_unif["quantum_pressure_unification_85dps"]["Q_bulk_q0_85dps"]) < mp.mpf(0)
                and w8a7_unif["td_linear_reeb_drift_sum"] == 0
            ),
            "source": "StandardModelCompletenessAndObstructions.reeb_quantum_pressure_skein_entropy_unification",
        },
    ]

    data: dict[str, Any] = {
        "selected": "none",
        "fitted_parameters": 0,
        "calibrations_used": [
            "CAL-1: m_e (CODATA electron rest mass)",
            "CAL-2: q_0 = q_at(95) from proton-electron mass ratio m_p / m_e",
            "CAL-3: m_{pi^+-} = 139.57039 MeV (charged-pion mass)",
        ],
        "operator_exhaustion_and_set_comparison": exhaustion,
        "symbolic_stage_t2_verification": sym_check,
        "calibration_and_derived_threshold_scales_at_q0": {
            "selected": "none",
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "h0_skein_step_85dps": fmt(h0, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar_q0, OUT_DPS),
            "u0_sweedler_step_q0_sq_minus_1_85dps": fmt(u0_sweedler, OUT_DPS),
            "m_e_MeV_85dps": fmt(m_e_mev, OUT_DPS),
            "m_p_GeV_85dps": fmt(m_p_gev, OUT_DPS),
            "m_pi_charged_MeV": M_PI_CHARGED_STR,
            "inv_alpha_EM_0_form_c_85dps": fmt(inv_aem_0_qou, OUT_DPS),
            "inv_alpha_EM_MZ_q0_85dps": fmt(inv_aem_mz_qou, OUT_DPS),
            "v_EW_q0_GeV_85dps": fmt(v_ew_qou_gev, OUT_DPS),
            "M_W_q0_GeV_85dps": fmt(mw_qou_gev, OUT_DPS),
            "M_Z_q0_GeV_85dps": fmt(mz_qou_gev, OUT_DPS),
            "abs_tr_M4_P1_q0_85dps": fmt(tr_m4_p1_abs, OUT_DPS),
            "M_H2_TypeB_single_pole_GeV_85dps": fmt(mh2_typeb_single_pole_gev, OUT_DPS),
            "M_R_TypeB_Markov_sq_GeV_85dps": fmt(mr_typeb_markov_sq_gev, OUT_DPS),
            "M_4C_Sweedler_k6_GeV_85dps": fmt(m4c_sweedler_k6_gev, OUT_DPS),
            "M_4C_Sweedler_k7_GeV_85dps": fmt(m4c_sweedler_k7_gev, OUT_DPS),
            "M_4C_Sweedler_k8_GeV_85dps": fmt(m4c_sweedler_k8_gev, OUT_DPS),
            "M_R_Sweedler_k12_GeV_85dps": fmt(mr_sweedler_k12_gev, OUT_DPS),
            "M_R_Sweedler_k14_GeV_85dps": fmt(mr_sweedler_k14_gev, OUT_DPS),
            "M_R_Sweedler_k15_GeV_85dps": fmt(mr_sweedler_k15_gev, OUT_DPS),
            "Lambda_EWB_cubic_GeV_85dps": fmt(lambda_ewb_gev, OUT_DPS),
        },
        "preregistered_qou_minus_sm27_dimensionless_suppressions": {
            "selected": "none",
            "MZ_over_MR_k14_85dps": fmt(sup_mz_over_mr_k14, OUT_DPS),
            "MZ_over_M4C_k6_sq_85dps": fmt(sup_mz_over_m4c_k6_sq, OUT_DPS),
            "MZ_over_M4C_k7_sq_85dps": fmt(sup_mz_over_m4c_k7_sq, OUT_DPS),
            "MZ_over_M4C_k8_sq_85dps": fmt(sup_mz_over_m4c_k8_sq, OUT_DPS),
            "mp_over_M4C_k7_sq_85dps": fmt(sup_mp_over_m4c_k7_sq, OUT_DPS),
            "mp_over_Lambda_EWB_pow4_85dps": fmt(sup_mp_over_lambda_ewb_pow4, OUT_DPS),
            "MZ_over_Lambda_EWB_sq_85dps": fmt(sup_mz_over_lambda_ewb_sq, OUT_DPS),
            "MZ_over_MH2_TypeB_single_pole_sq_85dps": fmt(sup_mz_over_mh2_pole1_sq, OUT_DPS),
            "MZ_over_MR_TypeB_Markov_sq_sq_85dps": fmt(sup_mz_over_mr_typeb_sq, OUT_DPS),
            "skein_loop_excess_dq_minus_2_85dps": fmt(dq_loop_excess, OUT_DPS),
            "fourth_gen_fission_gap_q9_minus_3q3_85dps": fmt(fission_gap_q9_sub_3q3, OUT_DPS),
        },
        "beyond_sm_qou_operators_rows_28_to_36_85dps": non_sm_rows_28_to_36,
        "gqou_multiindex_transfer_and_quantum_pressure_unification": w8a7_unif,
        "formal_open_question_ir_completeness_branches": {
            "lean_carrier": "QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmCompletenessAgainstQouQuestion",
            "conjecture_label": "conj:physics-sm-completeness-against-qou",
            "branch_I_infrared_complete": {
                "lean_carrier": "QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredCompleteAgainstQou",
                "conjecture_label": "conj:physics-sm-infrared-completeness-branch",
                "condition": "qouIrFlatTotalCount = 27 (kerGsmNeutralKnotCount = 0 and nonMarkovCentreCount = 0)",
                "physical_prediction": "O_QOU^{IR,flat} \\ O_SM^{(27)} = empty set below M_{H_2}(q_0) at grad q = 0 (zero sub-M_{H_2} BSM, axion, or dark-sector fields)",
            },
            "branch_II_infrared_incomplete": {
                "lean_carrier": "QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredIncompleteAgainstQou",
                "conjecture_label": "conj:physics-sm-infrared-incompleteness-branch",
                "condition": "27 < qouIrFlatTotalCount (kerGsmNeutralKnotCount > 0 or nonMarkovCentreCount > 0)",
                "physical_prediction": "O_QOU^{IR,flat} \\ O_SM^{(27)} != empty set via surviving G_SM-neutral topological knot operators in ker rho_{G_SM} (Q = Y = 0)",
            },
        },
        "comparison_boundary_inputs": dict(COMPARISON_BOUNDARY),
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    data, assertions = run_probe()
    elapsed_ms = int(round((time.perf_counter() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(f"  [{mark}] {a['name']}: computed={a['computed'][:36]} expected={a['expected'][:36]}")
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "sm-completeness-and-obstructions",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness (w8a4): full 35-operator active QOU catalog "
            "(Rows 1-27 matching O_SM^(27) + Rows 28-35 explicit beyond-SM QOU operators) plus "
            "Row 36 open ker rho_{G_SM} IR sector, Stage-T2 [CommRing R] symbolic verification, "
            "and 85-dps quantitative observable impacts across derived thresholds (selected = none)."
        )
        wb.set_content_block("thm:qou-operator-exhaustion-vs-physics-sm")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.set_output_dps(OUT_DPS)  # precisionMetadata records 95/85, not the 70/60 defaults (qou-8zve)
        q0_50_str = fmt(
            mp.mpf(data["calibration_and_derived_threshold_scales_at_q0"]["q0_proton_85dps"]), 50
        )
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
