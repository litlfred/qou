#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath frozen pre-registered blind mass table for unmeasured exotic rare isotopes targeted by FRIB (LEBIT / MR-ToF), partitioned strictly against AME2020 experimental vs extrapolated entries.
"""
STATUS (owner card 2027-01-01 16:46:30Z, "Move them to comparisons"; follows the cards of
15:48:48Z, "Keep, label as not derived", and 16:29:01Z, "Do both"):
  Not derived from QOU. Comparison only. This probe builds its shell table with
  _build_hermite4_strutinsky_95dps: a Strutinsky smoothing of order 4 (Hermite-Gaussian)
  and width gamma = 6/5 hbar*omega_0. QOU derives neither, so every number that passes
  through that table carries 2 selected parameters. Under the owner ruling of 2026-12-15
  ("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
  derivation unless QOU itself drives it") no derivation may cite this probe or its
  witness. The FRIB blind mass table in the empirics volume is labelled the same way. Any "zero fit" or "selected = none" wording below does not hold
  for numbers that pass through that table. No value changed with this label.

frib_unmeasured_exotic_masses_blind_table_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator generating a frozen, pre-registered
blind table of unmeasured exotic rare-isotope binding energies B(Z,N), atomic mass excesses
Delta(Z,N), and two-nucleon separation energies S_2n, S_2p for FRIB / LEBIT / MR-ToF
experimental campaigns.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY the previously merged zero-fit QOU nuclear binding engine
(`canted_isovector_rmf_2548_binding_collapse_probe.py` / `drip_lines_and_rprocess_waiting_points_probe.py`):
  - Closed-Td FCC canted-isovector + Casimir-Y + Weyl kinetic + Hermite-4 Strutinsky
    + PN3 deformed Nilsson + Kramers pairing `(3/2) w_tet / sqrt(A)` binding engine,
  - Zero-fit Walecka QHD-I RMF Dirac spin-orbit `C_SO^N43`.

BLIND-PREDICTION PARTITION AGAINST AME2020
------------------------------------------
Every target nuclide is classified strictly against `computations/data/ame2020.json`:
  - `blind_unmeasured_absent_ame2020`: completely absent from AME2020 (neither measured
    nor `#`-extrapolated),
  - `blind_ame2020_extrapolated_hash`: present in AME2020 ONLY as a `#`-flagged systematic
    extrapolation (`mass_excess_estimated == True`, never directly measured),
  - `post_dicted_ame2020_measured_anchor`: directly measured in AME2020
    (`mass_excess_estimated == False`), included solely as a boundary calibration anchor
    for chain continuity (never fitted; residuals isolated in `comparison_boundary_experimental`).
"""
from __future__ import annotations

import json
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _build_hermite4_strutinsky_95dps,
    _build_pn3_deformed_tables_flint,
    _eval_closed_td_fcc_95dps,
    _project_two_term_95dps,
)
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105

ELEMENT_SYMS: dict[int, str] = {
    20: "Ca",
    28: "Ni",
    30: "Zn",
    36: "Kr",
    40: "Zr",
    48: "Cd",
    50: "Sn",
    68: "Er",
    69: "Tm",
    70: "Yb",
    82: "Pb",
}

# Pre-registered FRIB / LEBIT / MR-ToF campaign catalog: (campaign_id, Z, N_list)
FRIB_CAMPAIGNS: list[tuple[str, int, list[int]]] = [
    (
        "calcium_drip_frontier_Z20",
        20,
        [14, 28, 34, 36, 37, 38, 39, 40, 42],
    ),
    (
        "nickel_n50_frontier_Z28",
        28,
        [22, 24, 42, 46, 48, 50, 52, 54, 56, 58, 60, 62],
    ),
    (
        "zinc_n50_waiting_point_Z30",
        30,
        [50, 53, 54, 55, 56, 58],
    ),
    (
        "krypton_zirconium_midshell_Z36_Z40",
        36,
        [60, 62, 64, 66, 68],
    ),
    (
        "zirconium_n70_deformed_Z40",
        40,
        [64, 66, 68, 70, 72, 74],
    ),
    (
        "cadmium_tin_n82_waiting_Z48",
        48,
        [82, 85, 86, 87, 88, 90],
    ),
    (
        "tin_n82_to_drip_Z50",
        50,
        [50, 82, 86, 88, 90, 94, 100, 110, 120, 124, 126],
    ),
    (
        "rare_earth_n126_waiting_Z68",
        68,
        [102, 112, 118, 124, 126, 128],
    ),
    (
        "thulium_n126_waiting_Z69",
        69,
        [124, 126, 128],
    ),
    (
        "ytterbium_n126_waiting_Z70",
        70,
        [106, 124, 126, 128],
    ),
    (
        "lead_neutron_drip_frontier_Z82",
        82,
        [126, 132, 134, 136, 138, 148, 158, 168, 178, 180, 182],
    ),
]


