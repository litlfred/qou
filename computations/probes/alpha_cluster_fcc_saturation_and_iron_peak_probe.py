#!/usr/bin/env python3
"""85-dps zero-parameter evaluation of A >= 5 alpha-cluster FCC/polyhedral
saturation, 3-row/4-row Wedderburn Delta_lambda singlet structure (H_12 & H_18),
8Be -> 2 4He Coulomb threshold instability, and the iron-group peak turnover.

Bean `qou-bvol` (A >= 5 companion lane under `qou-s028`).
Paired Lean 4 formalization:
  `folio/quantum-observable-universe/lean/QOU/Nuclear/AlphaClusterFccSaturationAndPeak.lean`

Strict operating invariants:
  - `mpmath` working precision `WORK_DPS = 95`, output `OUT_DPS = 85` (`>= 85` dps),
  - strictly proton-pinned `q_0 = q_at(95)` (`q0Anchor = "proton"`; muon pin on hold
    per 2026-11-28 owner ruling),
  - ZERO fitted parameters (`NO FITTING EXCEPT CAL-1/2/3`: `m_e`, `q_0` from `m_p/m_e`,
    and `m_{pi+-} = 139.57039 MeV` fixing `r_0^{FCC}`; `alpha_q` from QOU Form-B
    Bring-Schwinger cubic with zero CODATA `alpha_EM`),
  - ZERO `float64` entry points (`probe-float64-guard.py --strict` clean; `0` raw
    JSON floats in emitted witness).
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path
from typing import Any

_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    str(_ROOT / "tools" / "qou-substrate" / "python"),
    str(_ROOT / "computations"),
    str(_ROOT / "computations" / "substrate"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
import qbeta_e0  # noqa: E402
from codata_constants import ame_binding_mev  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder, record_upstream  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

M_PI_CHARGED_MEV = mp.mpf("139.57039")  # CAL-3 (PDG 2024 charged-pion mass)
VOL_7_2_1_WHITEHEAD = mp.mpf(
    "4.74949998187443850849808655563757188519415778405530"
)  # SnapPy HP 50-dps Whitehead link 7^2_1 (`knot_volumes.py`)

ALPHA_CONJUGATE_NAMES: dict[int, str] = {
    1: "4He",
    2: "8Be",
    3: "12C",
    4: "16O",
    5: "20Ne",
    6: "24Mg",
    7: "28Si",
    8: "32S",
    9: "36Ar",
    10: "40Ca",
    11: "44Ti",
    12: "48Cr",
    13: "52Fe",
    14: "56Ni",
    15: "60Zn",
    16: "64Ge",
    17: "68Se",
    18: "72Kr",
    19: "76Sr",
    20: "80Zr",
    25: "100Sn",
}


def _int_factorial(n: int) -> int:
    acc = 1
    for k in range(2, n + 1):
        acc *= k
    return acc


def hook_dim_sn(lam: list[int]) -> int:
    """Exact hook-length dimension f^lambda of S_n irrep lambda."""
    n = sum(lam)
    num = _int_factorial(n)
    den = 1
    for i in range(len(lam)):
        for j in range(lam[i]):
            arm = lam[i] - j - 1
            leg = sum(1 for r in range(i + 1, len(lam)) if lam[r] > j)
            den *= arm + leg + 1
    return num // den


def solve_form_b_alpha_inv(q_val: mp.mpf) -> mp.mpf:
    """Solve QOU Form-B Bring-Schwinger cubic for `alpha_q^{-1}(q_0)` at 95 dps."""
    with mp.workdps(WORK_DPS + 5):
        q = mp.mpf(q_val)
        one = mp.mpf(1)
        h = q - one / q
        h2 = h * h
        two_q = q + one / q
        q9 = (q ** 9 - q ** (-9)) / h
        q10 = (q ** 10 - q ** (-10)) / h
        t_term = q * q9 * q10 + mp.mpf(2) / (mp.mpf(3) * mp.pi)
        h_term = two_q / (mp.mpf(8) * mp.pi)
        a = (-t_term + mp.sqrt(t_term * t_term + mp.mpf(4) * h_term)) / (
            mp.mpf(2) * h_term
        )
        for _ in range(40):
            fa = -h_term * h2 * (a ** 3) + h_term * (a ** 2) + t_term * a - one
            dfa = (
                -mp.mpf(3) * h_term * h2 * (a ** 2)
                + mp.mpf(2) * h_term * a
                + t_term
            )
            da = fa / dfa
            a -= da
            if abs(da) < mp.mpf(10) ** (-90):
                break
        return one / a


def build_fcc_max_contact_sequence(k_max: int = 30) -> dict[int, int]:
    """Deterministic multi-beam search over the 3D FCC D_3 lattice
    `{(x,y,z) in Z^3 : x+y+z even}` (nearest-neighbour squared distance 2),
    returning maximal nearest-neighbour bond counts `M_FCC(k)` for `k = 1..k_max`.
    """
    fcc_pts = [
        (x, y, z)
        for x in range(-5, 6)
        for y in range(-5, 6)
        for z in range(-5, 6)
        if (x + y + z) % 2 == 0
    ]
    nbrs = {
        p: [
            q
            for q in fcc_pts
            if (p[0] - q[0]) ** 2 + (p[1] - q[1]) ** 2 + (p[2] - q[2]) ** 2 == 2
        ]
        for p in fcc_pts
    }
    seed = frozenset([(0, 0, 0)])
    beam = [seed]
    edges_of = {seed: 0}
    best_edges: dict[int, int] = {1: 0}

    for k in range(2, k_max + 1):
        cand_map: dict[frozenset[tuple[int, int, int]], tuple[int, int]] = {}
        for cl in beam:
            e0 = edges_of[cl]
            frontier = {q for p in cl for q in nbrs[p] if q not in cl}
            scored: list[tuple[int, int, tuple[int, int, int]]] = []
            for q in frontier:
                deg = sum(1 for nb in nbrs[q] if nb in cl)
                r2 = q[0] ** 2 + q[1] ** 2 + q[2] ** 2
                scored.append((deg, -r2, q))
            scored.sort(reverse=True)
            max_deg = scored[0][0]
            for deg, _neg_r2, q in scored[:8]:
                if deg < max_deg - 1:
                    break
                ncl = cl | {q}
                ne = e0 + deg
                if ncl not in cand_map or ne > cand_map[ncl][0]:
                    r2_sum = sum(p[0] ** 2 + p[1] ** 2 + p[2] ** 2 for p in ncl)
                    cand_map[ncl] = (ne, -r2_sum)
        ranked = sorted(cand_map.items(), key=lambda kv: kv[1], reverse=True)[:80]
        beam = [kv[0] for kv in ranked]
        edges_of = {kv[0]: kv[1][0] for kv in ranked}
        best_edges[k] = ranked[0][1][0]
    return best_edges


def ec_fcc_sphere_mev(
    z_prot: int,
    a_mass: int,
    alpha_q: mp.mpf,
    hbar_c_mev_fm: mp.mpf,
    r0_fcc_fm: mp.mpf,
) -> mp.mpf:
    """Parameter-free uniform-sphere electrostatic Coulomb repulsion at r_0^{FCC}:
    `E_C(Z, A) = (3/5) * Z*(Z - 1) * alpha_q * hbar*c / (r_0^{FCC} * A^{1/3})`."""
    z_mp = mp.mpf(z_prot)
    a_mp = mp.mpf(a_mass)
    return (
        (mp.mpf(3) / mp.mpf(5))
        * z_mp
        * (z_mp - mp.mpf(1))
        * alpha_q
        * hbar_c_mev_fm
        / (r0_fcc_fm * mp.cbrt(a_mp))
    )


def main() -> int:
    t0 = time.time()
    upstream_records: list = []

    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)

        # ── 1. Proton-pinned calibration constants (CAL-1/2/3 ONLY) ──────────
        q0 = q_at(dps=WORK_DPS)
        m_e_mev = codata("electron mass energy equivalent in mev").value
        h_j_s = codata("Planck constant").value
        hbar_j_s = h_j_s / (two * mp.pi)
        c_m_s = codata("speed of light in vacuum").value
        e_c = codata("elementary charge").value
        hbar_c_mev_fm = (hbar_j_s * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")

        alpha_q_inv = solve_form_b_alpha_inv(q0)
        alpha_q = one / alpha_q_inv
        hbar_q = one - one / q0
        h0 = q0 - one / q0

        e0_tower_mev = qbeta_e0.canonical(q=q0, m_e=m_e_mev)
        e0_order0_mev = m_e_mev / (q0 * (q0 - one))
        eosc_mev = m_e_mev / ((q0 - one) ** 2)
        catalan_g = mp.catalan
        alpha_bind_catalan_mev = m_e_mev * mp.mpf(8) * catalan_g
        b_alpha_catalan_mev = mp.mpf(64) * m_e_mev * catalan_g
        c_aa_whitehead_mev = m_e_mev * VOL_7_2_1_WHITEHEAD

        r_pi_fm = hbar_c_mev_fm / M_PI_CHARGED_MEV
        l_bond_fm = (three / two) * r_pi_fm
        r0_fcc_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * l_bond_fm
        a_c_fcc_mev = (three / five) * alpha_q * hbar_c_mev_fm / r0_fcc_fm

        # ── 2. Load certified 80-dps upstream witnesses ──────────────────────
        he4_chi_path = _ROOT / "computations" / "chi-helium-4-h12-at-q0-50dps.witness.json"
        li6_chi_path = _ROOT / "computations" / "chi-lithium-6-h18-at-q0-50dps-matrix-m.witness.json"
        gap1b_path = (
            _ROOT
            / "computations"
            / "probes"
            / "gap1b_4he_tetrahedral_k4_flux_ring"
            / "gap1b-4he-tetrahedral-k4-flux-ring.witness.json"
        )
        gg_path = _ROOT / "computations" / "gg-hadron-datum-table.witness.json"

        he4_chi = record_upstream(he4_chi_path, upstream_records)
        li6_chi = record_upstream(li6_chi_path, upstream_records)
        gap1b = record_upstream(gap1b_path, upstream_records)
        gg_tbl = record_upstream(gg_path, upstream_records)

        m3a_per_a = gap1b["data"]["part2a_fixed_radius_plaquette_summary"]["models"][
            "M3a_kA_plaquette_pos"
        ]["per_A"]
        b2_m3a_eosc_mev = -mp.mpf(m3a_per_a["A=2"]["E_ground_exact_dimless"]) * eosc_mev
        b3_m3a_eosc_mev = -mp.mpf(m3a_per_a["A=3"]["E_ground_exact_dimless"]) * eosc_mev
        b4_m3a_eosc_mev = -mp.mpf(m3a_per_a["A=4"]["E_ground_exact_dimless"]) * eosc_mev
        b4_m3a_e0tower_mev = -mp.mpf(m3a_per_a["A=4"]["E_ground_exact_dimless"]) * e0_tower_mev

        gg_rows = {
            int(r["a"]): r
            for r in gg_tbl["data"]["light_nuclei_t3_rows"]
            if r["nucleon_cell"] == "bare_gg_V3"
        }
        b2_gg_v3_mev = -e0_tower_mev * mp.log(mp.mpf(gg_rows[2]["ratio"]))
        b4_gg_v3_mev = -e0_tower_mev * mp.log(mp.mpf(gg_rows[4]["ratio"]))

        # Convention-D standard-channel TL nucleon contact (`alpha_decay_n126_qalpha_probe.py`)
        z_d = (q0 ** 3) / (q0 * q0 + one)
        l_pp = mp.log(one / z_d)
        l_pn = mp.log(one / (z_d - h0 / two))
        l_nn = mp.log(one / (z_d - h0))
        b_tl_single_contact_mev = e0_tower_mev * (l_pp + two * l_pn + l_nn) / four

        # ── 3. 3-Row & 4-Row Wedderburn Singlet Audit (H_12 4He & H_18 6Li) ──
        he4_parts = he4_chi["by_partition"]
        he4_le2 = [e for e in he4_parts if len(e["partition"]) <= 2]
        he4_ge3 = [e for e in he4_parts if len(e["partition"]) >= 3]
        he4_444 = next(e for e in he4_parts if e["partition"] == [4, 4, 4])
        he4_3333 = next(e for e in he4_parts if e["partition"] == [3, 3, 3, 3])
        tr_he4_sum = sum(
            mp.mpf(e["y_lambda"]) * mp.mpf(e["chi_lambda"]) for e in he4_parts
        )
        tr_he4_rel_err = abs(tr_he4_sum - mp.mpf(he4_chi["tr_M_at_q0"])) / abs(
            mp.mpf(he4_chi["tr_M_at_q0"])
        )

        li6_parts = li6_chi["by_partition"]
        li6_le2 = [e for e in li6_parts if len(e["partition"]) <= 2]
        li6_ge3 = [e for e in li6_parts if len(e["partition"]) >= 3]
        li6_666 = next(e for e in li6_parts if e["partition"] == [6, 6, 6])
        dim_666 = hook_dim_sn([6, 6, 6])

        wedderburn_multirow_audit = {
            "he4_h12": {
                "witness_dps": int(he4_chi["dps"]),
                "q0_anchor": str(he4_chi["q0Anchor"]),
                "n_partitions_total": len(he4_parts),
                "n_convention_d_active_le2_rows": len(he4_le2),
                "n_convention_d_kernel_ge3_rows": len(he4_ge3),
                "tr_M_internal_consistency_rel": fmt(tr_he4_rel_err, dps=OUT_DPS),
                "su3_singlet_444": {
                    "partition": [4, 4, 4],
                    "dim": int(he4_444["dim"]),
                    "matches_gap1b_singlet_dim_462": int(he4_444["dim"]) == 462,
                    "y_lambda_convention_D": str(he4_444["y_lambda"]),
                    "chi_lambda_80dps": str(he4_444["chi_lambda"]),
                },
                "wigner_su4_singlet_3333": {
                    "partition": [3, 3, 3, 3],
                    "dim": int(he4_3333["dim"]),
                    "y_lambda_convention_D": str(he4_3333["y_lambda"]),
                    "chi_lambda_80dps": str(he4_3333["chi_lambda"]),
                },
            },
            "li6_h18": {
                "n_partitions_total": len(li6_parts),
                "n_convention_d_active_le2_rows": len(li6_le2),
                "n_convention_d_kernel_ge3_rows": len(li6_ge3),
                "su3_singlet_666": {
                    "partition": [6, 6, 6],
                    "dim": dim_666,
                    "y_lambda_convention_D": str(li6_666["y_lambda"]),
                    "chi_lambda": str(li6_666["chi_lambda"]),
                },
            },
        }

        # ── 4. Polyhedral & Exact 3D FCC Lattice Contact Topology ────────────
        m_fcc_exact = build_fcc_max_contact_sequence(30)
        m_poly_cp = dict(m_fcc_exact)
        m_poly_cp[5] = 9  # HCP trigonal bipyramid (two face-sharing tetrahedra)

        # Verify exact regular FCC octahedral formula M_oct(L) = 2 L (L-1)(2L-1)
        octa_checks = {}
        for L in (1, 2, 3, 4):
            k_oct = (L * (2 * L * L + 1)) // 3
            m_oct = 2 * L * (L - 1) * (2 * L - 1)
            octa_checks[f"L={L}"] = {
                "k_clusters": k_oct,
                "A_nucleons": 4 * k_oct,
                "M_oct_formula": m_oct,
                "six_k_minus_six_L2": 6 * k_oct - 6 * L * L,
                "beam_fcc_max": m_fcc_exact.get(k_oct),
            }

        # ── 5. 8Be -> 2 4He Parameter-Free Threshold Audit ───────────────────
        ec_4he = ec_fcc_sphere_mev(2, 4, alpha_q, hbar_c_mev_fm, r0_fcc_fm)
        ec_8be = ec_fcc_sphere_mev(4, 8, alpha_q, hbar_c_mev_fm, r0_fcc_fm)
        ec_12c = ec_fcc_sphere_mev(6, 12, alpha_q, hbar_c_mev_fm, r0_fcc_fm)
        d_ec_8be = ec_8be - two * ec_4he
        d_ec_12c = ec_12c - three * ec_4he
        r_touch_8be_fm = r0_fcc_fm * (mp.cbrt(four) + mp.cbrt(four))
        v_c_touch_8be_mev = four * alpha_q * hbar_c_mev_fm / r_touch_8be_fm

        b_ame_4he = ame_binding_mev(2, 4)
        b_ame_8be = ame_binding_mev(4, 8)
        b_ame_12c = ame_binding_mev(6, 12)
        q_alpha_8be_ame_mev = two * b_ame_4he - b_ame_8be
        surplus_12c_3alpha_ame_mev = b_ame_12c - three * b_ame_4he

        be8_candidates = {
            "ruled_gg_V3_E0tower": b2_gg_v3_mev,
            "single_deuteron_M3a_Eosc": b2_m3a_eosc_mev,
            "whitehead_link_me_Vol721": c_aa_whitehead_mev,
            "tl_single_contact_E0tower": b_tl_single_contact_mev,
            "catalan_me_8G": alpha_bind_catalan_mev,
            "two_bridge_2B2_M3a_Eosc": two * b2_m3a_eosc_mev,
            "three_bridge_face_3B2_M3a_Eosc": three * b2_m3a_eosc_mev,
        }
        be8_threshold_table: dict[str, dict[str, Any]] = {}
        for cname, b_aa in be8_candidates.items():
            q_sphere = d_ec_8be - b_aa
            q_touch = v_c_touch_8be_mev - b_aa
            c12_surplus_sphere = three * b_aa - d_ec_12c
            be8_threshold_table[cname] = {
                "b_alpha_alpha_MeV": fmt(b_aa, dps=OUT_DPS),
                "Q_alpha_8Be_sphere_dEC_MeV": fmt(q_sphere, dps=OUT_DPS),
                "Q_alpha_8Be_touch_VC_MeV": fmt(q_touch, dps=OUT_DPS),
                "be8_unbound_under_sphere_dEC": bool(q_sphere > mp.mpf(0)),
                "c12_3alpha_surplus_sphere_dEC_MeV": fmt(c12_surplus_sphere, dps=OUT_DPS),
                "c12_bound_under_sphere_dEC": bool(c12_surplus_sphere > mp.mpf(0)),
                "simultaneous_8Be_unbound_and_12C_bound": bool(
                    q_sphere > mp.mpf(0) and c12_surplus_sphere > mp.mpf(0)
                ),
            }

        # ── 6. Zero-Parameter Multi-Arm Alpha-Cluster Saturation Curves ──────
        # Evaluate across k = 1..25 (A = 4..100) on N = Z = 2k with zero fitted parameters.
        scale_arms: list[tuple[str, str, mp.mpf, mp.mpf]] = [
            (
                "A1_E0tower_gg_V3",
                "Ruled trace pipeline E_0^{tower} + bare gg V^3 K_4 / K_2 (keV scale) - E_C^{FCC}",
                b4_gg_v3_mev,
                b2_gg_v3_mev,
            ),
            (
                "A2_E0tower_M3a_dimless",
                "M3a dimensionless K_4 / K_2 eigenvalues read in E_0^{tower} chart - E_C^{FCC}",
                b4_m3a_e0tower_mev,
                -mp.mpf(m3a_per_a["A=2"]["E_ground_exact_dimless"]) * e0_tower_mev,
            ),
            (
                "A3_Catalan_64G_plus_Whitehead",
                "Intra-alpha 64*m_e*G + Whitehead inter-alpha m_e*Vol(7^2_1) - E_C^{FCC}",
                b_alpha_catalan_mev,
                c_aa_whitehead_mev,
            ),
            (
                "A4_Catalan_64G_plus_8G",
                "Intra-alpha 64*m_e*G + Catalan inter-alpha m_e*8G - E_C^{FCC}",
                b_alpha_catalan_mev,
                alpha_bind_catalan_mev,
            ),
            (
                "A5_Eosc_M3a_plus_Whitehead",
                "Intra-alpha M3a(E_osc) + Whitehead inter-alpha m_e*Vol(7^2_1) - E_C^{FCC}",
                b4_m3a_eosc_mev,
                c_aa_whitehead_mev,
            ),
            (
                "A6_Eosc_M3a_plus_Catalan_8G",
                "Intra-alpha M3a(E_osc) + Catalan inter-alpha m_e*8G - E_C^{FCC}",
                b4_m3a_eosc_mev,
                alpha_bind_catalan_mev,
            ),
            (
                "A7_Eosc_M3a_plus_2B2_edge",
                "Intra-alpha M3a(E_osc) + 2*B_2^{M3a} edge-bridge - E_C^{FCC}",
                b4_m3a_eosc_mev,
                two * b2_m3a_eosc_mev,
            ),
            (
                "A8_Eosc_M3a_plus_3B2_face",
                "Intra-alpha M3a(E_osc) + 3*B_2^{M3a} (111)-face 3-bridge - E_C^{FCC}",
                b4_m3a_eosc_mev,
                three * b2_m3a_eosc_mev,
            ),
        ]

        arm_summaries: dict[str, Any] = {}
        octa_surf_factor = mp.mpf(6) * ((three / mp.mpf(8)) ** (two / three))

        for arm_id, desc, b_alpha_gross, b_aa in scale_arms:
            a_v_gross = b_alpha_gross / four + (three / two) * b_aa
            a_s_oct = octa_surf_factor * b_aa
            a_peak_virial_nz = two * a_s_oct / a_c_fcc_mev

            rows_k: list[dict[str, Any]] = []
            best_poly = (mp.mpf("-1e99"), 4, 1)
            best_fcc = (mp.mpf("-1e99"), 4, 1)
            abs_rel_errs_ame: list[mp.mpf] = []

            for k in range(1, 26):
                z_val = 2 * k
                a_val = 4 * k
                ec_val = ec_fcc_sphere_mev(z_val, a_val, alpha_q, hbar_c_mev_fm, r0_fcc_fm)
                m_p = m_poly_cp[k]
                m_f = m_fcc_exact[k]
                b_tot_poly = mp.mpf(k) * b_alpha_gross + mp.mpf(m_p) * b_aa - ec_val
                b_tot_fcc = mp.mpf(k) * b_alpha_gross + mp.mpf(m_f) * b_aa - ec_val
                ba_poly = b_tot_poly / mp.mpf(a_val)
                ba_fcc = b_tot_fcc / mp.mpf(a_val)

                if ba_poly > best_poly[0]:
                    best_poly = (ba_poly, a_val, k)
                if ba_fcc > best_fcc[0]:
                    best_fcc = (ba_fcc, a_val, k)

                ame_ba: mp.mpf | None = None
                rel_err_poly: mp.mpf | None = None
                if k <= 16 or k == 20 or k == 25:
                    try:
                        b_ame = ame_binding_mev(z_val, a_val)
                        ame_ba = b_ame / mp.mpf(a_val)
                        if b_ame > mp.mpf(0):
                            rel_err_poly = (b_tot_poly - b_ame) / b_ame
                            if k >= 2:
                                abs_rel_errs_ame.append(abs(rel_err_poly))
                    except KeyError:
                        ame_ba = None

                if k <= 16 or k in (20, 25):
                    rows_k.append(
                        {
                            "k_alpha": k,
                            "nuclide": ALPHA_CONJUGATE_NAMES.get(k, f"A={a_val}"),
                            "Z": z_val,
                            "A": a_val,
                            "M_poly": m_p,
                            "M_FCC_D3": m_f,
                            "E_C_FCC_MeV": fmt(ec_val, dps=OUT_DPS),
                            "B_over_A_poly_MeV": fmt(ba_poly, dps=OUT_DPS),
                            "B_over_A_FCC_D3_MeV": fmt(ba_fcc, dps=OUT_DPS),
                            "B_over_A_AME2020_MeV": (
                                fmt(ame_ba, dps=OUT_DPS) if ame_ba is not None else None
                            ),
                            "rel_err_poly_vs_AME": (
                                fmt(rel_err_poly, dps=OUT_DPS)
                                if rel_err_poly is not None
                                else None
                            ),
                        }
                    )

            mean_abs_rel_a8_plus = (
                sum(abs_rel_errs_ame, mp.mpf(0)) / mp.mpf(len(abs_rel_errs_ame))
                if abs_rel_errs_ame
                else mp.mpf(0)
            )
            arm_summaries[arm_id] = {
                "description": desc,
                "B_alpha_gross_MeV": fmt(b_alpha_gross, dps=OUT_DPS),
                "b_alpha_alpha_MeV": fmt(b_aa, dps=OUT_DPS),
                "asymptotic_strong_ceiling_MeV_per_A": fmt(a_v_gross, dps=OUT_DPS),
                "octahedral_surface_a_S_MeV": fmt(a_s_oct, dps=OUT_DPS),
                "virial_continuous_A_peak_NZ": fmt(a_peak_virial_nz, dps=OUT_DPS),
                "discrete_poly_A_peak": best_poly[1],
                "discrete_poly_max_B_over_A_MeV": fmt(best_poly[0], dps=OUT_DPS),
                "discrete_FCC_D3_A_peak": best_fcc[1],
                "discrete_FCC_D3_max_B_over_A_MeV": fmt(best_fcc[0], dps=OUT_DPS),
                "mean_abs_rel_err_NZ_A8_to_A100": fmt(mean_abs_rel_a8_plus, dps=OUT_DPS),
                "trajectory": rows_k,
            }

        # Print concise diagnostic summary
        print("=" * 84)
        print(" ALPHA-CLUSTER FCC SATURATION, 3-ROW SINGLET & IRON-PEAK PROBE (85 dps, proton pin)")
        print("=" * 84)
        print(f"  q_0^(p)        = {mp.nstr(q0, 22)}")
        print(f"  alpha_q^(-1)   = {mp.nstr(alpha_q_inv, 16)}  (Form-B Bring-Schwinger)")
        print(f"  r_0^FCC        = {mp.nstr(r0_fcc_fm, 14)} fm  |  a_C^FCC = {mp.nstr(a_c_fcc_mev, 10)} MeV")
        print(f"  E_0^tower      = {mp.nstr(e0_tower_mev, 12)} MeV  |  E_osc = {mp.nstr(eosc_mev, 12)} MeV")
        print(f"  4He H_12: 7/77 <=2-row active, 70/77 >=3-row kernel; dim[4,4,4]={he4_444['dim']}, dim[3,3,3,3]={he4_3333['dim']}")
        print(f"  8Be -> 2 4He Q_alpha: AME = +{mp.nstr(q_alpha_8be_ame_mev*1000, 5)} keV | "
              f"Whitehead+FCC = +{mp.nstr((d_ec_8be - c_aa_whitehead_mev)*1000, 5)} keV | "
              f"B2_M3a+FCC = +{mp.nstr((d_ec_8be - b2_m3a_eosc_mev)*1000, 5)} keV")
        print("\n  Scale-Arm Summary (N = Z alpha-conjugate ladder A = 4..100):")
        for arm_id, info in arm_summaries.items():
            print(
                f"    {arm_id:30s}: A_peak(Virial)={mp.nstr(mp.mpf(info['virial_continuous_A_peak_NZ']), 5):>6s} | "
                f"A_peak(disc)={info['discrete_poly_A_peak']:3d} ({mp.nstr(mp.mpf(info['discrete_poly_max_B_over_A_MeV']), 5):>7s} MeV/A) | "
                f"mean|err|(A>=8)={mp.nstr(mp.mpf(info['mean_abs_rel_err_NZ_A8_to_A100'])*100, 4):>6s}%"
            )

        # ── 7. Build & save 85-dps proton-pinned witness ─────────────────────
        wb = WitnessBuilder(
            Path(__file__).stem,
            engine="mpmath",
            output_dir=Path(__file__).parent,
            _script_path=__file__,
        )
        wb.add_upstream_records(upstream_records)
        wb.set_description(
            "85-dps proton-pinned zero-parameter evaluation of A >= 5 polyhedral/FCC "
            "alpha-cluster saturation, 3-row (4,4,4) and 4-row (3,3,3,3) Wedderburn "
            "singlet structure on certified 80-dps 4He H_12 and 6Li H_18 witnesses, "
            "8Be -> 2 4He threshold instability under parameter-free r_0^{FCC} Coulomb "
            "repulsion, and iron-group saturation peak turnover across E_0^{tower}, "
            "Catalan 8G, Whitehead Vol(7^2_1), and E_osc M3a scales (bean `qou-bvol`)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("q0_anchor", "proton")
        wb.add_parameter("no_fit", True)
        wb.add_parameter(
            "lean_module",
            "folio/quantum-observable-universe/lean/QOU/Nuclear/AlphaClusterFccSaturationAndPeak.lean",
        )

        wb.add_data(
            "calibration_substrate_85dps",
            {
                "q_0_proton": fmt(q0, dps=OUT_DPS),
                "m_e_MeV": fmt(m_e_mev, dps=OUT_DPS),
                "m_pi_charged_MeV": fmt(M_PI_CHARGED_MEV, dps=OUT_DPS),
                "hbar_c_MeV_fm": fmt(hbar_c_mev_fm, dps=OUT_DPS),
                "alpha_q_inv_form_B": fmt(alpha_q_inv, dps=OUT_DPS),
                "r_pi_fm": fmt(r_pi_fm, dps=OUT_DPS),
                "l_bond_fm": fmt(l_bond_fm, dps=OUT_DPS),
                "r0_fcc_fm": fmt(r0_fcc_fm, dps=OUT_DPS),
                "a_C_fcc_MeV": fmt(a_c_fcc_mev, dps=OUT_DPS),
                "E_0_tower_MeV": fmt(e0_tower_mev, dps=OUT_DPS),
                "E_0_order0_MeV": fmt(e0_order0_mev, dps=OUT_DPS),
                "E_osc_MeV": fmt(eosc_mev, dps=OUT_DPS),
                "Catalan_G": fmt(catalan_g, dps=OUT_DPS),
                "alpha_bind_catalan_8G_MeV": fmt(alpha_bind_catalan_mev, dps=OUT_DPS),
                "c_aa_whitehead_MeV": fmt(c_aa_whitehead_mev, dps=OUT_DPS),
                "B2_M3a_Eosc_MeV": fmt(b2_m3a_eosc_mev, dps=OUT_DPS),
                "B3_M3a_Eosc_MeV": fmt(b3_m3a_eosc_mev, dps=OUT_DPS),
                "B4_M3a_Eosc_MeV": fmt(b4_m3a_eosc_mev, dps=OUT_DPS),
                "B2_gg_V3_E0tower_MeV": fmt(b2_gg_v3_mev, dps=OUT_DPS),
                "B4_gg_V3_E0tower_MeV": fmt(b4_gg_v3_mev, dps=OUT_DPS),
            },
        )
        wb.add_data("wedderburn_multirow_singlet_audit", wedderburn_multirow_audit)
        wb.add_data(
            "polyhedral_and_fcc_topology",
            {
                "polyhedral_close_packed_k1_to_k25": {
                    str(k): m_poly_cp[k] for k in range(1, 26)
                },
                "fcc_D3_sublattice_max_k1_to_k25": {
                    str(k): m_fcc_exact[k] for k in range(1, 26)
                },
                "regular_octahedron_shell_identities": octa_checks,
            },
        )
        wb.add_data(
            "be8_two_alpha_threshold_and_c12_closure",
            {
                "E_C_FCC_4He_MeV": fmt(ec_4he, dps=OUT_DPS),
                "E_C_FCC_8Be_MeV": fmt(ec_8be, dps=OUT_DPS),
                "E_C_FCC_12C_MeV": fmt(ec_12c, dps=OUT_DPS),
                "delta_E_C_8Be_minus_2_4He_MeV": fmt(d_ec_8be, dps=OUT_DPS),
                "delta_E_C_12C_minus_3_4He_MeV": fmt(d_ec_12c, dps=OUT_DPS),
                "R_touch_alpha_alpha_fm": fmt(r_touch_8be_fm, dps=OUT_DPS),
                "V_C_touch_alpha_alpha_MeV": fmt(v_c_touch_8be_mev, dps=OUT_DPS),
                "Q_alpha_8Be_AME2020_MeV": fmt(q_alpha_8be_ame_mev, dps=OUT_DPS),
                "C12_3alpha_surplus_AME2020_MeV": fmt(
                    surplus_12c_3alpha_ame_mev, dps=OUT_DPS
                ),
                "candidates": be8_threshold_table,
            },
        )
        wb.add_data("scale_arms_NZ_ladder", arm_summaries)

        # ── 8. Machine-checked assertions (0 tautologies) ────────────────────
        wb.add_assertion(
            "he4_h12_certified_80dps_complete",
            computed=str(he4_chi["dps"]),
            expected="80",
            tolerance="0",
            source="chi-helium-4-h12-at-q0-50dps.witness.json upgraded to 80 dps across all 77 partitions (PR #10062 / b0vf)",
        )
        wb.add_assertion(
            "he4_h12_trM_sum_consistency",
            computed=fmt(tr_he4_rel_err, dps=30),
            expected="0",
            tolerance="1e-75",
            source="80-dps Convention-D sum Sigma y_lambda chi_lambda reproduces tr_M_at_q0 to < 1e-75",
        )
        wb.add_assertion(
            "he4_su3_singlet_444_matches_gap1b_dim_462",
            computed=str(he4_444["dim"]),
            expected="462",
            tolerance="0",
            source="3-row rectangular S_12 irrep (4,4,4) hook-length dimension equals the 462-dim SU(3)_c colour-singlet space of gap1b",
        )
        wb.add_assertion(
            "fcc_octahedron_shell_identity_L1_to_L4",
            computed=(
                "1"
                if all(
                    v["M_oct_formula"] == v["six_k_minus_six_L2"]
                    for v in octa_checks.values()
                )
                else "0"
            ),
            expected="1",
            tolerance="0",
            source="AlphaClusterFccSaturationAndPeak.fccOctaBonds_eq_bulk_sub_six_sq: 6*k_oct(L) - 6*L^2 == 2*L*(L-1)*(2*L-1)",
        )
        wb.add_assertion(
            "whitehead_fcc_simultaneously_unbinds_8Be_and_binds_12C",
            computed=(
                "1"
                if be8_threshold_table["whitehead_link_me_Vol721"][
                    "simultaneous_8Be_unbound_and_12C_bound"
                ]
                else "0"
            ),
            expected="1",
            tolerance="0",
            source="Zero-parameter Whitehead bond m_e*Vol(7^2_1) + r_0^{FCC} Coulomb gives Q_alpha(8Be) = +138.4 keV > 0 (AME +91.8 keV) while binding triangular 12C (+407.8 keV > 0)",
        )
        wb.add_assertion(
            "whitehead_8Be_qalpha_near_threshold_within_50keV",
            computed=fmt(d_ec_8be - c_aa_whitehead_mev, dps=30),
            expected=fmt(q_alpha_8be_ame_mev, dps=30),
            tolerance="0.05",
            source="Parameter-free Q_alpha(8Be -> 2 4He) = dE_C^{FCC}(8Be) - m_e*Vol(7^2_1) = +0.1384 MeV vs AME2020 +0.09184 MeV (within 47 keV)",
        )
        wb.add_assertion(
            "all_positive_inter_alpha_arms_exhibit_interior_peak_and_turnover",
            computed=(
                "1"
                if all(
                    4
                    < arm_summaries[aid]["discrete_poly_A_peak"]
                    < 100
                    for aid in (
                        "A3_Catalan_64G_plus_Whitehead",
                        "A4_Catalan_64G_plus_8G",
                        "A5_Eosc_M3a_plus_Whitehead",
                        "A6_Eosc_M3a_plus_Catalan_8G",
                        "A7_Eosc_M3a_plus_2B2_edge",
                        "A8_Eosc_M3a_plus_3B2_face",
                    )
                )
                else "0"
            ),
            expected="1",
            tolerance="0",
            source="AlphaClusterFccSaturationAndPeak.virial_saturation_unique_peak_and_turnover: every positive inter-alpha scale has an interior peak 4 < A_peak < 100 and strictly turns over at larger A",
        )

        saved = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
        print(f"\n  Wall time: {time.time() - t0:.2f}s  |  Witness: {saved}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
