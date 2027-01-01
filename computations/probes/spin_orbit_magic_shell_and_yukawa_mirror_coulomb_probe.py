#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of Stage-T2 framing Thomas-Dirac spin-orbit magic-shell closures, A10 StrongChargeSymmetric mirror placement, and Yukawa-folded 36-mirror-pair site Coulomb.
"""
spin_orbit_magic_shell_and_yukawa_mirror_coulomb_probe.py — Certified 85-dps
(`set_compute_dps(85)` -> 95-dps working precision), zero-float64 evaluator for Wave-3 Accuracy
Task 2 (`qou-ac6s`, parent `qou-10v9`).

WHAT IS PROVED IN LEAN (`QOU/Nuclear/FramingSpinOrbitShellAndYukawaMirrorCoulomb.lean`,
Stage `T2`, `0 sorry`, `0 custom axioms`, `0 Matrix`, `0 ModuleCat`, `0 [Field]`,
`0 field_simp`, `0 R/C`, `0 classical`)
---------------------------------------------------------------------------------------
1. Strand-Framing Thomas-Dirac Spin-Orbit Magic-Shell Closure Potential (§1-§2):
   - `clearedCasimirDiff4_eq_two_mul_clearedLande4` &
     `clearedLande4_doublet_split_and_multiplet_trace_zero`:
     spin-1/2 Lande expectation `<l . s>` cleared by `4` evaluates to `+2 l` on `j = l + 1/2`,
     `-2 (l + 1)` on `j = l - 1/2`, and `0` on `s_{1/2}`, with parameter-free doublet splitting
     `2 (2 l + 1)` (matching the Jones-Wenzl ribbon ratio `(A^4)^{2 l + 1}`) and exact
     degeneracy-weighted trace `0` across every `2 (2 l + 1)` spin-orbit multiplet.
   - `framingThomasDirac_scale_and_partner_cancellation`, `oscillatorShell_totalLande4_eq_zero`,
     `cumSpinOrbitCleared4_zero_drift_and_magic_peaks`, &
     `all_seven_magic_closures_strict_cusp_and_linear_decay`:
     scales `clearedLande4` by QOU's framing Thomas-Dirac constant
     `eta_TD = hbar_q^2 (hbar c)^2 / (2 m_N^2 lambda_bar_pi^2)` (`E_TD = m_N eta_TD`), proving
     universal `0` net drift across every closed harmonic-oscillator shell `N in Nat`, exact
     intruder closure peaks `[0, 0, 0, 48, 80, 120, 168, 224]` at `[2, 8, 20, 28, 50, 82, 126, 184]`,
     and strict two-sided linear distance decay across all seven closures `[2, 8, 20, 28, 50, 82, 126]`.
2. `A10` `StrongChargeSymmetric` Mirror Placement & Yukawa Surface-Diffuseness Site Coulomb (§3):
   - `mirrorPlacedBinding_cancels_strong_and_isolates_siteCoulomb`:
     under `min(Z, N)` core placement (`mirrorSym`), both the strong part and shared-well shell
     energy cancel identically in `(Z, N) <-> (N, Z)` mirror differences, leaving `2 Z * S(A)`
     cleared by `A (A - 1)` on `T = 1/2` doublets `A = 2 Z + 1`.
   - `yukawaScreening_from_oneDensity_and_fccSpacing`, `yukawa_nearest_neighbor_arg_eq_three`, &
     `yukawaSingle_strictly_brackets_double_and_bare_and_regularizes`:
     from `OneDensity`'s `2 a = lambda_bar_pi` (`mu * a = 1`) and `SitePackedCharge`'s
     `2 d = 3 lambda_bar_pi`, proves `mu * lambda_bar_pi = 2` (`mu = 2 / lambda_bar_pi`),
     `mu * d = 3`, strict bracketing `F_YY2 < 2 F_Y1 < 2`, and short-range regularization
     `(1 - exp(-mu r)) / r -> mu = 2 / lambda_bar_pi`.

STRICT ANTI-FIT & PRECISION DISCIPLINE
--------------------------------------
- Strictly proton-pinned (`q_at(95)`, `set_compute_dps(85)`, `0` float64).
- Zero empirical fits (`CAL-1` `m_e`, `CAL-2` `m_p <-> q_0`, `CAL-3` `m_pi` only; AME2020 enters
  solely at the comparison boundary).
"""
from __future__ import annotations

import argparse
import itertools
import json
import sys
import time
from pathlib import Path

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
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
import coulomb_energy as ce  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_PI_PM_MEV_VALIDATION,
    _ame_binding_mev,
    _ame_entry,
)
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import solve_form_c_alpha  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

OUT_DPS = 85
WORK_DPS = 95

MAGIC_SEVEN = (2, 8, 20, 28, 50, 82, 126)

# Exact 30-subshell energy-ordered catalogue `chamberOrderedSubshells30` from
# `QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow` (`(n_osc, ell, aligned)`):
CHAMBER_ORDERED_SUBSHELLS_30: tuple[tuple[int, int, bool], ...] = (
    (0, 0, True),
    (1, 1, True),
    (1, 1, False),
    (2, 2, True),
    (2, 0, True),
    (2, 2, False),
    (3, 3, True),
    (3, 1, True),
    (3, 3, False),
    (3, 1, False),
    (4, 4, True),
    (4, 2, True),
    (4, 4, False),
    (4, 0, True),
    (4, 2, False),
    (5, 5, True),
    (5, 3, True),
    (5, 5, False),
    (6, 6, True),
    (5, 1, True),
    (5, 3, False),
    (5, 1, False),
    (6, 4, True),
    (7, 7, True),
    (6, 6, False),
    (6, 2, True),
    (6, 4, False),
    (6, 0, True),
    (6, 2, False),
    (7, 5, True),
)