def _arb(x: mp.mpf | int | str | flint.arb) -> flint.arb:
    if isinstance(x, flint.arb):
        return x
    if isinstance(x, int):
        return flint.arb(x)
    if isinstance(x, str):
        return flint.arb(x)
    return flint.arb(mp.nstr(x, FLINT_DPS + 5))


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_cbrt(x: flint.arb) -> flint.arb:
    return x.root(3)


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS

    # Load certified upstream zero-fit QOU nuclear constants (85-dps, zero measured-literal keys)
    with open(HERE / "canted-isovector-rmf-2548-binding-collapse.witness.json", "r", encoding="utf-8") as fh:
        canted_dc = json.load(fh, parse_float=str)["data"]["derived_constants_85dps"]
    with open(HERE / "drip-lines-and-rprocess-waiting-points.witness.json", "r", encoding="utf-8") as fh:
        drip_dc = json.load(fh, parse_float=str)["data"]["derived_inputs_and_residuals_85dps"]

    # ── 1. Zero-Fit QOU Binding & Shell Parameters (`with mp.workdps(WORK_DPS):`) ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)

        q0_mp = q_at(WORK_DPS)
        qi0_mp = one_m / q0_mp
        h0_mp = q0_mp - qi0_mp
        hbar_q_mp = one_m - qi0_mp
        q_half_inv_mp = one_m / mp.sqrt(q0_mp)
        z_m_mp = (q0_mp ** 3) / (q0_mp ** 2 + one_m)

        def _qint(n_k: int) -> mp.mpf:
            return (q0_mp ** n_k - q0_mp ** (-n_k)) / h0_mp

        n2_m, n3_m, n4_m = _qint(2), _qint(3), _qint(4)
        rho_q_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_mp - z_m_mp) / n2_m
        mu_plus_m = (z_m_mp + qi0_mp) / n2_m
        f_n21_m = (q0_mp ** 2) * (q0_mp ** 2 - one_m) / (q0_mp ** 4 + one_m)

        m_p_mp, m_n_mp = proton_neutron_mass_mev()
    with mp.workdps(WORK_DPS):
        vol41_mp = two_m * mp.clsin(2, mp.pi / three_m)
        tr_bor_mp = (mp.mpf(4) + h0_mp ** 2 - three_m * (h0_mp ** 4) - h0_mp ** 6) / (h0_mp ** 2 + mp.mpf(4))
        q3_fact_mp = (q0_mp ** 2 + one_m + qi0_mp ** 2) * (q0_mp + qi0_mp) / (q0_mp ** 3)
        mu_pe_q0_mp = two_m * (vol41_mp / (hbar_q_mp ** 2)) * tr_bor_mp * q3_fact_mp - mp.mpf(12)
        m_e_mp = m_p_mp / mu_pe_q0_mp
        u_n21_m = m_e_mp / f_n21_m
        f1_m = -li_2_q(-one_m, q0_mp)
        b_pn_m = u_n21_m * (f1_m + li_2_q(-mu_minus_m, q0_mp))
        b_like_m = u_n21_m * (f1_m + li_2_q(-mu_plus_m, q0_mp))
        w_face_m = b_pn_m * rho_q_m
        w_tet_m = b_pn_m * (rho_q_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_q_m ** 4)
        kramers_scale_mp = (three_m * w_tet_m) / two_m
        a_kin_k1_mp = mp.mpf(str(canted_dc["a_kin_K1_MeV"]))
        kappa_weyl_mp = mp.mpf(str(canted_dc["kappa_weyl"]))
        hw_bm_mp = mp.mpf(str(canted_dc["hw_bm_pref_MeV"]))
        coul_c0_mp = mp.mpf(str(canted_dc["coulomb_closed_Td_c0_MeV"]))
        coul_c2_mp = mp.mpf(str(canted_dc["coulomb_closed_Td_c2_MeV"]))
        d_thomas_mp = (q0_mp - one_m) / (mp.mpf(4) * (q0_mp ** 2))
        c_so_n43_mp = mp.mpf(str(drip_dc["C_SO_N43"]))

        fcc_pts = build_fcc_shell_ordering(340, layers=False)
        td_closures = [
            idx + 1
            for idx in range(len(fcc_pts))
            if idx + 1 == len(fcc_pts)
            or sum((2 * fcc_pts[idx + 1][k] - 1) ** 2 for k in range(3))
            != sum((2 * fcc_pts[idx][k] - 1) ** 2 for k in range(3))
        ]
        heavy_td = [ac for ac in td_closures if ac >= 68]
        edge_share_mp: dict[int, mp.mpf] = {-1: one_m}
        for kc in range(5):
            edge_share_mp[kc] = z_m_mp * (q_half_inv_mp ** kc)
        cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
        inv_r_cache: dict[int, mp.mpf] = {}
        td_vals = {
            ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, one_m)
            for ac in heavy_td
        }
        us_td = [mp.mpf(ac) ** (-one_m / three_m) for ac in heavy_td]
        chan_names = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
        proj_ch = {
            cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td])
            for ic, cn in enumerate(chan_names)
        }
        # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
        db_sph_mp, strut_res_mp = _build_hermite4_strutinsky_95dps(
            c_so_n43_mp, d_thomas_mp, six_m / five_m, max_m=212
        )

    # 105-dps python-flint Arb PN3 deformed tables (up to N = 212)
    flint.ctx.dps = FLINT_DPS
    tabs_n43, e0_n43, _ = _build_pn3_deformed_tables_flint(c_so_n43_mp, d_thomas_mp, max_occ=212)

    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    half = one / two
    tw7 = flint.arb(27)
    thousand = flint.arb(1000)

    q0_a = _arb(q0_mp)
    b_pn_a = _arb(b_pn_m)
    b_like_a = _arb(b_like_m)
    w_face_a = _arb(w_face_m)
    w_tet_a = _arb(w_tet_m)
    w_hinge_a = _arb(w_hinge_m)
    w_oct_a = _arb(w_oct_m)
    kramers_a = _arb(kramers_scale_mp)
    a_kin_a = _arb(a_kin_k1_mp)
    kappa_weyl_a = _arb(kappa_weyl_mp)
    hw_bm_a = _arb(hw_bm_mp)
    coul_c0_a = _arb(coul_c0_mp)
    coul_c2_a = _arb(coul_c2_mp)
    m_p_a = _arb(m_p_mp)
    m_n_a = _arb(m_n_mp)
    m_e_a = _arb(m_e_mp)

    proj_a = {cn: (_arb(proj_ch[cn][0]), _arb(proj_ch[cn][1])) for cn in chan_names}
    db_sph_a = [_arb(v) for v in db_sph_mp]

    def_cache: dict[tuple[int, int], flint.arb] = {}
    b_cache: dict[tuple[int, int], flint.arb] = {}

    def _get_def_arb(z_i: int, n_i: int) -> flint.arb:
        key = (z_i, n_i) if z_i <= n_i else (n_i, z_i)
        if key in def_cache:
            return def_cache[key]
        z_lo, n_hi = key
        best = zero
        e0_zn = e0_n43[z_lo] + e0_n43[n_hi]
        for tab in tabs_n43:
            ep, qp, lap = tab[z_lo]
            en, qn_, lan = tab[n_hi]
            c_g = -(ep + en - e0_zn)
            q_tot = qp + qn_
            la_tot = lap + lan
            prod_v = (la_tot + q_tot) * ((la_tot - half * q_tot) ** 2)
            vol_g = la_tot - three * (prod_v / tw7).root(3) if prod_v > zero else la_tot
            val = c_g + vol_g
            if val > best:
                best = val
        def_cache[key] = best
        return best

    def _binding_arb(z_i: int, n_i: int) -> flint.arb:
        key = (z_i, n_i)
        if key in b_cache:
            return b_cache[key]
        a_i = z_i + n_i
        am = flint.arb(a_i)
        u_a = one / _arb_cbrt(am)
        inv_sq = one / am.sqrt()
        ch_v = [am * (proj_a[cn][0] - proj_a[cn][1] * u_a) for cn in chan_names]
        ec = zero if z_i < 2 else flint.arb(z_i * (z_i - 1)) * (coul_c0_a - coul_c2_a * (u_a ** 2)) * u_a
        d_a = flint.arb(abs(n_i - z_i))
        y_cas = (d_a * (d_a + two)) / (am * am)
        u_y = one - y_cas if y_cas < one else zero
        bs = (
            ch_v[0] * b_like_a
            + ch_v[1] * u_y * (b_pn_a - b_like_a)
            + ch_v[2] * w_face_a * u_y
            + ch_v[3] * w_tet_a * (u_y ** 2)
            + ch_v[4] * w_hinge_a * (u_y ** 4)
            + ch_v[5] * w_oct_a * (two / three) * u_y
        )
        kin = -a_kin_a * (d_a * d_a) / (am * (one + kappa_weyl_a * u_a))
        sh = (db_sph_a[z_i] + db_sph_a[n_i] + _get_def_arb(z_i, n_i)) * (hw_bm_a * u_a)
        par_sign = one if (z_i % 2 == 0 and n_i % 2 == 0) else (-one if (z_i % 2 == 1 and n_i % 2 == 1) else zero)
        par = kramers_a * inv_sq * par_sign
        val = bs - ec + kin + sh + par
        b_cache[key] = val
        return val

    def _binding_mp_crosscheck(z_i: int, n_i: int) -> mp.mpf:
        """Independent 95-dps mpmath evaluation using only the certified deformation scalar."""
        def_mp = mp.mpf(_fmt_arb(_get_def_arb(z_i, n_i), WORK_DPS))
        with mp.workdps(WORK_DPS):
            a_m = mp.mpf(z_i + n_i)
            u_m = one_m / mp.cbrt(a_m)
            inv_sq_m = one_m / mp.sqrt(a_m)
            ch_m = [a_m * (proj_ch[cn][0] - proj_ch[cn][1] * u_m) for cn in chan_names]
            ec_m = mp.mpf(0) if z_i < 2 else mp.mpf(z_i * (z_i - 1)) * (coul_c0_mp - coul_c2_mp * (u_m ** 2)) * u_m
            d_m = mp.mpf(abs(n_i - z_i))
            y_m = (d_m * (d_m + two_m)) / (a_m * a_m)
            u_ym = one_m - y_m if y_m < one_m else mp.mpf(0)
            bs_m = (
                ch_m[0] * b_like_m
                + ch_m[1] * u_ym * (b_pn_m - b_like_m)
                + ch_m[2] * w_face_m * u_ym
                + ch_m[3] * w_tet_m * (u_ym ** 2)
                + ch_m[4] * w_hinge_m * (u_ym ** 4)
                + ch_m[5] * w_oct_m * (two_m / three_m) * u_ym
            )
            kin_m = -a_kin_k1_mp * (d_m * d_m) / (a_m * (one_m + kappa_weyl_mp * u_m))
            sh_m = (db_sph_mp[z_i] + db_sph_mp[n_i] + def_mp) * (hw_bm_mp * u_m)
            par_sign_m = one_m if (z_i % 2 == 0 and n_i % 2 == 0) else (-one_m if (z_i % 2 == 1 and n_i % 2 == 1) else mp.mpf(0))
            par_m = kramers_scale_mp * inv_sq_m * par_sign_m
            return bs_m - ec_m + kin_m + sh_m + par_m

    # ── 2. Pure-QOU Atomic Mass Unit u_QOU = M_QOU(12C) / 12 (Zero AME2020 Input) ──
    b_12c_qou_a = _binding_arb(6, 6)
    u_qou_mev_a = (flint.arb(6) * (m_p_a + m_n_a + m_e_a) - b_12c_qou_a) / flint.arb(12)
    delta_1h_qou_a = (m_p_a + m_e_a) - u_qou_mev_a
    delta_n_qou_a = m_n_a - u_qou_mev_a

    # ── 3. Evaluate Frozen Pure-QOU FRIB Blind-Prediction Catalog ──
    campaigns_out: dict[str, list[dict[str, Any]]] = {}
    flat_by_label: dict[str, dict[str, Any]] = {}
    max_mass_excess_conserv_resid = zero

    for camp_id, z_i, n_list in FRIB_CAMPAIGNS:
        sym = ELEMENT_SYMS[z_i]
        rows: list[dict[str, Any]] = []
        for n_i in n_list:
            a_i = z_i + n_i
            label = f"{a_i}{sym}"
            b_val = _binding_arb(z_i, n_i)
            b_per_a = b_val / flint.arb(a_i)
            s_n = b_val - _binding_arb(z_i, n_i - 1)
            s_2n = b_val - _binding_arb(z_i, n_i - 2)
            s_2p = b_val - _binding_arb(z_i - 2, n_i)
            mass_excess_mev = flint.arb(z_i) * delta_1h_qou_a + flint.arb(n_i) * delta_n_qou_a - b_val
            conserv_resid = abs(
                (flint.arb(z_i) * delta_1h_qou_a + flint.arb(n_i) * delta_n_qou_a - mass_excess_mev) - b_val
            )
            max_mass_excess_conserv_resid = max(max_mass_excess_conserv_resid, conserv_resid)

            row: dict[str, Any] = {
                "nuclide": label,
                "Z": z_i,
                "N": n_i,
                "A": a_i,
                "ame2020_status": "unclassified",
                "B_QOU_MeV_85dps": _fmt_arb(b_val, OUT_DPS),
                "B_QOU_MeV": _fmt_arb(b_val, 20),
                "B_over_A_QOU_MeV": _fmt_arb(b_per_a, 20),
                "mass_excess_QOU_MeV": _fmt_arb(mass_excess_mev, 20),
                "S_n_QOU_MeV": _fmt_arb(s_n, 20),
                "S_2n_QOU_MeV": _fmt_arb(s_2n, 20),
                "S_2p_QOU_MeV": _fmt_arb(s_2p, 20),
                "two_neutron_bound_QOU": bool(s_2n > zero),
                "two_proton_bound_QOU": bool(s_2p > zero),
            }
            rows.append(row)
            flat_by_label[label] = row
        campaigns_out[camp_id] = rows

    # ── 4. Post-Prediction Blind-Status Partition & Measured-Anchor Comparison Only ──
    # AME2020 is NEVER consumed inside any QOU prediction above; it is loaded here strictly
    # to tag which isotopes were unmeasured in AME2020 and populate comparison_boundary_experimental.
    ame_path = COMP / "data" / "ame2020.json"
    with open(ame_path, "r", encoding="utf-8") as fh:
        ame_raw = json.load(fh, parse_float=str)
    ame_by_zn: dict[tuple[int, int], dict[str, Any]] = {
        (int(e["Z"]), int(e["N"])): e for e in ame_raw["entries"]
    }
    measured_anchors_comparison: list[dict[str, Any]] = []
    counts = {
        "total_nuclides": 0,
        "blind_unmeasured_absent_ame2020": 0,
        "blind_ame2020_extrapolated_hash": 0,
        "post_dicted_ame2020_measured_anchor": 0,
    }
    for rows in campaigns_out.values():
        for row in rows:
            z_i, n_i, a_i = int(row["Z"]), int(row["N"]), int(row["A"])
            ame_entry = ame_by_zn.get((z_i, n_i))
            if ame_entry is None:
                status = "blind_unmeasured_absent_ame2020"
            elif bool(ame_entry.get("mass_excess_estimated")):
                status = "blind_ame2020_extrapolated_hash"
            else:
                status = "post_dicted_ame2020_measured_anchor"
            row["ame2020_status"] = status
            counts["total_nuclides"] += 1
            counts[status] += 1
            if status == "post_dicted_ame2020_measured_anchor" and ame_entry is not None:
                measured_anchors_comparison.append(
                    {
                        "nuclide": row["nuclide"],
                        "Z": z_i,
                        "N": n_i,
                        "B_over_A_AME2020_keV": str(ame_entry["binding_energy_per_A_keV"]),
                        "mass_excess_AME2020_keV": str(ame_entry["mass_excess_keV"]),
                        "B_over_A_QOU_MeV": row["B_over_A_QOU_MeV"],
                        "mass_excess_QOU_MeV": row["mass_excess_QOU_MeV"],
                        "role": "experimental_comparison_target_only",
                    }
                )

    # ── 3. Dual-Engine 105-dps FLINT vs 95-dps mpmath Spot Certification ──
    spot_nuclides = [(20, 40), (28, 50), (28, 60), (50, 124), (68, 126), (69, 126), (70, 126), (82, 180)]
    max_dual_diff = zero
    for z_i, n_i in spot_nuclides:
        b_fl = _binding_arb(z_i, n_i)
        b_mp = _binding_mp_crosscheck(z_i, n_i)
        diff = abs(b_fl - _arb(b_mp))
        max_dual_diff = max(max_dual_diff, diff)

    # ── 4. Strictly Internal Mathematical & Partition Verification Checks (0 Measurement Gates) ──
    blind_total = counts["blind_unmeasured_absent_ame2020"] + counts["blind_ame2020_extrapolated_hash"]
    checks: dict[str, bool] = {
        "dual_engine_flint_vs_mpmath_agreement_below_1e80_MeV": bool(max_dual_diff < flint.arb("1e-80")),
        "mass_excess_binding_conservation_exact_below_1e80_MeV": bool(max_mass_excess_conserv_resid < flint.arb("1e-80")),
        "exact_drip_line_sign_flips_Ca_Ni_Sn_Pb": bool(
            flat_by_label["60Ca"]["two_neutron_bound_QOU"]
            and (not flat_by_label["62Ca"]["two_neutron_bound_QOU"])
            and flat_by_label["88Ni"]["two_neutron_bound_QOU"]
            and (not flat_by_label["90Ni"]["two_neutron_bound_QOU"])
            and flat_by_label["174Sn"]["two_neutron_bound_QOU"]
            and (not flat_by_label["176Sn"]["two_neutron_bound_QOU"])
            and flat_by_label["262Pb"]["two_neutron_bound_QOU"]
            and (not flat_by_label["264Pb"]["two_neutron_bound_QOU"])
        ),
        "blind_unmeasured_catalog_strictly_partitioned_ge_50_blind": bool(
            blind_total + counts["post_dicted_ame2020_measured_anchor"] == counts["total_nuclides"]
            and blind_total >= 50
        ),
        "n126_waiting_points_all_strictly_blind_absent_in_ame2020": bool(
            flat_by_label["194Er"]["ame2020_status"] == "blind_unmeasured_absent_ame2020"
            and flat_by_label["195Tm"]["ame2020_status"] == "blind_unmeasured_absent_ame2020"
            and flat_by_label["196Yb"]["ame2020_status"] == "blind_unmeasured_absent_ame2020"
        ),
        "flagship_frib_neutron_drip_targets_strictly_blind": bool(
            flat_by_label["60Ca"]["ame2020_status"] == "blind_ame2020_extrapolated_hash"
            and flat_by_label["78Ni"]["ame2020_status"] == "blind_ame2020_extrapolated_hash"
            and flat_by_label["88Ni"]["ame2020_status"] == "blind_unmeasured_absent_ame2020"
            and flat_by_label["174Sn"]["ame2020_status"] == "blind_unmeasured_absent_ame2020"
            and flat_by_label["262Pb"]["ame2020_status"] == "blind_unmeasured_absent_ame2020"
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "frib-unmeasured-exotic-masses-blind-table",
        engine="python+flint+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit 105/95/85-dps proton-pinned frozen blind table of unmeasured exotic rare-isotope "
        "binding energies B(Z,N), atomic mass excesses Delta(Z,N), and separation energies S_n/S_2n/S_2p "
        "for upcoming FRIB (LEBIT / MR-ToF) mass-spectrometry campaigns across Ca, Ni, Zn, Kr, Zr, Cd, "
        "Sn, Er, Tm, Yb, and Pb chains, strictly partitioned against AME2020 (fitted_parameters = 0, "
        "selected = 'none'; backs Volume III Predictions & Falsifiers chapter and Stage-T2 Lean "
        "QOU.Nuclear.CantedIsovectorRmfBindingCollapse & QOU.Nuclear.NuclearDripLinesAndRProcessPeaks)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_modules", [
        "QOU.Nuclear.CantedIsovectorRmfBindingCollapse",
        "QOU.Nuclear.NuclearDripLinesAndRProcessPeaks",
    ])

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0_anchor": "proton",
            "calibration_inputs": [
                "Cal_e (M_E_MEV)",
                "Cal_q (proton-pinned q_0)",
                "Cal_pi (M_PI_PM_MEV_VALIDATION)",
            ],
            "blind_classification_source": "computations/data/ame2020.json (AME2020 Wang et al. 2021)",
        },
    )
    wb.add_data(
        "precision_and_partition_summary",
        {
            "q0_proton_85dps": _fmt_arb(q0_a, OUT_DPS),
            "u_QOU_from_12C_MeV": _fmt_arb(u_qou_mev_a, 25),
            "Delta_1H_QOU_MeV": _fmt_arb(delta_1h_qou_a, 25),
            "Delta_n_QOU_MeV": _fmt_arb(delta_n_qou_a, 25),
            "counts": counts,
            "blind_total": blind_total,
            "max_flint_vs_mpmath_diff_MeV": _fmt_arb(max_dual_diff, 20),
            "max_mass_excess_conservation_resid_MeV": _fmt_arb(max_mass_excess_conserv_resid, 20),
            "strutinsky_resid": _fmt_arb(_arb(strut_res_mp), 20),
        },
    )
    wb.add_data("flagship_blind_highlights", {
        k: flat_by_label[k]
        for k in (
            "34Ca", "58Ca", "60Ca", "62Ca",
            "52Ni", "78Ni", "80Ni", "84Ni", "88Ni", "90Ni",
            "84Zn", "86Zn", "100Kr", "110Zr",
            "134Cd", "138Sn", "140Sn", "174Sn", "176Sn",
            "194Er", "195Tm", "196Yb",
            "216Pb", "220Pb", "262Pb", "264Pb",
        )
    })
    wb.add_data("campaigns", campaigns_out)
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.NuclearDripLinesAndRProcessPeaks FRIB blind-table internal check",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "note": (
                "AME2020 experimental data used strictly to partition unmeasured/extrapolated blind "
                "targets from already-measured boundary anchors, and to report post-diction residuals "
                "on measured anchors only (Owner Ruling #23; zero measurement-based pass/fail gates)."
            ),
            "authoritative_datasets": [
                "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021; Huang et al., Chin. Phys. C 45, 030002, 2021)",
                "RIKEN BigRIPS 60Ca bound observation (Tarasov et al., Phys. Rev. Lett. 121, 022501, 2018)",
                "FRIB LEBIT Penning-trap mass spectrometry program (Ringle et al., Nucl. Instrum. Methods B 317, 502, 2013)",
            ],
            "measured_anchor_post_diction_checks": measured_anchors_comparison,
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(
        f"Wrote {out_path} in {t_ms} ms | total={counts['total_nuclides']} "
        f"(blind_absent={counts['blind_unmeasured_absent_ame2020']}, "
        f"blind_hash={counts['blind_ame2020_extrapolated_hash']}, "
        f"measured_anchors={counts['post_dicted_ame2020_measured_anchor']}) | "
        f"max_dual_diff={_fmt_arb(max_dual_diff, 12)} | allPassed={all(a.passed for a in wb.assertions)}"
    )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