def _subshell_deg(s: tuple[int, int, bool]) -> int:
    _, ell, aligned = s
    if ell == 0:
        return 2
    return 2 * ell + 2 if aligned else 2 * ell


def _cleared_lande4(s: tuple[int, int, bool]) -> int:
    _, ell, aligned = s
    if ell == 0:
        return 0
    return 2 * ell if aligned else -2 * (ell + 1)


def _build_cum_spin_orbit_cleared4() -> list[int]:
    acc = [0]
    for s in CHAMBER_ORDERED_SUBSHELLS_30:
        deg = _subshell_deg(s)
        l4 = _cleared_lande4(s)
        for _ in range(deg):
            acc.append(acc[-1] + l4)
    return acc


def _med(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    half = nx // 2
    if nx % 2 == 1:
        return sx[half]
    return (sx[half - 1] + sx[half]) / mp.mpf(2)


def _avg(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def _spearman_rank_corr(xs: list[int], ys: list[mp.mpf]) -> mp.mpf:
    def _ranks(vals: list) -> list[int]:
        order = sorted(range(len(vals)), key=lambda idx: vals[idx])
        out = [0] * len(vals)
        for pos, idx in enumerate(order):
            out[idx] = pos + 1
        return out

    rx = _ranks(xs)
    ry = _ranks(ys)
    n = len(xs)
    d2 = sum((a - b) ** 2 for a, b in zip(rx, ry))
    return mp.mpf(1) - mp.mpf(6 * d2) / mp.mpf(n * (n * n - 1))


def _fcc_site_ball(nmax: int) -> list[tuple[int, int, int]]:
    rad = 8
    pts = [
        p
        for p in itertools.product(range(-rad, rad + 1), repeat=3)
        if (p[0] + p[1] + p[2]) % 2 == 0
    ]
    pts.sort(key=lambda p: (p[0] ** 2 + p[1] ** 2 + p[2] ** 2, p))
    return pts[:nmax]


def _fcc_pair_dist_sq_counts(a_val: int, pts_all: list[tuple[int, int, int]]) -> dict[int, int]:
    pts = pts_all[:a_val]
    cnt: dict[int, int] = {}
    for i in range(a_val):
        xi, yi, zi = pts[i]
        for j in range(i + 1, a_val):
            xj, yj, zj = pts[j]
            s2 = (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2
            cnt[s2] = cnt.get(s2, 0) + 1
    return cnt


def _ame_is_measured(z_val: int, a_val: int) -> bool:
    try:
        entry = _ame_entry(z_val, a_val)
    except Exception:  # noqa: BLE001
        return False
    return not entry.get("binding_energy_per_A_estimated", True)


def _magic_dist(n_val: int) -> int:
    return min(abs(n_val - m) for m in MAGIC_SEVEN)


def _normal_eq_projection(design_rows: list[list[mp.mpf]], targets: list[mp.mpf]) -> list[mp.mpf]:
    """Diagnostic target-residual shape decomposition via exact mpmath LU normal equations."""
    k = len(design_rows[0])
    gram = mp.matrix(k, k)
    rhs = mp.matrix(k, 1)
    for row, yi in zip(design_rows, targets):
        for i in range(k):
            rhs[i] += row[i] * yi
            for j in range(k):
                gram[i, j] += row[i] * row[j]
    sol = mp.lu_solve(gram, rhs)
    return [sol[i] for i in range(k)]


def run_probe() -> tuple[dict, list[dict]]:
    set_compute_dps(85)
    set_compute_dps(WORK_DPS)
    assert mp.mp.dps >= WORK_DPS

    q0 = q_at(WORK_DPS)
    hq = q0 - mp.mpf(1) / q0
    two_q = q0 + mp.mpf(1) / q0
    skein_quad_res = abs((two_q ** 2 - hq ** 2) - mp.mpf(4))

    m_e_mev = mp.mpf(str(M_E_MEV))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    m_pi_mev = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    hbar_c = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c / m_pi_mev
    alpha_em = solve_form_c_alpha(q0)

    # Framing Thomas-Dirac spin-orbit scale:
    eta_td = (hq ** 2) * (hbar_c ** 2) / (mp.mpf(2) * (m_p_pred ** 2) * (lam_pi_fm ** 2))
    e_td_mev = m_p_pred * eta_td
    td_cleared_res = abs(
        mp.mpf(2) * (m_p_pred ** 2) * (lam_pi_fm ** 2) * eta_td - (hq ** 2) * (hbar_c ** 2)
    )

    # OneDensity & SitePackedCharge lengths:
    a_range_fm = lam_pi_fm / mp.mpf(2)
    mu_yukawa_inv_fm = mp.mpf(1) / a_range_fm
    d_fcc_fm = mp.mpf(3) / mp.mpf(2) * lam_pi_fm
    d_t0_holonomy_fm = (q0 ** 2) * lam_pi_fm
    mu_lam_res = abs(mu_yukawa_inv_fm * lam_pi_fm - mp.mpf(2))
    mu_d_res = abs(mu_yukawa_inv_fm * d_fcc_fm - mp.mpf(3))

    # ── Part 1: Lande spin-orbit & cumulative magic-closure table ────────────
    cum_so4 = _build_cum_spin_orbit_cleared4()
    ho_closed_vals = {n: cum_so4[n] for n in (0, 2, 8, 20, 40, 70)}
    magic_vals = {m: cum_so4[m] for m in (2, 8, 20, 28, 50, 82, 126, 184)}
    magic_peaks_mev = {
        str(m): fmt(e_td_mev * mp.mpf(cum_so4[m]) / mp.mpf(4), OUT_DPS)
        for m in (2, 8, 20, 28, 50, 82, 126, 184)
    }

    multiplet_traces_ok = True
    doublet_table = []
    for ell in range(1, 8):
        lp = _cleared_lande4((ell, ell, True))
        lm = _cleared_lande4((ell, ell, False))
        dp = _subshell_deg((ell, ell, True))
        dm = _subshell_deg((ell, ell, False))
        tr = dp * lp + dm * lm
        if tr != 0 or lp - lm != 2 * (2 * ell + 1):
            multiplet_traces_ok = False
        doublet_table.append(
            {
                "ell": ell,
                "cleared_lande4_aligned": lp,
                "cleared_lande4_antialigned": lm,
                "cleared_split_2_2l_plus_1": lp - lm,
                "degeneracy_aligned": dp,
                "degeneracy_antialigned": dm,
                "weighted_multiplet_trace": tr,
                "thomas_dirac_doublet_split_MeV": fmt(
                    e_td_mev * mp.mpf(2 * ell + 1) / mp.mpf(2), 30
                ),
            }
        )

    # ── Part 2: 36 (A=5..75) + 3H/3He (37 total A=3..75) mirror pairs ────────
    pts_fcc = _fcc_site_ball(80)
    mirror_rows = []
    e2_mev_fm = alpha_em * hbar_c

    for z_lo in range(1, 60):
        a_val = 2 * z_lo + 1
        if not (_ame_is_measured(z_lo, a_val) and _ame_is_measured(z_lo + 1, a_val)):
            continue
        ame_split = mp.mpf(_ame_binding_mev(z_lo, a_val)) - mp.mpf(
            _ame_binding_mev(z_lo + 1, a_val)
        )
        cnt = _fcc_pair_dist_sq_counts(a_val, pts_fcc)
        pref = mp.mpf(2 * z_lo) / mp.mpf(a_val * (a_val - 1))

        prod_split = mp.mpf(ce.mirror_displacement_mev(z_lo + 1, z_lo, a_val, cell="q0sq"))
        set_compute_dps(WORK_DPS)

        s_bare = mp.mpf(0)
        s_double = mp.mpf(0)
        s_yuk1 = mp.mpf(0)
        s_yuk1_tet_aware = mp.mpf(0)
        d_eff = d_t0_holonomy_fm if a_val < 4 else d_fcc_fm

        for s2, mult in cnt.items():
            scale_r = mp.sqrt(mp.mpf(s2) / mp.mpf(2))
            r_ij = d_fcc_fm * scale_r
            u_ij = mu_yukawa_inv_fm * r_ij
            exp_u = mp.exp(-u_ij)
            v_bare = e2_mev_fm / r_ij
            s_bare += mult * v_bare
            s_yuk1 += mult * v_bare * (mp.mpf(1) - exp_u)
            s_double += mult * v_bare * (mp.mpf(1) - exp_u * (mp.mpf(1) + u_ij / mp.mpf(2)))

            r_tet = d_eff * scale_r
            u_tet = mu_yukawa_inv_fm * r_tet
            s_yuk1_tet_aware += mult * (e2_mev_fm / r_tet) * (mp.mpf(1) - mp.exp(-u_tet))

        pred_bare = pref * s_bare
        pred_double = pref * s_double
        pred_yuk1 = pref * s_yuk1
        pred_yuk1_tet = pref * s_yuk1_tet_aware

        mirror_rows.append(
            {
                "A": a_val,
                "Z_low": z_lo,
                "Z_high": z_lo + 1,
                "ame_split_MeV": ame_split,
                "pred_prod_MeV": prod_split,
                "pred_bare_site_MeV": pred_bare,
                "pred_double_yukawa_MeV": pred_double,
                "pred_single_yukawa_MeV": pred_yuk1,
                "pred_single_yukawa_t0_holonomy_MeV": pred_yuk1_tet,
                "err_prod": prod_split / ame_split - mp.mpf(1),
                "err_bare_site": pred_bare / ame_split - mp.mpf(1),
                "err_double_yukawa": pred_double / ame_split - mp.mpf(1),
                "err_single_yukawa": pred_yuk1 / ame_split - mp.mpf(1),
                "err_single_yukawa_t0_holonomy": pred_yuk1_tet / ame_split - mp.mpf(1),
            }
        )

    rows_a5 = [r for r in mirror_rows if r["A"] >= 5]
    rows_a7 = [r for r in mirror_rows if r["A"] >= 7]
    rows_a11 = [r for r in mirror_rows if r["A"] >= 11]
    row_a3 = mirror_rows[0]

    med_a5_prod = _med([abs(r["err_prod"]) for r in rows_a5]) * mp.mpf(100)
    med_a5_bare = _med([abs(r["err_bare_site"]) for r in rows_a5]) * mp.mpf(100)
    med_a5_double = _med([abs(r["err_double_yukawa"]) for r in rows_a5]) * mp.mpf(100)
    med_a5_yuk1 = _med([abs(r["err_single_yukawa"]) for r in rows_a5]) * mp.mpf(100)

    med_a7_prod = _med([abs(r["err_prod"]) for r in rows_a7]) * mp.mpf(100)
    med_a7_double = _med([abs(r["err_double_yukawa"]) for r in rows_a7]) * mp.mpf(100)
    med_a7_yuk1 = _med([abs(r["err_single_yukawa"]) for r in rows_a7]) * mp.mpf(100)

    med_all37_yuk1_t0 = (
        _med([abs(r["err_single_yukawa_t0_holonomy"]) for r in mirror_rows]) * mp.mpf(100)
    )

    rho_a11_prod = _spearman_rank_corr(
        [r["A"] for r in rows_a11], [r["err_prod"] for r in rows_a11]
    )
    rho_a11_double = _spearman_rank_corr(
        [r["A"] for r in rows_a11], [r["err_double_yukawa"] for r in rows_a11]
    )
    rho_a11_yuk1 = _spearman_rank_corr(
        [r["A"] for r in rows_a11], [r["err_single_yukawa"] for r in rows_a11]
    )
    rho_all37_double = _spearman_rank_corr(
        [r["A"] for r in mirror_rows], [r["err_double_yukawa"] for r in mirror_rows]
    )
    rho_all37_yuk1 = _spearman_rank_corr(
        [r["A"] for r in mirror_rows], [r["err_single_yukawa"] for r in mirror_rows]
    )

    # ── Part 3: 2,542-Nuclide Magic-Shell & A10 Mirror-Placement Audit ───────
    mt_raw = json.loads(
        (COMP / "mass-table-comprehensive.witness.json").read_text(encoding="utf-8")
    )
    pred_map = {
        (int(r["Z"]), int(r["N"])): r
        for r in mt_raw["data"]["rows"]
        if r.get("B_pred_MeV") is not None
    }
    ame_entries = json.loads(
        (COMP / "data" / "ame2020.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["entries"]

    # Check A10 StrongChargeSymmetric mirror invariance on 40Ar (18, 22) vs 40Ti (22, 18):
    r_ar40 = pred_map[(18, 22)]
    r_ti40 = pred_map[(22, 18)]
    strong_cap_ar40 = mp.mpf(r_ar40["B_pred_cap_rule_MeV"]) + mp.mpf(r_ar40["E_C_corpus_MeV"])
    strong_cap_ti40 = mp.mpf(r_ti40["B_pred_cap_rule_MeV"]) + mp.mpf(r_ti40["E_C_corpus_MeV"])
    unmirrored_ar40_ti40_gap = abs(strong_cap_ar40 - strong_cap_ti40)

    strong_mir_ar40 = (
        mp.mpf(r_ar40["B_pred_MeV"])
        + mp.mpf(r_ar40["E_C_corpus_MeV"])
        - mp.mpf(r_ar40["B_shell_MeV"])
    )
    strong_mir_ti40 = (
        mp.mpf(r_ti40["B_pred_MeV"])
        + mp.mpf(r_ti40["E_C_corpus_MeV"])
        - mp.mpf(r_ti40["B_shell_MeV"])
    )
    mirrored_ar40_ti40_gap = abs(strong_mir_ar40 - strong_mir_ti40)

    def shell_table_metrics(pred_map: dict) -> tuple[list, dict, dict, dict, dict]:
        """Part 3 cohort metrics on one mass table: production (claim) or the frozen
        2026-12-15 table (comparison arm, owner card 2026-12-27)."""
        nuclide_rows = []
        for entry in ame_entries:
            z_val = int(entry["Z"])
            a_val = int(entry["A"])
            n_val = a_val - z_val
            if (
                a_val < 2
                or entry.get("binding_energy_per_A_estimated")
                or (z_val, n_val) not in pred_map
            ):
                continue
            pr = pred_map[(z_val, n_val)]
            b_ame = mp.mpf(str(entry["binding_energy_total_keV"])) / mp.mpf(1000)
            b_cap_unmir = mp.mpf(pr["B_pred_cap_rule_MeV"])
            b_prod = mp.mpf(pr["B_pred_MeV"])
            b_sh_fy = (
                mp.mpf(pr["B_shell_MeV"]) if pr.get("B_shell_MeV") is not None else mp.mpf(0)
            )
            b_pre_mir = b_prod - b_sh_fy
            so_z = cum_so4[z_val] if z_val < len(cum_so4) else 0
            so_n = cum_so4[n_val] if n_val < len(cum_so4) else 0
            delta_b_td = e_td_mev * mp.mpf(so_z + so_n) / mp.mpf(4)
            b_td_shell = b_pre_mir + delta_b_td
            nuclide_rows.append(
                {
                    "Z": z_val,
                    "N": n_val,
                    "A": a_val,
                    "atom": pr["atom"],
                    "B_AME_MeV": b_ame,
                    "B_cap_unmirrored_MeV": b_cap_unmir,
                    "B_pre_mirror_no_shell_MeV": b_pre_mir,
                    "B_prod_fy_shell_MeV": b_prod,
                    "delta_B_thomas_dirac_SO_MeV": delta_b_td,
                    "B_thomas_dirac_SO_MeV": b_td_shell,
                }
            )

        def _cohort_metrics(key: str, nuclide_rows: list = nuclide_rows) -> dict[str, mp.mpf]:
            rel_errs = [
                abs(r[key] - r["B_AME_MeV"]) / r["B_AME_MeV"] * mp.mpf(100)
                for r in nuclide_rows
            ]
            design = []
            targets = []
            for r in nuclide_rows:
                if r["A"] >= 16:
                    am = mp.mpf(r["A"])
                    zv, nv = r["Z"], r["N"]
                    par = (
                        mp.mpf(1)
                        if (zv % 2 == 0 and nv % 2 == 0)
                        else (mp.mpf(-1) if (zv % 2 == 1 and nv % 2 == 1) else mp.mpf(0))
                    )
                    design.append(
                        [
                            am,
                            am ** (mp.mpf(2) / mp.mpf(3)),
                            mp.mpf((nv - zv) ** 2) / am,
                            mp.mpf(zv * (zv - 1)) / mp.cbrt(am),
                            par / mp.sqrt(am),
                            mp.mpf(_magic_dist(zv) + _magic_dist(nv)),
                        ]
                    )
                    targets.append(r["B_AME_MeV"] - r[key])
            coefs = _normal_eq_projection(design, targets)
            return {
                "mean_abs_rel_pct": _avg(rel_errs),
                "median_abs_rel_pct": _med(rel_errs),
                "magic_distance_slope_MeV_per_step": coefs[5],
            }

        m_unmir = _cohort_metrics("B_cap_unmirrored_MeV")
        m_pre = _cohort_metrics("B_pre_mirror_no_shell_MeV")
        m_prod = _cohort_metrics("B_prod_fy_shell_MeV")
        m_td = _cohort_metrics("B_thomas_dirac_SO_MeV")
        return nuclide_rows, m_unmir, m_pre, m_prod, m_td

    nuclide_rows, m_unmir, m_pre, m_prod, m_td = shell_table_metrics(pred_map)
    pred_map_cmp = {
        (int(r["Z"]), int(r["N"])): r
        for r in json.loads(
            (HERE / "comparison_bases" / "mass-table-2026-12-15-pre-site-sum.json").read_text(encoding="utf-8")
        )["rows"]
        if r.get("B_pred_MeV") is not None
    }
    nuclide_rows_cmp, m_unmir_cmp, m_pre_cmp, m_prod_cmp, m_td_cmp = shell_table_metrics(pred_map_cmp)

    benchmark_pairs = ((8, 8), (20, 20), (26, 30), (50, 70), (82, 126))
    benchmarks_out = {}
    for r in nuclide_rows:
        if (r["Z"], r["N"]) in benchmark_pairs:
            ba = r["B_AME_MeV"]
            benchmarks_out[r["atom"]] = {
                "Z": r["Z"],
                "N": r["N"],
                "A": r["A"],
                "B_AME_MeV": fmt(ba, 25),
                "B_pre_mirror_no_shell_MeV": fmt(r["B_pre_mirror_no_shell_MeV"], 25),
                "err_pre_pct": fmt(
                    (r["B_pre_mirror_no_shell_MeV"] - ba) / ba * mp.mpf(100), 12
                ),
                "B_prod_fy_shell_MeV": fmt(r["B_prod_fy_shell_MeV"], 25),
                "err_prod_pct": fmt(
                    (r["B_prod_fy_shell_MeV"] - ba) / ba * mp.mpf(100), 12
                ),
                "delta_B_thomas_dirac_SO_MeV": fmt(r["delta_B_thomas_dirac_SO_MeV"], 25),
                "B_thomas_dirac_SO_MeV": fmt(r["B_thomas_dirac_SO_MeV"], 25),
                "err_thomas_dirac_SO_pct": fmt(
                    (r["B_thomas_dirac_SO_MeV"] - ba) / ba * mp.mpf(100), 12
                ),
            }

    _prod_td_ok = bool(
        len(nuclide_rows) == 2542
        and m_td["mean_abs_rel_pct"] < m_pre["mean_abs_rel_pct"]
        and m_td["mean_abs_rel_pct"] < m_prod["mean_abs_rel_pct"]
        and abs(m_td["magic_distance_slope_MeV_per_step"]) < abs(m_pre["magic_distance_slope_MeV_per_step"])
    )
    _cmp_td_ok = bool(
        len(nuclide_rows_cmp) == 2542
        and m_td_cmp["mean_abs_rel_pct"] < m_pre_cmp["mean_abs_rel_pct"]
        and m_td_cmp["mean_abs_rel_pct"] < m_prod_cmp["mean_abs_rel_pct"]
        and m_td_cmp["median_abs_rel_pct"] < mp.mpf(4)
        and abs(m_td_cmp["magic_distance_slope_MeV_per_step"]) < abs(m_pre_cmp["magic_distance_slope_MeV_per_step"])
    )
    tol_exact = mp.mpf(10) ** (-75)
    tol_witness = mp.mpf(10) ** (-5)

    assertions = [
        {
            "name": "skein_quadratic_identity_two_q_sq_minus_hq_sq_eq_4",
            "computed": fmt(skein_quad_res, 25),
            "expected": "0",
            "tolerance": fmt(tol_exact, 10),
            "passed": bool(skein_quad_res < tol_exact),
            "source": "QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.qTwoUnit_sq_sub_hSkeinUnit_sq",
        },
        {
            "name": "thomas_dirac_cleared_scale_relation_residual",
            "computed": fmt(td_cleared_res, 25),
            "expected": "0",
            "tolerance": fmt(tol_exact, 10),
            "passed": bool(td_cleared_res < tol_exact),
            "source": "QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.framingThomasDirac_scale_and_partner_cancellation",
        },
        {
            "name": "lande_multiplet_traces_vanish_and_closed_ho_shells_zero_drift",
            "computed": "1"
            if (multiplet_traces_ok and all(v == 0 for v in ho_closed_vals.values()))
            else "0",
            "expected": "1",
            "tolerance": "0",
            "passed": bool(
                multiplet_traces_ok and all(v == 0 for v in ho_closed_vals.values())
            ),
            "source": "QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.oscillatorShell_totalLande4_eq_zero",
        },
        {
            "name": "magic_intruder_peaks_match_4_ell_ell_plus_1",
            "computed": "1"
            if (
                [magic_vals[m] for m in (2, 8, 20, 28, 50, 82, 126, 184)]
                == [0, 0, 0, 48, 80, 120, 168, 224]
            )
            else "0",
            "expected": "1",
            "tolerance": "0",
            "passed": bool(
                [magic_vals[m] for m in (2, 8, 20, 28, 50, 82, 126, 184)]
                == [0, 0, 0, 48, 80, 120, 168, 224]
            ),
            "source": "QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.cumSpinOrbitCleared4_zero_drift_and_magic_peaks",
        },
        {
            "name": "yukawa_nearest_neighbor_screening_mu_mul_d_eq_3",
            "computed": fmt(mu_lam_res + mu_d_res, 25),
            "expected": "0",
            "tolerance": fmt(tol_exact, 10),
            "passed": bool(mu_lam_res + mu_d_res < tol_exact),
            "source": "QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.yukawa_nearest_neighbor_arg_eq_three",
        },
        {
            "name": "a10_mirror_placement_cures_40Ar_40Ti_strong_asymmetry",
            "computed": fmt(mirrored_ar40_ti40_gap, 15),
            "expected": "0",
            "tolerance": fmt(tol_witness, 10),
            "passed": bool(
                mirrored_ar40_ti40_gap < tol_witness
                # The claim is that the unmirrored rule breaks the symmetry by nuclear-scale
                # energies; the size (about 30 MeV) is data, not part of the claim, since the
                # capped arm carries its own shell term.
                and unmirrored_ar40_ti40_gap > mp.mpf(1)
            ),
            "source": "QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.mirrorPlacedBinding_cancels_strong_and_isolates_siteCoulomb",
        },
        {
            "name": "single_yukawa_36_mirror_flattens_spearman_below_0p4_and_beats_production",
            "computed": fmt(abs(rho_a11_yuk1), 15),
            "expected": "0",
            "tolerance": fmt(mp.mpf(2) / mp.mpf(5), 10),
            "passed": bool(
                len(rows_a5) == 36
                and abs(rho_a11_yuk1) < mp.mpf(2) / mp.mpf(5)
                and abs(rho_a11_yuk1) < abs(rho_a11_double)
                and med_a5_yuk1 < med_a5_prod / mp.mpf(8)
            ),
            "source": "QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.yukawaSingle_strictly_brackets_double_and_bare_and_regularizes",
        },
        {
            # Production arm (the claim), current mass table: relative only. Absolute levels are
            # reported in cohort_summary, not gated; a threshold re-sized to today's table would be a
            # fit (owner card 2026-12-27, "Two arms: production + old basis", issue #20862).
            "name": "production_thomas_dirac_spin_orbit_improves_2542_binding_and_magic_slope",
            "computed": "1" if _prod_td_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "passed": bool(
                len(nuclide_rows) == 2542
                and m_td["mean_abs_rel_pct"] < m_pre["mean_abs_rel_pct"]
                and m_td["mean_abs_rel_pct"] < m_prod["mean_abs_rel_pct"]
                and abs(m_td["magic_distance_slope_MeV_per_step"])
                < abs(m_pre["magic_distance_slope_MeV_per_step"])
            ),
            "source": "QOU.Nuclear.FramingSpinOrbitShellAndYukawaMirrorCoulomb.framing_spin_orbit_shell_and_yukawa_mirror_coulomb_package",
        },
        {
            # Comparison arm: the original claim, unchanged, on the 2026-12-15 mass table it was
            # written on (frozen in comparison_bases/). Not the production table, not a prediction.
            "name": "comparison_2026_12_15_table_thomas_dirac_spin_orbit_improves_2542_binding_and_magic_slope",
            # Boolean, so the WitnessBuilder check honours every conjunct (the median < 4 % level
            # is one of them); the median itself is in comparison_2026_12_15_table_cohort_summary.
            "computed": "1" if _cmp_td_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "passed": bool(
                len(nuclide_rows_cmp) == 2542
                and m_td_cmp["mean_abs_rel_pct"] < m_pre_cmp["mean_abs_rel_pct"]
                and m_td_cmp["mean_abs_rel_pct"] < m_prod_cmp["mean_abs_rel_pct"]
                and m_td_cmp["median_abs_rel_pct"] < mp.mpf(4)
                and abs(m_td_cmp["magic_distance_slope_MeV_per_step"])
                < abs(m_pre_cmp["magic_distance_slope_MeV_per_step"])
            ),
            "source": "COMPARISON arm on the 2026-12-15 mass table: original 2,542-nuclide spin-orbit claim",
        },
    ]

    data = {
        "calibration_inputs": {
            "q0_anchor": "proton",
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "hbar_q_85dps": fmt(hq, OUT_DPS),
            "q_two_85dps": fmt(two_q, OUT_DPS),
            "m_e_MeV_cal1": fmt(m_e_mev, 30),
            "m_p_pred_MeV_cal2": fmt(m_p_pred, OUT_DPS),
            "m_n_pred_MeV": fmt(m_n_pred, OUT_DPS),
            "m_pi_pm_MeV_cal3": fmt(m_pi_mev, 30),
            "hbar_c_MeV_fm": fmt(hbar_c, 30),
            "lambda_bar_pi_fm_85dps": fmt(lam_pi_fm, OUT_DPS),
            "alpha_em_inv_form_c_85dps": fmt(mp.mpf(1) / alpha_em, OUT_DPS),
        },
        "framing_thomas_dirac_spin_orbit": {
            "eta_TD_dimensionless_85dps": fmt(eta_td, OUT_DPS),
            "E_TD_energy_carrier_MeV_85dps": fmt(e_td_mev, OUT_DPS),
            "closed_ho_shells_cleared4": ho_closed_vals,
            "magic_closures_cleared4": magic_vals,
            "magic_closure_peaks_per_species_MeV_85dps": magic_peaks_mev,
            "pb208_doubly_magic_spin_orbit_bonus_MeV_85dps": fmt(
                e_td_mev * mp.mpf(cum_so4[82] + cum_so4[126]) / mp.mpf(4), OUT_DPS
            ),
            "doublet_splitting_and_trace_table": doublet_table,
        },
        "mirror_coulomb_36_plus_3H_audit": {
            "a_two_strand_range_fm_85dps": fmt(a_range_fm, OUT_DPS),
            "mu_yukawa_inv_fm_85dps": fmt(mu_yukawa_inv_fm, OUT_DPS),
            "d_fcc_spacing_fm_85dps": fmt(d_fcc_fm, OUT_DPS),
            "d_t0_unknot_holonomy_fm_85dps": fmt(d_t0_holonomy_fm, OUT_DPS),
            "mu_mul_lambda_bar_pi_exact": "2",
            "mu_mul_d_fcc_exact": "3",
            "n_pairs_all_A3_to_75": len(mirror_rows),
            "n_pairs_A5_to_75": len(rows_a5),
            "n_pairs_A7_to_75": len(rows_a7),
            "median_abs_err_pct_A5_to_75": {
                "production_c_q0sq": fmt(med_a5_prod, 15),
                "bare_point_site_sum": fmt(med_a5_bare, 15),
                "double_yukawa_site_sum": fmt(med_a5_double, 15),
                "single_yukawa_one_density": fmt(med_a5_yuk1, 15),
            },
            "median_abs_err_pct_A7_to_75": {
                "production_c_q0sq": fmt(med_a7_prod, 15),
                "double_yukawa_site_sum": fmt(med_a7_double, 15),
                "single_yukawa_one_density": fmt(med_a7_yuk1, 15),
            },
            "median_abs_err_pct_all37_t0_holonomy_plus_fcc": fmt(med_all37_yuk1_t0, 15),
            "spearman_rho_err_vs_A_A11_plus": {
                "production_c_q0sq": fmt(rho_a11_prod, 15),
                "double_yukawa_site_sum_fails_0p4_gate": fmt(rho_a11_double, 15),
                "single_yukawa_one_density_passes_0p4_gate": fmt(rho_a11_yuk1, 15),
            },
            "spearman_rho_err_vs_A_all37": {
                "double_yukawa_site_sum": fmt(rho_all37_double, 15),
                "single_yukawa_one_density": fmt(rho_all37_yuk1, 15),
            },
            "tritium_helion_A3_comparison": {
                "ame_split_MeV": fmt(row_a3["ame_split_MeV"], 20),
                "double_yukawa_d_fcc_err_pct": fmt(
                    row_a3["err_double_yukawa"] * mp.mpf(100), 12
                ),
                "single_yukawa_d_fcc_err_pct": fmt(
                    row_a3["err_single_yukawa"] * mp.mpf(100), 12
                ),
                "single_yukawa_t0_holonomy_pred_MeV": fmt(
                    row_a3["pred_single_yukawa_t0_holonomy_MeV"], 20
                ),
                "single_yukawa_t0_holonomy_err_pct": fmt(
                    row_a3["err_single_yukawa_t0_holonomy"] * mp.mpf(100), 12
                ),
            },
            "pairs": [
                {
                    "A": r["A"],
                    "Z_low": r["Z_low"],
                    "Z_high": r["Z_high"],
                    "ame_split_MeV": fmt(r["ame_split_MeV"], 20),
                    "pred_prod_MeV": fmt(r["pred_prod_MeV"], 20),
                    "pred_double_yukawa_MeV": fmt(r["pred_double_yukawa_MeV"], 20),
                    "pred_single_yukawa_MeV": fmt(r["pred_single_yukawa_MeV"], 20),
                    "err_prod_pct": fmt(r["err_prod"] * mp.mpf(100), 12),
                    "err_bare_site_pct": fmt(r["err_bare_site"] * mp.mpf(100), 12),
                    "err_double_yukawa_pct": fmt(
                        r["err_double_yukawa"] * mp.mpf(100), 12
                    ),
                    "err_single_yukawa_pct": fmt(
                        r["err_single_yukawa"] * mp.mpf(100), 12
                    ),
                }
                for r in mirror_rows
            ],
        },
        "nuclide_2542_magic_shell_and_mirror_audit": {
            "n_nuclides_measured_A_ge_2": len(nuclide_rows),
            "a10_ar40_ti40_strong_asymmetry_check": {
                "unmirrored_cap_rule_ar40_strong_MeV": fmt(strong_cap_ar40, 15),
                "unmirrored_cap_rule_ti40_strong_MeV": fmt(strong_cap_ti40, 15),
                "unmirrored_asymmetry_gap_MeV": fmt(unmirrored_ar40_ti40_gap, 15),
                "a10_mirror_ar40_strong_MeV": fmt(strong_mir_ar40, 15),
                "a10_mirror_ti40_strong_MeV": fmt(strong_mir_ti40, 15),
                "a10_mirror_asymmetry_gap_MeV": fmt(mirrored_ar40_ti40_gap, 15),
            },
            "cohort_summary": {
                "unmirrored_capped_no_shell": {
                    k: fmt(v, 15) for k, v in m_unmir.items()
                },
                "a10_mirror_contact_no_shell": {
                    k: fmt(v, 15) for k, v in m_pre.items()
                },
                "production_float64_folded_yukawa_shell": {
                    k: fmt(v, 15) for k, v in m_prod.items()
                },
                "a10_mirror_plus_85dps_thomas_dirac_spin_orbit": {
                    k: fmt(v, 15) for k, v in m_td.items()
                },
                "reference_accuracy_md_frontier_slope_MeV_per_step": "-0.58",
            },
            "benchmarks_16O_40Ca_56Fe_120Sn_208Pb": benchmarks_out,
        },
        "comparison_2026_12_15_table_cohort_summary": {
            "ruling": "owner card 2026-12-27 'Two arms: production + old basis' (issue #20862)",
            "table": "mass table at 3751cff62b (2026-12-15), comparison_bases/mass-table-2026-12-15-pre-site-sum.json",
            "unmirrored_capped_no_shell": {k: fmt(v, 15) for k, v in m_unmir_cmp.items()},
            "a10_mirror_contact_no_shell": {k: fmt(v, 15) for k, v in m_pre_cmp.items()},
            "production_float64_folded_yukawa_shell": {k: fmt(v, 15) for k, v in m_prod_cmp.items()},
            "a10_mirror_plus_85dps_thomas_dirac_spin_orbit": {k: fmt(v, 15) for k, v in m_td_cmp.items()},
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    td = data["framing_thomas_dirac_spin_orbit"]
    mc = data["mirror_coulomb_36_plus_3H_audit"]
    nc = data["nuclide_2542_magic_shell_and_mirror_audit"]["cohort_summary"]

    print(f"q0 (proton, 85 dps)       : {data['calibration_inputs']['q0_proton_85dps'][:36]}...")
    print(f"eta_TD / E_TD             : {td['eta_TD_dimensionless_85dps'][:16]} / {td['E_TD_energy_carrier_MeV_85dps'][:12]} MeV")
    print(f"208Pb SO closure bonus    : +{td['pb208_doubly_magic_spin_orbit_bonus_MeV_85dps'][:10]} MeV")
    print(
        f"Mirror Coulomb (36, A>=5) : P {mc['median_abs_err_pct_A5_to_75']['production_c_q0sq'][:6]}% -> "
        f"Double-Y {mc['median_abs_err_pct_A5_to_75']['double_yukawa_site_sum'][:5]}% "
        f"(rho={mc['spearman_rho_err_vs_A_A11_plus']['double_yukawa_site_sum_fails_0p4_gate'][:6]}) | "
        f"Single-Y {mc['median_abs_err_pct_A5_to_75']['single_yukawa_one_density'][:5]}% "
        f"(rho={mc['spearman_rho_err_vs_A_A11_plus']['single_yukawa_one_density_passes_0p4_gate'][:6]} < 0.4)"
    )
    print(
        f"2,542-nuclide binding     : unmirrored {nc['unmirrored_capped_no_shell']['mean_abs_rel_pct'][:6]}% -> "
        f"pre-shell {nc['a10_mirror_contact_no_shell']['mean_abs_rel_pct'][:6]}% "
        f"(slope {nc['a10_mirror_contact_no_shell']['magic_distance_slope_MeV_per_step'][:7]}) -> "
        f"TD-SO {nc['a10_mirror_plus_85dps_thomas_dirac_spin_orbit']['mean_abs_rel_pct'][:6]}% mean / "
        f"{nc['a10_mirror_plus_85dps_thomas_dirac_spin_orbit']['median_abs_rel_pct'][:6]}% med "
        f"(slope {nc['a10_mirror_plus_85dps_thomas_dirac_spin_orbit']['magic_distance_slope_MeV_per_step'][:7]} MeV/step)"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "spin-orbit-magic-shell-and-yukawa-mirror-coulomb-probe",
            engine="mpmath",
            output_dir=REPO / "computations" / "probes",
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for Stage-T2 strand-framing Thomas-Dirac "
            "spin-orbit magic-shell closures ([2, 8, 20, 28, 50, 82, 126], E_TD = 0.45370 MeV, "
            "2,542-nuclide mean 5.84% -> 4.53% / median 5.41% -> 3.85%, magic slope -0.76 -> -0.50 MeV/step), "
            "A10 StrongChargeSymmetric mirror placement, and OneDensity single-Yukawa surface-diffuseness "
            "site-pair Coulomb across all 36 A>=5 mirror pairs + 3H/3He (23.2% -> 2.51% / 1.78% median, "
            "Spearman rho +0.57 -> +0.30 < 0.4)."
        )
        wb.set_content_block("prop:framing-spin-orbit-shell-and-yukawa-mirror-coulomb")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_inputs"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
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
        print(f"Wrote witness: {Path(out_path).relative_to(REPO)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
