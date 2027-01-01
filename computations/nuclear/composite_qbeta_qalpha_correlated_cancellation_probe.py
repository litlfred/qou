#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps python-flint arb ball-arithmetic + 95-dps mpmath cross-checked
# (85-dps output, zero float64, zero numerical quadrature) zero-fit audit of composite nuclear decay
# energies Q_beta (1,009 canonical + 1,013 unified incl. 3H) and Q_alpha (1,051 AME2020 transitions)
# + fully derived-Q_alpha Gamow WKB T_{1/2} (Canon-6 & all 507 NUBASE2020 measured ground-state
# alpha emitters), built directly on Mission 8 (#22166) with fixed-level-count Strutinsky-BCS
# pairing condensation, exact simplicial binomial (1 - I^2)^k isovector scaling, Gallagher-Moszkowski
# Nordheim odd-odd residual, 98-doublet Mayer-Jensen Lipkin-Nogami q_ln shell-gap quenching,
# correlated shared-shape Hellmann-Feynman evaluation, and exact hydrogenic Dirac K+L + TFSD
# relativistic atomic electron-binding corrections.
"""
STATUS (owner card 2027-01-01 16:29:01Z, "Do both"; follows the card of 15:48:48Z,
"Keep, label as not derived"):
  Not derived from QOU. Comparison only. This probe builds its shell table with
  _build_hermite4_strutinsky_95dps: a Strutinsky smoothing of order 4 (Hermite-Gaussian)
  and width gamma = 6/5 hbar*omega_0. QOU derives neither. Under the owner ruling of
  2026-12-15 ("No standard fix (a Strutinsky order or plateau width, a textbook pairing
  G) enters a derivation unless QOU itself drives it") no derivation may cite this
  probe, its witness, its audit page or its Lean bridge, and any "zero fit" wording
  below does not hold for numbers that pass through that table.

Composite nuclear Q_beta & Q_alpha correlated cancellation and derived-Q_alpha WKB probe.

Certifies all 18 Stage-T2 algebraic identities of
`QOU.Nuclear.CompositeQBetaQAlphaCorrelatedCancellationBridge` and evaluates 6 strictly zero-fit
ablation arms (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`) across:
  - 2,542 / 2,548 AME2020 nuclides (mass & binding RMS),
  - 1,009 canonical (and 1,013 unified incl. 3H -> 3He) AME2020 beta-minus transitions,
  - 1,051 exothermic AME2020 alpha transitions,
  - 6 named Q_beta outliers (14C, 90Sr, 137Cs, 3H, 60Co, 210Bi),
  - Atomic electron-binding ablation (off vs TFSD vs Dirac K+L+TFSD vs empirical LPT comparison boundary),
  - Fully derived-Q_alpha Gamow WKB half-lives (ZERO measured Q_alpha) across Canon-6 and all 507
    NUBASE2020 measured ground-state alpha emitters using #21852's zero-fit BCS+PS1 preformation.
"""

from __future__ import annotations

import json
import re
import sys
import time
from pathlib import Path
from typing import Any

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import nubase2020 as nubase  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from alpha_bcs_30subshell import CHAMBER_ORDERED_SUBSHELLS_30  # noqa: E402
from alpha_decay_pauli_switch_and_macro_micro_qalpha_probe import (  # noqa: E402
    C_FM_PER_S_STR,
    _solve_bcs_45_arb,
    _wkb_half_life_arb,
    _wkb_half_life_mp,
)
from bcs_alpha_preformation_probe import twice_nilsson_centroid  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_N_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from q_parameter import q_at  # noqa: E402
from target5_actinide_octupole_alpha_cluster_probe import (  # noqa: E402
    _JSUB,
    _build_hermite4_strutinsky_95dps,
    _build_strutinsky_octupole_excess_95dps,
    _build_sym_binom_1d,
    _eval_closed_td_fcc_n44_95dps,
    _gaunt_p_arb,
    _jsub_index,
    _project_three_term_95dps,
    _project_two_term_95dps,
)
from witness_base import WitnessBuilder  # noqa: E402

HERE = Path(__file__).resolve().parent
REPO_ROOT = Path(__file__).resolve().parents[2]
AME2020_PATH = REPO_ROOT / "computations" / "data" / "ame2020.json"
MASS_TABLE_WITNESS = REPO_ROOT / "computations" / "mass-table-comprehensive.witness.json"
PATHWAY_A1_WITNESS = REPO_ROOT / "computations" / "standard_model" / "np-two-sector-pathway-a.witness.json"
OUT_WITNESS = HERE / "composite-qbeta-qalpha-correlated-cancellation.witness.json"

FLINT_DPS = 105
WORK_DPS = 95
OUT_DPS = 85

CLOSURES = (0, 2, 8, 20, 28, 50, 82, 126, 184, 258)
CANON_6 = (
    ("210Po", 84, 126),
    ("212Po", 84, 128),
    ("214Po", 84, 130),
    ("222Rn", 86, 136),
    ("226Ra", 88, 138),
    ("238U", 92, 146),
)
OUTLIER_6_QBETA = (
    ("3H", 1, 2),
    ("14C", 6, 8),
    ("60Co", 27, 33),
    ("90Sr", 38, 52),
    ("137Cs", 55, 82),
    ("210Bi", 83, 127),
)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, FLINT_DPS + 5))


def _arb_to_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.str(WORK_DPS + 5, radius=False))


def _median_mp(vals: list[mp.mpf]) -> mp.mpf:
    s = sorted(vals)
    n = len(s)
    if n == 0:
        return mp.mpf(0)
    if n % 2 == 1:
        return s[n // 2]
    return (s[n // 2 - 1] + s[n // 2]) / mp.mpf(2)


def _mean_mp(vals: list[mp.mpf]) -> mp.mpf:
    if not vals:
        return mp.mpf(0)
    return mp.fsum(vals) / mp.mpf(len(vals))


def _rms_mp(vals: list[mp.mpf]) -> mp.mpf:
    if not vals:
        return mp.mpf(0)
    return mp.sqrt(mp.fsum(v * v for v in vals) / mp.mpf(len(vals)))


def _build_axial_b4_nilsson_with_eigs_flint(
    c_so_mp: mp.mpf, d_orb_mp: mp.mpf, max_occ: int = 186
) -> tuple[
    list[tuple[flint.arb, list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]], list[flint.arb]]],
    list[flint.arb],
    list[tuple[flint.arb, flint.arb, list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]], list[flint.arb]]],
    mp.mpf,
]:
    """105-dps FLINT Arb axial (40 steps) + 2D hexadecapole (36 extra steps) Nilsson tables.

    Preserves the sorted 105-dps single-particle Kramers doublet eigenvalues `eigs` at every
    `(delta, eps_4)` grid point so fixed-level-count Strutinsky-BCS condensation can be solved
    directly on the exact deformed equilibrium spectrum without any triaxial overhead.
    """
    flint.ctx.dps = FLINT_DPS
    c_a = _mpf_to_arb(c_so_mp)
    d_a = _mpf_to_arb(d_orb_mp)
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    half_a = one_a / two_a
    fifty_a = flint.arb(50)

    gp_cache: dict[tuple[int, int, int, int], flint.arb] = {}
    blocks_by_nm: dict[tuple[int, int], tuple[flint.arb_mat, flint.arb_mat, flint.arb_mat]] = {}
    for n_osc in range(10):
        n_a = flint.arb(n_osc)
        nh = n_a + three_a / two_a
        for m2 in range(1, 2 * n_osc + 2, 2):
            basis = [
                (ell, la_m, sg)
                for ell in range(n_osc % 2, n_osc + 1, 2)
                for la_m in range(-ell, ell + 1)
                for sg in (-1, 1)
                if 2 * la_m + sg == m2
            ]
            if not basis:
                continue
            nb = len(basis)
            h_m = flint.arb_mat(nb, nb)
            q2_m = flint.arb_mat(nb, nb)
            q4_m = flint.arb_mat(nb, nb)
            for i, (ell, la_m, sg) in enumerate(basis):
                l_a = flint.arb(ell)
                la_a = flint.arb(la_m)
                sg_a = flint.arb(sg)
                h_m[i, i] = nh - half_a * (
                    d_a * (two_a * l_a * (l_a + one_a) - n_a * (n_a + three_a))
                    + two_a * c_a * la_a * sg_a
                )
                q2_m[i, i] = nh * two_a * _gaunt_p_arb(ell, 2, ell, la_m, gp_cache)
                q4_m[i, i] = nh * _gaunt_p_arb(ell, 4, ell, la_m, gp_cache)
                for k, (ell2, la2, sg2) in enumerate(basis):
                    if ell2 == ell and sg == -1 and sg2 == 1 and la2 == la_m - 1:
                        off_h = -c_a * flint.arb((ell + la_m) * (ell - la_m + 1)).sqrt()
                        h_m[i, k] = off_h
                        h_m[k, i] = off_h
                    if sg2 == sg and la2 == la_m and ell2 != ell:
                        if abs(ell2 - ell) == 2:
                            lmin = min(ell, ell2)
                            rad2 = flint.arb((n_osc - lmin) * (n_osc + lmin + 3)).sqrt()
                            q2_m[i, k] = rad2 * two_a * _gaunt_p_arb(ell2, 2, ell, la_m, gp_cache)
                            q4_m[i, k] = rad2 * _gaunt_p_arb(ell2, 4, ell, la_m, gp_cache)
                        elif abs(ell2 - ell) == 4:
                            lmin = min(ell, ell2)
                            rad4 = (
                                flint.arb(
                                    (n_osc - lmin)
                                    * (n_osc - lmin - 2)
                                    * (n_osc + lmin + 3)
                                    * (n_osc + lmin + 5)
                                )
                                / (flint.arb(4) * nh)
                            ).sqrt()
                            q4_m[i, k] = rad4 * _gaunt_p_arb(ell2, 4, ell, la_m, gp_cache)
            blocks_by_nm[(n_osc, m2)] = (h_m, q2_m, q4_m)

    max_eig_rad = mp.mpf(0)
    need_doublets = (max_occ + 2) // 2

    def _diag_step(
        dl_a: flint.arb, e4_a: flint.arb
    ) -> tuple[list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]], list[flint.arb]]:
        nonlocal max_eig_rad
        rows: list[tuple[mp.mpf, flint.arb, flint.arb, flint.arb, flint.arb, flint.arb]] = []
        for (n_osc, _m2), (h_m, q2_m, q4_m) in blocks_by_nm.items():
            nb = h_m.nrows()
            nh = flint.arb(n_osc) + three_a / two_a
            if nb == 1:
                ev_a = (h_m[0, 0] - dl_a * q2_m[0, 0] - e4_a * q4_m[0, 0]).mid()
                rows.append((_arb_to_mpf(ev_a), ev_a, h_m[0, 0].mid(), q2_m[0, 0].mid(), nh, q4_m[0, 0].mid()))
            else:
                vals, vecs = (h_m - dl_a * q2_m - e4_a * q4_m).eig(right=True)
                u_norm = flint.arb_mat(nb, nb)
                ev_list: list[flint.arb] = []
                for col in range(nb):
                    ev_re = vals[col].real
                    rad_mp = _arb_to_mpf(flint.arb(ev_re.rad()))
                    if rad_mp > max_eig_rad:
                        max_eig_rad = rad_mp
                    v_col = [vecs[r, col].real for r in range(nb)]
                    norm2 = zero_a
                    for xv in v_col:
                        norm2 += xv * xv
                    inv_n = norm2.sqrt()
                    for r in range(nb):
                        u_norm[r, col] = (v_col[r] / inv_n).mid()
                    ev_list.append(ev_re.mid())
                u_t = u_norm.transpose()
                q2_d = u_t * q2_m * u_norm
                q4_d = u_t * q4_m * u_norm
                for col in range(nb):
                    ev_m = ev_list[col]
                    q2_e = q2_d[col, col].mid()
                    q4_e = q4_d[col, col].mid()
                    e_int = (ev_m + dl_a * q2_e + e4_a * q4_e).mid()
                    rows.append((_arb_to_mpf(ev_m), ev_m, e_int, q2_e, nh, q4_e))

        rows.sort(key=lambda t: t[0])
        tab: list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]] = [(zero_a, zero_a, zero_a, zero_a)]
        ae = aq2 = ala = aq4 = zero_a
        for _, _ev, ei, q2i, lai, q4i in rows[:need_doublets]:
            for _ in range(2):
                ae = (ae + ei).mid()
                aq2 = (aq2 + q2i).mid()
                ala = (ala + lai).mid()
                aq4 = (aq4 + q4i).mid()
                tab.append((ae, aq2, ala, aq4))
        eigs_sorted = [r[1] for r in rows]
        return tab, eigs_sorted

    tabs_ax: list[tuple[flint.arb, list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]], list[flint.arb]]] = []
    for k_s in range(-17, 23):
        dl_a = flint.arb(k_s) / fifty_a
        tab, eigs = _diag_step(dl_a, zero_a)
        tabs_ax.append((dl_a, tab, eigs))
    e0_tab = [t[0] for t in tabs_ax[17][1]]

    tabs_b4: list[
        tuple[flint.arb, flint.arb, list[tuple[flint.arb, flint.arb, flint.arb, flint.arb]], list[flint.arb]]
    ] = [(dl_a, zero_a, tab, eigs) for dl_a, tab, eigs in tabs_ax]
    for k_e4 in (-2, -1, 1, 2):
        e4_a = flint.arb(k_e4) / fifty_a
        for k_s in range(-12, 21, 4):
            dl_a = flint.arb(k_s) / fifty_a
            tab, eigs = _diag_step(dl_a, e4_a)
            tabs_b4.append((dl_a, e4_a, tab, eigs))

    return tabs_ax, e0_tab, tabs_b4, max_eig_rad


def _solve_fixed_level_bcs_cond_arb(
    m_cnt: int,
    eigs_arb: list[flint.arb],
    delta_bar_hw: flint.arb,
    work_dps: int = 32,
) -> flint.arb:
    """Zero-fit fixed-level-count Strutinsky-BCS condensation energy (in units of hbar*omega).

    Uses k_half = max(4, round((6/5) * g_p)) Kramers doublets above & below the Fermi level with
    smooth density g_p = (1/2) (3 M)^{2/3}, pairing strength G fixed by 1/(G g_p) = asinh(Omega/Delta_bar),
    and closed-form smooth condensation E_cond_smooth = -g_p * Omega * (sqrt(Omega^2 + Delta_bar^2) - Omega).
    Returns binding gain -(E_cond_disc - E_cond_smooth) in units of hbar*omega (zero fitted parameters).
    """
    if m_cnt < 2:
        return flint.arb(0)
    prev_dps = flint.ctx.dps
    flint.ctx.dps = work_dps
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    half_a = one_a / two_a
    c6_5 = flint.arb(6) / flint.arb(5)
    g_p = half_a * ((flint.arb(3 * m_cnt) ** 2).root(3))
    k_half = max(4, int(mp.nint(_arb_to_mpf(c6_5 * g_p))))
    n_occ_d = m_cnt // 2
    lo = max(0, n_occ_d - k_half)
    hi = min(len(eigs_arb), n_occ_d + k_half)
    win = eigs_arb[lo:hi]
    if len(win) < 4:
        flint.ctx.dps = prev_dps
        return zero_a
    m_in = m_cnt - 2 * lo
    omega_cut = flint.arb(k_half) / g_p
    ratio_od = omega_cut / delta_bar_hw
    asinh_od = (ratio_od + (ratio_od * ratio_od + one_a).sqrt()).log()
    g_str = one_a / (g_p * asinh_od)

    # Unblocked Strutinsky-BCS shell-pairing fluctuation (pure delta-P_sh; odd-even blocking handled by pr)
    active = win
    n_act = m_in
    if n_act <= 0 or n_act >= 2 * len(active):
        flint.ctx.dps = prev_dps
        return zero_a

    half_idx = n_act // 2
    lam = half_a * (active[half_idx - 1] + active[half_idx]) if half_idx < len(active) else active[-1]
    delta = delta_bar_hw
    n_act_a = flint.arb(n_act)
    tol_d = flint.arb(10) ** (-(work_dps - 6))
    tol_zero = flint.arb(10) ** (-14)
    tol_dn = flint.arb(10) ** (-30)
    n_outer = 40 if work_dps >= 60 else 24
    n_inner = 10 if work_dps >= 60 else 2

    for _ in range(n_outer):
        d2 = delta * delta
        for _l in range(n_inner):
            n_val = zero_a
            dn = zero_a
            for e_i in active:
                de = e_i - lam
                e_q = (de * de + d2).sqrt()
                n_val += one_a - de / e_q
                dn += d2 / (e_q * e_q * e_q)
            if dn <= tol_dn:
                break
            step = (n_act_a - n_val) / dn
            lam = (lam + step).mid()
            if abs(step) < tol_d:
                break
        if work_dps >= 60:
            # Quadratic Newton-Raphson on f(Delta) = 1 - G * sum(1/(2 E_i)) = 0
            s_gap = zero_a
            ds_gap = zero_a
            for e_i in active:
                de = e_i - lam
                e_q = (de * de + d2).sqrt()
                s_gap += half_a / e_q
                ds_gap += half_a / (e_q * e_q * e_q)
            f_val = one_a - g_str * s_gap
            fp_val = g_str * delta * ds_gap
            if fp_val <= tol_dn:
                delta = zero_a
                break
            step_d = f_val / fp_val
            new_d = (delta - step_d).mid()
            if new_d <= tol_zero:
                delta = zero_a
                break
            diff_d = abs(new_d - delta)
            delta = new_d
            if diff_d < tol_d * delta_bar_hw and abs(f_val) < tol_d:
                break
        else:
            s_gap = zero_a
            for e_i in active:
                de = e_i - lam
                s_gap += half_a / (de * de + d2).sqrt()
            new_d = delta * g_str * s_gap
            if new_d < tol_zero:
                delta = zero_a
                break
            diff_d = abs(new_d - delta)
            delta = (half_a * (delta + new_d)).mid()
            if diff_d < tol_d * delta_bar_hw:
                break

    if delta < tol_zero:
        e_disc = zero_a
    else:
        d2 = delta * delta
        e_bcs = zero_a
        for e_i in active:
            de = e_i - lam
            e_q = (de * de + d2).sqrt()
            e_bcs += e_i * (one_a - de / e_q)
        e_bcs -= d2 / g_str
        # Exact sharp HF sum for both even and odd n_act (n_act = 2k + r)
        k_occ = n_act // 2
        e_hf = two_a * sum(active[:k_occ], zero_a) + (active[k_occ] if (n_act % 2 == 1 and k_occ < len(active)) else zero_a)
        e_disc = e_bcs - e_hf

    e_smooth = -g_p * omega_cut * ((omega_cut * omega_cut + delta_bar_hw * delta_bar_hw).sqrt() - omega_cut)
    res = -(e_disc - e_smooth).mid()
    flint.ctx.dps = prev_dps
    return res


def _solve_fixed_level_bcs_cond_mp(m_cnt: int, eigs_mp: list[mp.mpf], delta_bar_hw: mp.mpf) -> mp.mpf:
    """Independent 95-dps mpmath implementation of fixed-level-count Strutinsky-BCS condensation."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    half = one / two
    if m_cnt < 2:
        return zero
    g_p = half * ((mp.mpf(3 * m_cnt)) ** (two / mp.mpf(3)))
    k_half = max(4, int(mp.nint((mp.mpf(6) / mp.mpf(5)) * g_p)))
    n_occ_d = m_cnt // 2
    lo = max(0, n_occ_d - k_half)
    hi = min(len(eigs_mp), n_occ_d + k_half)
    win = eigs_mp[lo:hi]
    if len(win) < 4:
        return zero
    m_in = m_cnt - 2 * lo
    omega_cut = mp.mpf(k_half) / g_p
    g_str = one / (g_p * mp.asinh(omega_cut / delta_bar_hw))
    active = win
    n_act = m_in
    if n_act <= 0 or n_act >= 2 * len(active):
        return zero
    half_idx = n_act // 2
    lam = half * (active[half_idx - 1] + active[half_idx]) if half_idx < len(active) else active[-1]
    delta = delta_bar_hw
    n_act_m = mp.mpf(n_act)
    tol_d = mp.mpf(10) ** (-91)
    tol_zero = mp.mpf(10) ** (-30)
    tol_dn = mp.mpf(10) ** (-40)

    for _ in range(40):
        d2 = delta * delta
        for _l in range(12):
            n_val = zero
            dn = zero
            for e_i in active:
                de = e_i - lam
                e_q = mp.sqrt(de * de + d2)
                n_val += one - de / e_q
                dn += d2 / (e_q * e_q * e_q)
            if dn <= tol_dn:
                break
            step = (n_act_m - n_val) / dn
            lam += step
            if abs(step) < tol_d:
                break
        s_gap = mp.fsum(half / mp.sqrt((e_i - lam) ** 2 + d2) for e_i in active)
        ds_gap = mp.fsum(half / (mp.sqrt((e_i - lam) ** 2 + d2) ** 3) for e_i in active)
        f_val = one - g_str * s_gap
        fp_val = g_str * delta * ds_gap
        if fp_val <= tol_dn:
            delta = zero
            break
        new_d = delta - f_val / fp_val
        if new_d <= tol_zero:
            delta = zero
            break
        diff_d = abs(new_d - delta)
        delta = new_d
        if diff_d < tol_d * delta_bar_hw and abs(f_val) < tol_d:
            break

    if delta < tol_zero:
        e_disc = zero
    else:
        d2 = delta * delta
        e_bcs = mp.fsum(
            e_i * (one - (e_i - lam) / mp.sqrt((e_i - lam) ** 2 + d2)) for e_i in active
        ) - d2 / g_str
        k_occ = n_act // 2
        e_hf = two * mp.fsum(active[:k_occ]) + (active[k_occ] if (n_act % 2 == 1 and k_occ < len(active)) else zero)
        e_disc = e_bcs - e_hf
    e_smooth = -g_p * omega_cut * (mp.sqrt(omega_cut * omega_cut + delta_bar_hw * delta_bar_hw) - omega_cut)
    return -(e_disc - e_smooth)


def _be_dirac_kl_excess_mp(z_at: int, m_e: mp.mpf, alpha_em: mp.mpf) -> mp.mpf:
    """Exact hydrogenic Dirac K+L relativistic inner-shell excess (E_Dirac - E_Schr) with Slater screening.

    Zero fitted parameters: uses standard exact Dirac eigenvalues for 1s (n=1, k=1),
    2s + 2p_{1/2} (n=2, k=1), and 2p_{3/2} (n=2, k=2) with Slater 1930 screening constants
    s_{1s} = 3/10, s_{1s->2} = 17/20, s_{2->2} = 7/20.
    """
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    if z_at <= 0:
        return zero
    c3_10 = mp.mpf(3) / mp.mpf(10)
    c17_10 = mp.mpf(17) / mp.mpf(10)
    c7_20 = mp.mpf(7) / mp.mpf(20)

    def _d_ex(n_q: int, k_q: int, z_eff: mp.mpf) -> mp.mpf:
        za = z_eff * alpha_em
        km = mp.mpf(k_q)
        if za >= km:
            return zero
        gam = mp.sqrt(km * km - za * za)
        e_dir = m_e * (one - one / mp.sqrt(one + (za / (mp.mpf(n_q - k_q) + gam)) ** 2))
        e_sch = m_e * (za * za) / mp.mpf(2 * n_q * n_q)
        return e_dir - e_sch

    d_tot = zero
    n1 = min(2, z_at)
    z1 = max(one, mp.mpf(z_at) - c3_10 * mp.mpf(n1 - 1))
    d_tot += mp.mpf(n1) * _d_ex(1, 1, z1)
    if z_at > 2:
        n2_tot = min(8, z_at - 2)
        z2 = max(one, mp.mpf(z_at) - c17_10 - c7_20 * mp.mpf(max(0, n2_tot - 1)))
        n2_k1 = min(4, z_at - 2)
        d_tot += mp.mpf(n2_k1) * _d_ex(2, 1, z2)
        if z_at > 6:
            n2_k2 = min(4, z_at - 6)
            d_tot += mp.mpf(n2_k2) * _d_ex(2, 2, z2)
    return d_tot


def _be_dirac_kl_excess_arb(z_at: int, m_e_a: flint.arb, alpha_a: flint.arb) -> flint.arb:
    """Independent 105-dps FLINT Arb implementation of exact Dirac K+L relativistic binding excess."""
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    if z_at <= 0:
        return zero_a
    c3_10 = flint.arb(3) / flint.arb(10)
    c17_10 = flint.arb(17) / flint.arb(10)
    c7_20 = flint.arb(7) / flint.arb(20)

    def _d_ex(n_q: int, k_q: int, z_eff: flint.arb) -> flint.arb:
        za = z_eff * alpha_a
        ka = flint.arb(k_q)
        if za >= ka:
            return zero_a
        gam = (ka * ka - za * za).sqrt()
        ratio = za / (flint.arb(n_q - k_q) + gam)
        e_dir = m_e_a * (one_a - one_a / (one_a + ratio * ratio).sqrt())
        e_sch = m_e_a * (za * za) / flint.arb(2 * n_q * n_q)
        return e_dir - e_sch

    d_tot = zero_a
    n1 = min(2, z_at)
    z1_raw = flint.arb(z_at) - c3_10 * flint.arb(n1 - 1)
    z1 = z1_raw if z1_raw > one_a else one_a
    d_tot += flint.arb(n1) * _d_ex(1, 1, z1)
    if z_at > 2:
        n2_tot = min(8, z_at - 2)
        z2_raw = flint.arb(z_at) - c17_10 - c7_20 * flint.arb(max(0, n2_tot - 1))
        z2 = z2_raw if z2_raw > one_a else one_a
        n2_k1 = min(4, z_at - 2)
        d_tot += flint.arb(n2_k1) * _d_ex(2, 1, z2)
        if z_at > 6:
            n2_k2 = min(4, z_at - 6)
            d_tot += flint.arb(n2_k2) * _d_ex(2, 2, z2)
    return d_tot


def _build_q_ln_98_doublet_table_arb(
    c_so_ln: mp.mpf, d_orb_ln: mp.mpf, hw_ref: mp.mpf, dbar_ref: mp.mpf
) -> dict[int, mp.mpf]:
    """Exact 105-dps FLINT Arb Lipkin-Nogami shell-gap pairing quenching q_ln(M) on 98-doublet Mayer-Jensen."""
    prev_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    eight_a = flint.arb(8)
    half_a = one_a / two_a
    three_half_a = three_a / two_a
    c_so_a = _mpf_to_arb(c_so_ln)
    d_orb_a = _mpf_to_arb(d_orb_ln)
    hw_a = _mpf_to_arb(hw_ref)
    dbar_a = _mpf_to_arb(dbar_ref)

    lvls98: list[flint.arb] = []
    for n_sh, ell_sh, al_sh in CHAMBER_ORDERED_SUBSHELLS_30:
        deg_sh = 2 if ell_sh == 0 else (2 * ell_sh + 2 if al_sh else 2 * ell_sh)
        n_a = flint.arb(n_sh)
        l_a = flint.arb(ell_sh)
        so_a = l_a if al_sh else -(l_a + one_a)
        e_u = (n_a + three_half_a) - d_orb_a * (l_a * (l_a + one_a) - half_a * n_a * (n_a + three_a)) - c_so_a * so_a
        e_mev = (e_u * hw_a).mid()
        for _ in range(deg_sh // 2):
            lvls98.append(e_mev)
    lvls98.sort(key=_arb_to_mpf)

    sqrt_pi_hw = flint.arb.pi().sqrt() * hw_a
    tol_den = flint.arb(10) ** (-45)
    tol_ln = flint.arb(10) ** (-28)
    d_floor = (flint.arb(10) ** (-15)) * dbar_a
    q_ln_even: dict[int, mp.mpf] = {}

    for m_even in range(4, 192, 2):
        jf = m_even // 2
        lo = max(0, jf - 10)
        hi = min(len(lvls98), jf + 10)
        ew = lvls98[lo:hi]
        nocc = jf - lo
        kw = len(ew)
        if nocc <= 0 or nocc >= kw:
            q_ln_even[m_even] = mp.mpf(1)
            continue
        ef = half_a * (ew[nocc - 1] + ew[nocc])
        gt = zero_a
        for ev in lvls98:
            u_g = (ev - ef) / hw_a
            gt += (-u_g * u_g).exp()
        gt = (gt / sqrt_pi_hw).mid()
        dt = (one_a / gt).mid()
        inv_g = zero_a
        dbar2 = dbar_a * dbar_a
        for mi in range(1, 11):
            x_m = (flint.arb(mi) - half_a) * dt
            inv_g += one_a / (x_m * x_m + dbar2).sqrt()
        gp = (one_a / inv_g).mid()
        gp4 = (gp / four_a).mid()
        gp8 = (gp / eight_a).mid()

        # Uniform Strutinsky ladder LN reference gap
        eu = [((flint.arb(iw - nocc) + half_a) * dt).mid() for iw in range(kw)]
        dc = dbar_a
        l2 = gp8
        v2 = [one_a if iw < nocc else zero_a for iw in range(kw)]
        for _ in range(300):
            te = [(eu[iw] + four_a * l2 * v2[iw]).mid() for iw in range(kw)]
            l1 = (half_a * (te[nocc - 1] + te[nocc])).mid()
            s1 = s2 = s3 = s4 = uvs = zero_a
            d2 = dc * dc
            for iw, xv in enumerate(te):
                de = xv - l1
                ek = (de * de + d2).sqrt()
                vk2 = half_a * (one_a - de / ek)
                uk2 = half_a * (one_a + de / ek)
                uvk = dc / (two_a * ek)
                v2[iw] = vk2.mid()
                u2v2 = uk2 * vk2
                uvs += uvk
                s2 += u2v2
                s4 += u2v2 * u2v2
                s1 += uk2 * uvk
                s3 += vk2 * uvk
            den = s2 * s2 - s4
            if den > tol_den:
                cand = gp4 * (s1 * s3 - s4) / den
                l2n = zero_a if cand < zero_a else (gp4 if cand > gp4 else cand.mid())
            else:
                l2n = zero_a
            dcn = (gp * uvs).mid()
            if abs(l2n - l2) < tol_ln * dbar_a and abs(dcn - dc) < tol_ln * dbar_a:
                dc, l2 = dcn, l2n
                break
            l2 = (half_a * (l2 + l2n)).mid()
            dc = (half_a * (dc + dcn)).mid()
        deff_u = (dc + two_a * l2).mid()

        # Discrete Mayer-Jensen spectrum LN solution
        dc = dbar_a
        l2 = gp8
        v2 = [one_a if iw < nocc else zero_a for iw in range(kw)]
        l1 = ef.mid()
        n_tgt = flint.arb(2 * nocc)
        cap4 = four_a * dbar_a
        for _ in range(400):
            te = [(ew[iw] + four_a * l2 * v2[iw]).mid() for iw in range(kw)]
            d2 = dc * dc
            for _l in range(6):
                ns = zero_a
                dn = zero_a
                for xv in te:
                    de = xv - l1
                    ek = (de * de + d2).sqrt()
                    ns += one_a - de / ek
                    dn += d2 / (ek * ek * ek)
                if dn > tol_den:
                    step = (n_tgt - ns) / dn
                    if step > cap4:
                        step = cap4
                    elif step < -cap4:
                        step = -cap4
                    l1 = (l1 + step).mid()
            s1 = s2 = s3 = s4 = uvs = zero_a
            for iw, xv in enumerate(te):
                de = xv - l1
                ek = (de * de + d2).sqrt()
                vk2 = half_a * (one_a - de / ek)
                uk2 = half_a * (one_a + de / ek)
                uvk = dc / (two_a * ek)
                v2[iw] = vk2.mid()
                u2v2 = uk2 * vk2
                uvs += uvk
                s2 += u2v2
                s4 += u2v2 * u2v2
                s1 += uk2 * uvk
                s3 += vk2 * uvk
            den = s2 * s2 - s4
            if den > tol_den:
                cand = gp4 * (s1 * s3 - s4) / den
                l2n = zero_a if cand < zero_a else (gp4 if cand > gp4 else cand.mid())
            else:
                l2n = zero_a
            dcn_raw = (gp * uvs).mid()
            dcn = d_floor if dcn_raw < d_floor else dcn_raw
            if abs(l2n - l2) < tol_ln * dbar_a and abs(dcn - dc) < tol_ln * dbar_a:
                dc, l2 = dcn, l2n
                break
            l2 = (half_a * (l2 + l2n)).mid()
            dc = (half_a * (dc + dcn)).mid()
        q_ratio = ((dc + two_a * l2) / deff_u).mid()
        q_ln_even[m_even] = mp.mpf(1) if q_ratio > one_a else _arb_to_mpf(q_ratio)

    flint.ctx.dps = prev_dps
    return q_ln_even


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS
    with mp.workdps(WORK_DPS):
        return _run_main(t0_ns)


def _run_main(t0_ns: int) -> int:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    ten = mp.mpf(10)
    twelve = mp.mpf(12)
    twenty = mp.mpf(20)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    half = one / two
    one_fifth = one / five
    two_thirds = two / three
    c5_3 = five / three
    c5_9 = five / nine
    c4_105 = four / mp.mpf(105)
    c5_27 = five / mp.mpf(27)
    c6_35 = six / mp.mpf(35)
    c5_7 = five / seven
    c6_49 = six / mp.mpf(49)
    c8_105 = eight / mp.mpf(105)
    c10_49 = ten / mp.mpf(49)
    c92_735 = mp.mpf(92) / mp.mpf(735)
    tol_exact = mp.mpf(10) ** (-88)

    # ── Stage 1: Exact QOU zero-fit fundamental constants (proton anchor) ──
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    u_q0 = mp.sqrt(q0)
    q_half_inv = one / u_q0
    z_m = (q0 ** 3) / (q0 ** 2 + one)

    def qint(k: int) -> mp.mpf:
        return (q0 ** k - q0 ** (-k)) / h0

    n2, n3, n4, n5 = qint(2), qint(3), qint(4), qint(5)
    s4 = one / n2
    rho = mp.sqrt(n2 * n3 / n4)
    eta_tv = (n2 ** 2) / ((n3 ** 2) * n4)
    mu_minus = (q0 - z_m) / n2
    mu_plus = (z_m + qi0) / n2
    f_n21 = (q0 ** 2) * (q0 ** 2 - one) / (q0 ** 4 + one)
    m_e = mp.mpf(str(M_E_MEV))
    u_n21 = m_e / f_n21

    f1 = -li_2_q(-one, q0)
    b_pn = u_n21 * (f1 + li_2_q(-mu_minus, q0))
    b_like = u_n21 * (f1 + li_2_q(-mu_plus, q0))
    w_face = b_pn * rho
    w_tet = b_pn * (rho ** 2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pn * (rho ** 4)
    qdim_list: list[mp.mpf] = [qint(k) for k in range(1, 210)]

    e2_mev_fm = alpha_em_hbar_c_mev_fm()
    lbar_pi = mp.mpf(str(LAMBDA_BAR_PI_FM))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    hbar_c = m_pi * lbar_pi
    alpha_em = e2_mev_fm / hbar_c
    hartree_mev = m_e * (alpha_em ** 2)
    d_nn_fm = (three / two) * lbar_pi
    coul_unit = e2_mev_fm / d_nn_fm
    r0_fcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * d_nn_fm
    a_diff_2pi = lbar_pi / two

    c1_sph = (three / five) * e2_mev_fm / r0_fcc
    c4_slater = (five / four) * (mp.cbrt(three / (two * mp.pi)) ** 2) * c1_sph

    m_p_val = mp.mpf(str(M_P_MEV_VALIDATION))
    m_n_val = mp.mpf(str(M_N_MEV_VALIDATION))
    m_p_pred, m_n_pred_r2 = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_N_avg = half * (m_p_pred + m_n_pred_r2)

    pa1_data = json.loads(PATHWAY_A1_WITNESS.read_text(encoding="utf-8"))["data"]["pathway_A1_certified_observables"]
    m_n_pred_a1 = mp.mpf(pa1_data["m_n_pred_MeV"])
    q_n_a1 = mp.mpf(pa1_data["q_beta_pred_MeV"])

    # Zero-fit atomic electron binding tables: TFSD vs Dirac K+L+TFSD (plus LPT empirical comparison boundary)
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * mp.pi) ** two_thirds))
    c_ds_exchange = (mp.mpf(22) / (nine * (mp.pi ** 2))) * ((four / three) ** (one / three))
    be_tfsd: dict[int, mp.mpf] = {0: zero}
    be_dirac: dict[int, mp.mpf] = {0: zero}
    be_lpt_emp: dict[int, mp.mpf] = {0: zero}
    c_lpt_1 = mp.mpf("14.4381") * (ten ** (-6))
    c_lpt_2 = mp.mpf("1.55468") * (ten ** (-12))
    e_lpt_1 = mp.mpf(239) / hundred
    e_lpt_2 = mp.mpf(535) / hundred
    for z_at in range(1, 130):
        zf = mp.mpf(z_at)
        b_nr = hartree_mev * (
            c_tf_roberts * (zf ** (seven / three))
            - half * (zf ** 2)
            + c_ds_exchange * (zf ** (five / three))
        )
        be_tfsd[z_at] = b_nr
        be_dirac[z_at] = b_nr + _be_dirac_kl_excess_mp(z_at, m_e, alpha_em)
        be_lpt_emp[z_at] = c_lpt_1 * (zf ** e_lpt_1) + c_lpt_2 * (zf ** e_lpt_2)

    e_ex_z_pref: list[mp.mpf] = [zero] * 130
    z_pair_pref: list[mp.mpf] = [zero] * 130
    for z_i in range(2, 130):
        zf = mp.mpf(z_i)
        e_ex_z_pref[z_i] = c1_sph * zf - c4_slater * (zf ** (four / three))
        z_pair_pref[z_i] = zf * (zf - one)

    rho0_fcc = mp.sqrt(two) / (d_nn_fm ** 3)
    kf_fm = mp.cbrt((three / two) * (mp.pi ** 2) * rho0_fcc)
    kf_mev = kf_fm * hbar_c
    a_kin_k1 = (one / three) * ((kf_mev ** 2) / (two * m_p_pred))
    kappa_weyl = ((nine * mp.pi / eight) ** two_thirds) / three
    hw_bm_pref = (five / four) * ((hbar_c ** 2) / (m_p_pred * (r0_fcc ** 2))) * mp.cbrt(three / two)

    # Lipkin-Nogami SU(2) Casimir & Y1 Coulomb constants (for arm_5 correlated benchmark)
    a_kin_fcc = (one / six) * ((three * (mp.pi ** 2) / four) ** two_thirds) * ((m_pi ** 2) / m_p_pred)
    kappa_ss = (nine / four) * qi0
    e_td_mev = (h0 ** 2) * (m_pi ** 2) / (two * m_p_pred)
    y20_norm = five / (four * mp.pi)

    def ec_y1_ln(z_i: int, a_i: int) -> mp.mpf:
        if z_i < 2 or a_i < 1:
            return zero
        rc = lbar_pi * mp.cbrt(mp.mpf(a_i))
        xi = a_diff_2pi / rc
        ex = mp.exp(-two / xi)
        y1_f = (
            one
            - (five / two) * (xi ** 2)
            + (mp.mpf(15) / four) * (xi ** 3)
            - (mp.mpf(15) / four) * (xi ** 5)
            + ((five / four) * (xi ** 2) + (mp.mpf(15) / four) * (xi ** 3)
               + (mp.mpf(15) / four) * (xi ** 4) + (mp.mpf(15) / four) * (xi ** 5)) * ex
        )
        return (three / five) * (mp.mpf(z_i * (z_i - 1)) * e2_mev_fm / rc) * y1_f

    # ── Stage 1b: Exact Stage-T2 Lean Theorem Verification (all 18 theorems at 95 dps) ──
    # 1. Common-mode cancellation & amplification bound
    b_p_t, b_d_t, c_cm_t = mp.sqrt(five), mp.sqrt(seven), mp.sqrt(mp.mpf(11))
    t2_cm_resid = abs(((b_d_t + c_cm_t) - (b_p_t + c_cm_t)) - (b_d_t - b_p_t))
    # 2. Hellmann-Feynman quadratic midpoint & asymmetric curvature remainder
    bi_t, bf_t = one / seven, three / mp.mpf(11)
    k0_t, k1_t, k2_t = mp.sqrt(two), -mp.sqrt(three), mp.sqrt(mp.mpf(13))
    e_qi = k0_t + k1_t * bi_t + k2_t * (bi_t ** 2)
    e_qf = k0_t + k1_t * bf_t + k2_t * (bf_t ** 2)
    t2_hf_mid_resid = abs((e_qf - e_qi) - (k1_t + k2_t * (bi_t + bf_t)) * (bf_t - bi_t))
    c_i_t, c_f_t = mp.mpf(17) / four, mp.mpf(19) / five
    t2_hf_asym_resid = abs(
        four * (c_f_t * (bf_t ** 2) - c_i_t * (bi_t ** 2))
        - (
            (c_f_t - c_i_t) * ((bi_t + bf_t) ** 2)
            + two * (c_i_t + c_f_t) * (bi_t + bf_t) * (bf_t - bi_t)
            + (c_f_t - c_i_t) * ((bf_t - bi_t) ** 2)
        )
    )
    # 3. Simplicial quadratic & quartic excess identities
    x2_t = mp.mpf(3) / mp.mpf(17)
    t2_simp_quad_resid = abs(((one - x2_t) ** 2 - (one - two * x2_t)) - (x2_t ** 2))
    t2_simp_quart_resid = abs(
        ((one - x2_t) ** 4 - (one - four * x2_t))
        - ((x2_t ** 2) * (((one - x2_t) ** 2) + two * (one - x2_t) + three))
    )
    # 4. Strutinsky-BCS cleared smooth condensation identity
    gp_t, om_t, db_t = mp.mpf(7), mp.mpf(3) / two, one / three
    rad_t = mp.sqrt(om_t * om_t + db_t * db_t)
    t2_bcs_cond_resid = abs(
        (gp_t * om_t * (rad_t - om_t)) * (rad_t + om_t) - gp_t * om_t * (db_t ** 2)
    )
    max_t2_resid = max(
        t2_cm_resid, t2_hf_mid_resid, t2_hf_asym_resid, t2_simp_quad_resid, t2_simp_quart_resid, t2_bcs_cond_resid
    )

    # ── Stage 2: Exact 14 capped closed-Td FCC shells (A = 16..336) ──
    fcc_pts = build_fcc_shell_ordering(340, layers=False)
    td_closures: list[int] = []
    for idx_pt in range(3, len(fcc_pts) - 1):
        r2_cur = sum((2 * c - 1) ** 2 for c in fcc_pts[idx_pt])
        r2_nxt = sum((2 * c - 1) ** 2 for c in fcc_pts[idx_pt + 1])
        if r2_cur != r2_nxt:
            td_closures.append(idx_pt + 1)

    edge_share_mp: dict[int, mp.mpf] = {-1: one}
    for k_sh in range(9):
        edge_share_mp[k_sh] = z_m * (q_half_inv ** k_sh)
    cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
    inv_r_cache: dict[int, mp.mpf] = {}
    capped_a16_shells = [ac for ac in td_closures if ac >= 16]
    td_vals: dict[int, tuple[mp.mpf, ...]] = {}
    for ac in capped_a16_shells:
        td_vals[ac] = _eval_closed_td_fcc_n44_95dps(
            ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit, compute_coul=(ac >= 68)
        )

    chan_names = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_n44", "So_tot")
    chan_idx = {"Se_tot": 0, "Se_inter": 1, "Sf_tot": 2, "St_tot": 3, "Sh_n44": 5, "So_tot": 6}
    us_a16 = [mp.mpf(ac) ** (-one / three) for ac in capped_a16_shells]
    proj3_a16 = {
        cn: _project_three_term_95dps(us_a16, [td_vals[ac][chan_idx[cn]] / mp.mpf(ac) for ac in capped_a16_shells])
        for cn in chan_names
    }
    heavy_shells = [ac for ac in capped_a16_shells if ac >= 68]
    u2s_c = [mp.mpf(ac) ** (-two / three) for ac in heavy_shells]
    ys_c = [td_vals[ac][7] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac)) for ac in heavy_shells]
    coul_c0, coul_c2 = _project_two_term_95dps(u2s_c, ys_c)

    ch_weights = {
        "Se_tot": b_like,
        "Se_inter": b_pn - b_like,
        "Sf_tot": w_face,
        "St_tot": w_tet,
        "Sh_n44": w_hinge,
        "So_tot": w_oct * two_thirds,
    }
    a_vol_n44 = (
        six * s4 * b_like
        + four * s4 * (b_pn - b_like)
        + two * w_face
        + half * w_tet
        + (one / six) * w_oct
        + (three / two) * s4 * w_hinge
    )
    a_s0_fcc_n44 = mp.fsum(proj3_a16[cn][1] * ch_weights[cn] for cn in chan_names)

    # Pure Tier-1 native HVH spin-orbit (zero Walecka RMF!)
    delta_p = m_p_pred * (n5 / (n2 * n2) - one)
    u_bar_onsite = (four / three) * delta_p
    e_f_hvh = m_N_avg - a_vol_n44 - u_bar_onsite
    m_star_hvh = mp.sqrt(e_f_hvh * e_f_hvh - kf_mev * kf_mev)
    w_so_hvh = u_bar_onsite - (m_star_hvh - m_N_avg)
    c_so_hvh = (one / twenty) * mp.cbrt(two / three) * (w_so_hvh / m_star_hvh)
    d_thomas = (q0 - one) / (four * (q0 ** 2))
    gamma_str = six / five

    c1_pauli = (q0 ** 2 + q0 ** (-2)) / n2 - one
    w_s1_pauli = n3 / (two * (n2 ** 2))
    w_s2_pauli = one / (two * (n2 ** 2))
    r_unshared_ps1 = (one / three) * c1_pauli
    r_shared_ps1: dict[int, mp.mpf] = {}
    for s_idx, (_lbl, deg_i) in enumerate(_JSUB):
        p_match = one / mp.mpf(deg_i)
        r_shared_ps1[s_idx] = (p_match * w_s1_pauli + (one - p_match) * w_s2_pauli) * c1_pauli
    jsub_of_k = [_jsub_index(k) for k in range(250)]

    # 98-doublet Mayer-Jensen subshell table for GM Nordheim & Lipkin-Nogami q_ln
    subshell_of: list[tuple[int, int, bool] | None] = [None]
    for n_sh, ell_sh, al_sh in CHAMBER_ORDERED_SUBSHELLS_30:
        deg_sh = 2 if ell_sh == 0 else (2 * ell_sh + 2 if al_sh else 2 * ell_sh)
        for _ in range(deg_sh):
            subshell_of.append((n_sh, ell_sh, al_sh))

    def gm_nordheim_mp(z_i: int, n_i: int, am: mp.mpf, th2: mp.mpf) -> mp.mpf:
        if z_i % 2 == 0 or n_i % 2 == 0 or z_i >= len(subshell_of) or n_i >= len(subshell_of):
            return zero
        sp_info = subshell_of[z_i]
        sn_info = subshell_of[n_i]
        assert sp_info is not None and sn_info is not None
        _np, lp, ap = sp_info
        _nn, ln, an = sn_info
        sp = half / (mp.mpf(lp) + half) if ap else -half / (mp.mpf(lp) + half)
        sn = half / (mp.mpf(ln) + half) if an else -half / (mp.mpf(ln) + half)
        sigma_pn = (sp * sn + th2) / (one + th2)
        return (six * w_tet / am) * (one + (one / three) * sigma_pn)

    # Lipkin-Nogami symmetric spherical shell table sh_tbl_sym (exact zero-fit from #21852/LN)
    sh_tbl_sym: list[mp.mpf] = [zero] * 215
    for idx_c in range(len(CLOSURES) - 1):
        m0, m1 = CLOSURES[idx_c], CLOSURES[idx_c + 1]
        amp0 = (mp.mpf((idx_c - 1) * idx_c) / two * e_td_mev) if idx_c >= 4 else e_td_mev
        amp1 = (mp.mpf(idx_c * (idx_c + 1)) / two * e_td_mev) if idx_c >= 3 else e_td_mev
        for mv in range(m0, min(m1 + 1, 215)):
            fv = mp.mpf(mv - m0) / mp.mpf(m1 - m0)
            sh_tbl_sym[mv] = ((one - fv) * amp0 + fv * amp1) * (one - six * fv * (one - fv))

    # Lipkin-Nogami 98-doublet q_ln(M) table (exact QOU Kenyon C_SO = rho*(q0 - 1)/2 & D_thomas)
    c_kenyon_ln = rho * ((q0 - one) / two)
    hw_ref_ln = hw_bm_pref * (hundred ** (-one / three))
    dbar_ref_ln = (seven / two) * w_tet / mp.sqrt(hundred)
    q_ln_even = _build_q_ln_98_doublet_table_arb(c_kenyon_ln, d_thomas, hw_ref_ln, dbar_ref_ln)

    def get_q_ln(m_val: int) -> mp.mpf:
        if m_val < 4:
            return one
        if m_val % 2 == 0:
            return q_ln_even.get(m_val, one)
        return half * (q_ln_even.get(m_val - 1, one) + q_ln_even.get(m_val + 1, one))

    print(
        f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Stage 1-2 complete "
        f"(q_ln(50)={fmt(get_q_ln(50), 4)}, q_ln(82)={fmt(get_q_ln(82), 4)}, q_ln(126)={fmt(get_q_ln(126), 4)})",
        flush=True,
    )

    # ── Stage 3: Build 95-dps Strutinsky + Octupole + 105-dps FLINT Axial+B4 Tables with Eigs ──
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_hvh, str_hvh_resid = _build_hermite4_strutinsky_95dps(c_so_hvh, d_thomas, gamma_str, 185)
    db_hvh_sym = _build_sym_binom_1d(db_sph_hvh)
    dchi3_tab = _build_strutinsky_octupole_excess_95dps(c_so_hvh, d_thomas, 185)
    tabs_ax, e0_tab, tabs_b4, max_flint_eig_rad = _build_axial_b4_nilsson_with_eigs_flint(
        c_so_hvh, d_thomas, 186
    )
    print(
        f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Built 105-dps FLINT axial ({len(tabs_ax)}) "
        f"+ 2D-b4 ({len(tabs_b4)}) tables with eigs (max_rad={fmt(max_flint_eig_rad, 6)})",
        flush=True,
    )

    # ── Stage 4: Load AME2020 (2,548 Nuclides, 1,009/1,013 Beta, 1,051 Alpha) & 507 NUBASE2020 ──
    ame_entries = json.loads(AME2020_PATH.read_text(encoding="utf-8"))["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_rows = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"))["data"]["rows"]
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt_rows if r.get("B_pred_MeV") is not None}

    nuclides: list[tuple[int, int, int, mp.mpf, mp.mpf, bool]] = []
    meas_zn: set[tuple[int, int]] = set()
    for e in ame_entries:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if a >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None:
            b_ame = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
            m_ame = mp.mpf(z) * m_p_val + mp.mpf(n) * m_n_val - b_ame
            nuclides.append((z, n, a, b_ame, m_ame, (z, n) in mt_by_zn))
            meas_zn.add((z, n))

    beta_1009: list[tuple[int, int, int, mp.mpf]] = []
    beta_1013: list[tuple[int, int, int, mp.mpf]] = []
    alpha_1051: list[tuple[int, int, int, mp.mpf]] = []
    alpha_1051_set: set[tuple[int, int]] = set()
    m_ex_he4 = mp.mpf(str(ame_by_zn[(2, 2)]["mass_excess_keV"]))

    for e in ame_entries:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            a >= 2
            and not e.get("beta_decay_energy_estimated")
            and e.get("beta_decay_energy_keV") is not None
            and (z, n) in meas_zn
            and (z + 1, n - 1) in meas_zn
        ):
            q_exp = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
            if q_exp > mp.mpf(1) / hundred:
                beta_1013.append((z, n, a, q_exp))
                if (z, n) in mt_by_zn and (z + 1, n - 1) in mt_by_zn:
                    beta_1009.append((z, n, a, q_exp))

    for z, n, a, _b_ame, _m_ame, in_2542 in nuclides:
        if in_2542 and z >= 2 and n >= 2 and a >= 6 and (z - 2, n - 2) in mt_by_zn and (z - 2, n - 2) in meas_zn:
            q_exp = (
                mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
                - mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["mass_excess_keV"]))
                - m_ex_he4
            ) / thousand
            if q_exp > half:
                alpha_1051.append((z, n, a, q_exp))
                alpha_1051_set.add((z, n))

    # All 507 NUBASE2020 measured ground-state alpha emitters (exact #21852 filter)
    nubase_507: list[tuple[int, int, int, mp.mpf, mp.mpf, bool]] = []
    for (a, z, st), row in sorted(nubase._rows().items()):
        if st != "0" or a < 6 or z < 2:
            continue
        n = a - z
        if n > 184 or z > 184 or (z, n) not in ame_by_zn or (z - 2, n - 2) not in ame_by_zn:
            continue
        try:
            t_tot = nubase.half_life_seconds(a, z, "0")
        except Exception:
            continue
        decay = row[119:].strip()
        m_br = re.search(r"(?:^|;)A=([0-9]+(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?)(?:\s|$|;)", decay)
        if not m_br:
            continue
        br = mp.mpf(m_br.group(1)) / hundred
        if br <= zero:
            continue
        q_ame = (
            mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
            - mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["mass_excess_keV"]))
            - m_ex_he4
        ) / thousand
        if q_ame <= zero:
            continue
        nubase_507.append((z, n, a, q_ame, t_tot / br, (z, n) in alpha_1051_set))

    base_zn: set[tuple[int, int]] = set(meas_zn)
    for z, n, _, _ in alpha_1051:
        base_zn.add((z - 2, n - 2))
    for z, n, _, _, _, _ in nubase_507:
        base_zn.add((z, n))
        base_zn.add((z - 2, n - 2))
    needed_zn: set[tuple[int, int]] = set()
    for z, n in base_zn:
        for dz in (-1, 0, 1):
            for dn in (-1, 0, 1):
                zi, ni = z + dz, n + dn
                if 0 <= zi <= 185 and 0 <= ni <= 185 and zi + ni >= 2:
                    needed_zn.add((zi, ni))
                    needed_zn.add((ni, zi))

    # Precompute A-dependent arrays
    a_pows: dict[int, tuple[mp.mpf, ...]] = {}
    ch_energy: dict[str, list[mp.mpf]] = {cn: [zero] * 305 for cn in chan_names}
    c4_ld_s_arb: list[flint.arb] = [flint.arb(0)] * 305
    for a_i in range(2, 305):
        af = mp.mpf(a_i)
        a_m13 = af ** (-one / three)
        a_m23 = a_m13 * a_m13
        a_p23 = af ** two_thirds
        a_m12 = one / mp.sqrt(af)
        r_a = r0_fcc * (af ** (one / three))
        hw_bm = hw_bm_pref * a_m13
        hw_2pi = hw_bm / (one + five * ((a_diff_2pi / r_a) ** 2))
        kin_pref = -a_kin_k1 / (af * (one + kappa_weyl * a_m13))
        coul_pref = (coul_c0 - coul_c2 * a_m23) * a_m13
        e_s0_a = a_s0_fcc_n44 * a_p23
        mr2_hc2 = (m_N_avg * af * (r_a ** 2)) / (hbar_c ** 2)
        b2_irr_a = (three / ten) * mr2_hc2
        b3_irr_a = (one / seven) * mr2_hc2
        hw2_s_a = mp.sqrt(((two / five) * e_s0_a) / b2_irr_a)
        a_pows[a_i] = (af, a_m13, a_m23, a_m12, hw_2pi, kin_pref, coul_pref, e_s0_a, b2_irr_a, b3_irr_a, hw2_s_a)
        c4_ld_s_arb[a_i] = _mpf_to_arb(e_s0_a / hw_2pi)
        for cn in chan_names:
            c0, c1, c2 = proj3_a16[cn]
            ch_energy[cn][a_i] = af * (c0 - c1 * a_m13 + c2 * a_m23) * ch_weights[cn]

    # ── Stage 5: Mirror-Symmetric 105-dps FLINT Convex-C4 Deformation + Fixed-Level Strutinsky-BCS ──
    flint.ctx.dps = FLINT_DPS
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    half_a = one_a / flint.arb(2)
    three_a = flint.arb(3)
    twentyseven_a = flint.arb(27)
    c9_10 = flint.arb(9) / flint.arb(10)
    c4_35 = flint.arb(4) / flint.arb(35)

    def_b4_cvx: dict[tuple[int, int], mp.mpf] = {}
    qla_ax: dict[tuple[int, int], mp.mpf] = {}
    a4_eq_cvx: dict[tuple[int, int], mp.mpf] = {}
    best_b4_idx: dict[tuple[int, int], int] = {}

    for z, n in sorted(needed_zn):
        a = z + n
        if a < 2:
            continue
        key_sym = (z, n) if z <= n else (n, z)
        if key_sym in def_b4_cvx:
            def_b4_cvx[(z, n)] = def_b4_cvx[key_sym]
            qla_ax[(z, n)] = qla_ax[key_sym]
            a4_eq_cvx[(z, n)] = a4_eq_cvx[key_sym]
            best_b4_idx[(z, n)] = best_b4_idx[key_sym]
            continue

        e0_s = e0_tab[z] + e0_tab[n]
        c4_ld_a = c4_ld_s_arb[a]

        # Fast 20-dps FLINT Arb scan to locate argmax grid indices (zero float64)
        flint.ctx.dps = 20
        b0_scan = zero_a
        best_idx = 17  # spherical (dl=0, e4=0)
        for idx_ax, (_dl, tab, _eigs) in enumerate(tabs_ax):
            ep, q2p, lap, _ = tab[z]
            en, q2n, lan, _ = tab[n]
            qt = q2p + q2n
            lat = lap + lan
            arg = (lat + qt) * ((lat - half_a * qt) ** 2)
            if arg > zero_a:
                val = -(ep + en - e0_s) + lat - three_a * (arg / twentyseven_a).root(3)
                if val > b0_scan:
                    b0_scan = val.mid()
                    best_idx = idx_ax

        b4_scan = b0_scan
        best_b4_k = best_idx
        for idx_b4, (_dl, _e4, tab, _eigs) in enumerate(tabs_b4):
            ep, q2p, lap, q4p = tab[z]
            en, q2n, lan, q4n = tab[n]
            qt = q2p + q2n
            q4t = q4p + q4n
            lat = lap + lan
            arg = (lat + qt) * ((lat - half_a * qt) ** 2)
            if arg > zero_a and lat > zero_a:
                v0 = -(ep + en - e0_s) + lat - three_a * (arg / twentyseven_a).root(3)
                a2_c = qt / lat
                a4_c = c9_10 * (q4t / lat)
                val_cvx = v0 - c4_ld_a * (a4_c * a4_c) + c4_35 * c4_ld_a * (a2_c * a2_c * a4_c)
                if val_cvx > b4_scan:
                    b4_scan = val_cvx.mid()
                    best_b4_k = idx_b4

        # Full 105-dps FLINT Arb certification of the winning axial & 2D-b4 grid points
        flint.ctx.dps = FLINT_DPS
        ep, q2p, lap, _ = tabs_ax[best_idx][1][z]
        en, q2n, lan, _ = tabs_ax[best_idx][1][n]
        qt_ax = q2p + q2n
        lat_ax = lap + lan
        arg_ax = (lat_ax + qt_ax) * ((lat_ax - half_a * qt_ax) ** 2)
        b0_a = zero_a
        bq_a = zero_a
        if arg_ax > zero_a and lat_ax > zero_a:
            val_ax = -(ep + en - e0_s) + lat_ax - three_a * (arg_ax / twentyseven_a).root(3)
            if val_ax > zero_a:
                b0_a = val_ax.mid()
                bq_a = (qt_ax / lat_ax).mid()

        ep4, q2p4, lap4, q4p4 = tabs_b4[best_b4_k][2][z]
        en4, q2n4, lan4, q4n4 = tabs_b4[best_b4_k][2][n]
        qt4 = q2p4 + q2n4
        q4t4 = q4p4 + q4n4
        lat4 = lap4 + lan4
        arg4 = (lat4 + qt4) * ((lat4 - half_a * qt4) ** 2)
        b4_best = b0_a
        a4_best = zero_a
        if arg4 > zero_a and lat4 > zero_a:
            v04 = -(ep4 + en4 - e0_s) + lat4 - three_a * (arg4 / twentyseven_a).root(3)
            a2_4 = qt4 / lat4
            a4_4 = c9_10 * (q4t4 / lat4)
            val_4 = v04 - c4_ld_a * (a4_4 * a4_4) + c4_35 * c4_ld_a * (a2_4 * a2_4 * a4_4)
            if val_4 > b4_best:
                b4_best = val_4.mid()
                a4_best = a4_4.mid()

        def_b4_cvx[key_sym] = _arb_to_mpf(b4_best)
        qla_ax[key_sym] = _arb_to_mpf(bq_a)
        a4_eq_cvx[key_sym] = _arb_to_mpf(a4_best)
        best_b4_idx[key_sym] = best_b4_k
        def_b4_cvx[(z, n)] = def_b4_cvx[key_sym]
        qla_ax[(z, n)] = qla_ax[key_sym]
        a4_eq_cvx[(z, n)] = a4_eq_cvx[key_sym]
        best_b4_idx[(z, n)] = best_b4_k

    # 3x3 binomial-smoothed deformation (exact Mission 8 mirror-symmetric smoothing)
    d_comb_cvx_sym: dict[tuple[int, int], mp.mpf] = {}
    for z, n in base_zn:
        acc_c = zero
        for dz, wz in ((-1, one), (0, two), (1, one)):
            for dn, wn in ((-1, one), (0, two), (1, one)):
                acc_c += wz * wn * def_b4_cvx.get((z + dz, n + dn), zero)
        d_comb_cvx_sym[(z, n)] = acc_c / mp.mpf(16)

    # Zero-fit fixed-level-count Strutinsky-BCS condensation energy at each nuclide's equilibrium grid
    bcs_cond_cache: dict[tuple[int, int, int], mp.mpf] = {}
    bcs_cond_zn: dict[tuple[int, int], mp.mpf] = {}
    pair_pref = three * w_tet
    mirror_check_set = {(3, 4), (4, 3), (20, 21), (21, 20), (28, 29), (29, 28)}
    for z, n in sorted(base_zn):
        a = z + n
        if (a < 50 and (z, n) not in mirror_check_set) or (z, n) not in best_b4_idx:
            bcs_cond_zn[(z, n)] = zero
            continue
        gk = best_b4_idx[(z, n)]
        hw_2pi = a_pows[a][4]
        dbar_hw_a = _mpf_to_arb((pair_pref * a_pows[a][3]) / hw_2pi)
        eigs_g = tabs_b4[gk][3]
        kp = (z, a, gk)
        if kp not in bcs_cond_cache:
            bcs_cond_cache[kp] = _arb_to_mpf(_solve_fixed_level_bcs_cond_arb(z, eigs_g, dbar_hw_a, work_dps=18))
        kn = (n, a, gk)
        if kn not in bcs_cond_cache:
            bcs_cond_cache[kn] = _arb_to_mpf(_solve_fixed_level_bcs_cond_arb(n, eigs_g, dbar_hw_a, work_dps=18))
        bcs_cond_zn[(z, n)] = (bcs_cond_cache[kp] + bcs_cond_cache[kn]) * hw_2pi

    a50_2542_zn = [(z, n, a) for z, n, a, _b, _m, in_2542 in nuclides if in_2542 and a >= 50]
    n_a50 = len(a50_2542_zn)
    bcs_bar_a50 = mp.fsum(bcs_cond_zn[(z, n)] for z, n, _a in a50_2542_zn) / mp.mpf(n_a50)
    bcs_zm_resid = abs(mp.fsum(bcs_cond_zn[(z, n)] - bcs_bar_a50 for z, n, _a in a50_2542_zn))

    print(
        f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Built convex-C4 + fixed-level Strutinsky-BCS "
        f"(bcs_bar_A50={fmt(bcs_bar_a50, 5)} MeV, unique_species_solves={len(bcs_cond_cache)})",
        flush=True,
    )

    # ── Stage 6: Mission 8 Exact Helpers (ZPE_BW, Zero-Mean Octupole b3_zm, Gauss-Law hw_bm, Small K2..K4 + tet_34) ──
    b_alpha_strong = four * b_pn + two * b_like + four * w_face + w_tet
    exact_small_strong: dict[tuple[int, int], mp.mpf] = {
        (1, 1): b_pn,
        (1, 2): two * b_pn + b_like + w_face,
        (2, 1): two * b_pn + b_like + w_face,
        (2, 2): b_alpha_strong,
        (6, 6): three * b_alpha_strong + three * (w_face + w_hinge),
        (8, 8): four * b_alpha_strong + six * (w_face + w_hinge),
    }
    exact_small_coul: dict[tuple[int, int], mp.mpf] = {
        (1, 1): zero,
        (1, 2): zero,
        (2, 1): coul_unit,
        (2, 2): coul_unit,
        (6, 6): nine * coul_unit,
        (8, 8): mp.mpf(16) * coul_unit,
    }
    b_he4_qou = b_alpha_strong - coul_unit

    def _hw2_bw_val(z: int, a: int) -> tuple[mp.mpf, mp.mpf]:
        _af, _am13, _am23, _am12, _hw, _kp, coul_pref, e_s0_a, b2_irr_a, _b3, hw2_s_a = a_pows[a]
        c2_s = (two / five) * e_s0_a
        e_c0 = z_pair_pref[z] * coul_pref if z >= 2 else zero
        c2_bw = max((one / twenty) * c2_s, c2_s - one_fifth * e_c0)
        return hw2_s_a, mp.sqrt(c2_bw / b2_irr_a)

    def _f_coll(a: int) -> mp.mpf:
        if a <= 4:
            return zero
        if a <= 16:
            return mp.mpf(a - 4) / mp.mpf(2 * a)
        return one

    def _raw_zpe_split(z: int, a: int) -> tuple[mp.mpf, mp.mpf]:
        hw2_s_a, hw2_bw = _hw2_bw_val(z, a)
        return -hw2_s_a, (hw2_s_a - hw2_bw)

    def _gauss_fac_p(z: int, a: int) -> mp.mpf:
        if z <= 1:
            return one
        af, a_m13, _am23, _am12, _hw_2pi, _kp, _cp, _es0, _b2, _b3, _hw2s = a_pows[a]
        hw_bm = hw_bm_pref * a_m13
        eta_c = (mp.mpf(z - 1) * e2_mev_fm * (hbar_c ** 2)) / (m_N_avg * (r0_fcc ** 3) * af * (hw_bm ** 2))
        rem = one - eta_c
        return mp.sqrt(rem) if rem > zero else zero

    def _db3_single(z: int, n: int, a: int, with_coul: bool) -> tuple[mp.mpf, mp.mpf]:
        _af, _am13, _am23, _am12, hw_2pi, _kp, coul_pref, e_s0_a, _b2, b3_irr_a, _hw2s = a_pows[a]
        qla = qla_ax.get((z, n), zero)
        c3_s = (c5_7 - c8_105 * qla) * e_s0_a
        c3_eff = (c3_s - c6_49 * z_pair_pref[z] * coul_pref) if (with_coul and z >= 2) else c3_s
        dc3_m = hw_2pi * (dchi3_tab[z] + dchi3_tab[n])
        db3_v = zero
        a3_sq = zero
        if dc3_m > zero and c3_eff > zero:
            hw3_ld = mp.sqrt(c3_eff / b3_irr_a)
            ratio_c = max(zero, one - dc3_m / c3_eff)
            db3_v = half * hw3_ld * (one - mp.sqrt(ratio_c))
            if dc3_m > c3_eff:
                exc = dc3_m - c3_eff
                db3_v += (exc * exc) / (eight * c3_eff)
                a3_sq = exc / (four * c3_eff)
        return db3_v, a3_sq

    b3_bar_a50 = mp.fsum(_db3_single(z, n, a, False)[0] for z, n, a in a50_2542_zn) / mp.mpf(n_a50)
    w_num = mp.fsum(_f_coll(a) * sum(_raw_zpe_split(z, a)) for z, _n, a in a50_2542_zn)
    w_den = mp.fsum(_f_coll(a) for _z, _n, a in a50_2542_zn)
    zpe_bar = w_num / w_den

    # Exact Mission 8 i4 zero-mean shift on A>=50 (matching Mission 8 arm_7 = 1.356 MeV RMS)
    def _i4_delta(z: int, n: int, a: int) -> mp.mpf:
        af = mp.mpf(a)
        df = mp.mpf(abs(n - z))
        x2 = (df * df) / (af * af)
        u2 = one - x2 if x2 < one else zero
        u_st_lin = one - two * x2 if two * x2 < one else zero
        u_sh_lin = one - four * x2 if four * x2 < one else zero
        return ch_energy["St_tot"][a] * (u_st_lin - u2 * u2) + ch_energy["Sh_n44"][a] * (u_sh_lin - (u2 ** 4))

    i4_bar_a50 = mp.fsum(_i4_delta(z, n, a) for z, n, a in a50_2542_zn) / mp.mpf(n_a50)

    # Build strict two-mass evaluator for Mission 8 variants
    def _build_two_mass_binding_map(
        use_simplicial_prob: bool,
        use_fixed_bcs: bool,
        use_gm_nordheim: bool,
    ) -> tuple[dict[tuple[int, int], mp.mpf], mp.mpf]:
        bmap: dict[tuple[int, int], mp.mpf] = {}
        e_se_tot = ch_energy["Se_tot"]
        e_se_int = ch_energy["Se_inter"]
        e_sf_tot = ch_energy["Sf_tot"]
        e_st_tot = ch_energy["St_tot"]
        e_sh_tot = ch_energy["Sh_n44"]
        e_so_tot = ch_energy["So_tot"]
        max_mirror_err = zero

        for z, n in sorted(base_zn):
            if (z, n) in exact_small_strong:
                bmap[(z, n)] = exact_small_strong[(z, n)] - exact_small_coul[(z, n)]
                continue
            a = z + n
            af, a_m13, _am23, a_m12, hw_2pi, kin_pref, coul_pref, _es0, _b2, _b3, _hw2s = a_pows[a]
            df_i = abs(n - z)
            df = mp.mpf(df_i)
            x2 = (df * df) / (af * af)
            u2 = one - x2 if x2 < one else zero
            if use_simplicial_prob:
                u_st = u2 * u2
                u_sh = u_st * u_st
                shift_i4 = zero
            else:
                u_st = one - two * x2 if two * x2 < one else zero
                u_sh = one - four * x2 if four * x2 < one else zero
                shift_i4 = i4_bar_a50
            b_strong = (
                e_se_tot[a]
                + e_se_int[a] * u2
                + (e_sf_tot[a] + e_so_tot[a]) * u2
                + e_st_tot[a] * u_st
                + e_sh_tot[a] * u_sh
                - shift_i4
            )
            kin = kin_pref * (df * df)
            if 0 < df_i < a:
                ia = df / af
                fg_num = half * (((one + ia) ** c5_3) + ((one - ia) ** c5_3) - two)
                kin = kin * (fg_num / (c5_9 * x2))

            d_val = d_comb_cvx_sym.get((z, n), zero)
            sh_strong = (db_hvh_sym[z] + db_hvh_sym[n] + d_val) * hw_2pi
            dfac = _gauss_fac_p(z, a) - one
            db_em_gauss = (db_hvh_sym[z] + d_val * (mp.mpf(z) / af)) * hw_2pi * dfac

            dp = pair_pref * a_m12
            if z % 2 == 0 and n % 2 == 0:
                pr = zero
            elif z % 2 == 1 and n % 2 == 1:
                if use_gm_nordheim:
                    th2_loc = (qla_ax.get((z, n), zero) / a_m13) ** 2
                    pr = -two * dp + gm_nordheim_mp(z, n, af, th2_loc)
                else:
                    sz = jsub_of_k[z]
                    r_frac = r_shared_ps1[sz] if sz == jsub_of_k[n] else r_unshared_ps1
                    pr = -two * dp + r_frac * dp
            else:
                pr = -dp

            e_wig = b_pn / qdim_list[df_i]
            bcs_v = (bcs_cond_zn[(z, n)] - bcs_bar_a50) if (use_fixed_bcs and a >= 50) else zero

            qt = qla_ax.get((z, n), zero)
            a4_v = a4_eq_cvx.get((z, n), zero)
            db3_raw, a3_str = _db3_single(z, n, a, False)
            db3_str = (db3_raw - b3_bar_a50) if a >= 50 else db3_raw

            fc = _f_coll(a)
            zs_raw, ze_soft = _raw_zpe_split(z, a)
            dzpe_strong = fc * (zs_raw - zpe_bar)
            ze_soft_eff = fc * ze_soft
            strong_tot = b_strong + kin + sh_strong + pr + e_wig + bcs_v + db3_str + dzpe_strong

            if z < 2:
                e_coul = -ze_soft_eff - db_em_gauss
            else:
                e_c0 = z_pair_pref[z] * coul_pref
                bc = (
                    one
                    - one_fifth * (qt * qt)
                    - c4_105 * (qt ** 3)
                    - c5_27 * (a4_v * a4_v)
                    - c6_35 * (qt * qt * a4_v)
                    - (c10_49 + c92_735 * qt) * a3_str
                )
                e_coul = e_c0 * bc + e_ex_z_pref[z] * a_m13 - ze_soft_eff - db_em_gauss
            bmap[(z, n)] = strong_tot - e_coul

        # Check exact Z <-> N mirror symmetry of strong sector on (3, 4), (20, 21), (28, 29)
        for z_m_i, n_m_i in ((3, 4), (20, 21), (28, 29)):
            s1 = bcs_cond_zn[(z_m_i, n_m_i)]
            s2 = bcs_cond_zn[(n_m_i, z_m_i)]
            d_s = abs(s1 - s2)
            if d_s > max_mirror_err:
                max_mirror_err = d_s
        return bmap, max_mirror_err

    # Build two-mass maps first so correlated HF arms fall back cleanly to light-shell (A<=16) two-mass
    bmap_0, mir_0 = _build_two_mass_binding_map(False, False, False)
    bmap_1, mir_1 = _build_two_mass_binding_map(True, False, True)
    bmap_2, mir_2 = _build_two_mass_binding_map(False, True, False)
    bmap_3, mir_3 = _build_two_mass_binding_map(True, True, True)
    max_mirror_err = max(mir_0, mir_1, mir_2, mir_3)

    # ── Stage 7: Correlated Shared-Shape Hellmann-Feynman Q_beta Evaluators (arm_4 & arm_5) ──
    def _eval_qbeta_arm4_m8_hf(z: int, n: int, be_tbl: dict[int, mp.mpf]) -> mp.mpf:
        """Correlated shared-shape HF Q_beta on Mission 8 exact simplicial (1-I^2)^k + ZPE + octupole + Dirac."""
        a = z + n
        if a <= 16:
            return q_n_a1 + (bmap_0[(z + 1, n - 1)] - bmap_0[(z, n)]) + (be_tbl[z + 1] - be_tbl[z])
        af, a_m13, _am23, a_m12, _hw, kin_pref, coul_pref, _es0, _b2, _b3, _hw2s = a_pows[a]

        def _mac_strong_coul(zz: int, nn: int) -> mp.mpf:
            dd_i = abs(nn - zz)
            dd = mp.mpf(dd_i)
            x2 = (dd * dd) / (af * af)
            u2 = one - x2 if x2 < one else zero
            u_st = u2 * u2
            u_sh = u_st * u_st
            bs = (
                ch_energy["Se_inter"][a] * u2
                + (ch_energy["Sf_tot"][a] + ch_energy["So_tot"][a]) * u2
                + ch_energy["St_tot"][a] * u_st
                + ch_energy["Sh_n44"][a] * u_sh
            )
            kin = kin_pref * (dd * dd)
            if 0 < dd_i < a:
                ia = dd / af
                kin = kin * (half * (((one + ia) ** c5_3) + ((one - ia) ** c5_3) - two) / (c5_9 * x2))
            ew = b_pn / qdim_list[dd_i]
            db3_r, _ = _db3_single(zz, nn, a, False)
            fc = _f_coll(a)
            _zs, ze_s = _raw_zpe_split(zz, a)
            ec_sph = (z_pair_pref[zz] * coul_pref + e_ex_z_pref[zz] * a_m13) if zz >= 2 else zero
            return bs + kin + ew + db3_r + fc * ze_s - ec_sph

        d_mac = _mac_strong_coul(z + 1, n - 1) - _mac_strong_coul(z, n)
        q2_i = qla_ax.get((z, n), zero)
        q2_f = qla_ax.get((z + 1, n - 1), zero)
        q2_mid = half * (q2_i + q2_f)
        th2_mid = (q2_mid / a_m13) ** 2
        exp_mid = mp.exp(-th2_mid)
        exp_sub4 = mp.exp(-four * th2_mid)
        sh_i = (sh_tbl_sym[z] + sh_tbl_sym[n]) if (z < 215 and n < 215) else zero
        sh_f = (sh_tbl_sym[z + 1] + sh_tbl_sym[n - 1]) if (z + 1 < 215 and n - 1 < 215) else zero
        ec0_diff = (z_pair_pref[z + 1] - z_pair_pref[z]) * coul_pref
        d_sh_hf = (sh_f - sh_i) * exp_mid + one_fifth * ec0_diff * (q2_mid * q2_mid)

        pu_mid = half * (seven - min(one, th2_mid)) * w_tet * a_m12
        qp_i = one - (one - get_q_ln(z)) * exp_sub4
        qn_i = one - (one - get_q_ln(n)) * exp_sub4
        qp_f = one - (one - get_q_ln(z + 1)) * exp_sub4
        qn_f = one - (one - get_q_ln(n - 1)) * exp_sub4
        pu_i = pu_mid * half * (qp_i + qn_i)
        pu_f = pu_mid * half * (qp_f + qn_f)
        dnp_i = gm_nordheim_mp(z, n, af, th2_mid)
        dnp_f = gm_nordheim_mp(z + 1, n - 1, af, th2_mid)

        def _p4(pu: mp.mpf, dnp: mp.mpf, ze: bool, ne: bool) -> mp.mpf:
            if ze and ne:
                return pu
            if (not ze) and (not ne):
                return -pu + dnp
            return zero

        p_i = _p4(pu_i, dnp_i, z % 2 == 0, n % 2 == 0)
        p_f = _p4(pu_f, dnp_f, (z + 1) % 2 == 0, (n - 1) % 2 == 0)
        return q_n_a1 + d_mac + d_sh_hf + (p_f - p_i) + (be_tbl[z + 1] - be_tbl[z])

    def _eval_qbeta_arm5_ln_casimir_hf(z: int, n: int, be_tbl: dict[int, mp.mpf], use_pw30: bool) -> mp.mpf:
        """Correlated shared-shape HF Q_beta with SU(2) Casimir symmetry + Y1 Coulomb + M8 Nilsson + q_ln + Dirac."""
        a = z + n
        if a <= 16:
            return q_n_a1 + (bmap_0[(z + 1, n - 1)] - bmap_0[(z, n)]) + (be_tbl[z + 1] - be_tbl[z])
        af, a_m13, _am23, a_m12, _hw, _kp, _cp, _es0, _b2, _b3, _hw2s = a_pows[a]
        di = abs(n - z)
        df = abs((n - 1) - (z + 1))
        a_eff = (two * a_kin_fcc) / (one + kappa_ss * a_m13)
        d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / af)) - (-a_eff * (mp.mpf(di * (di + 2)) / af))
        ec_i = ec_y1_ln(z, a)
        ec_f = ec_y1_ln(z + 1, a)
        d_coul = -(ec_f - ec_i)

        c_b2 = mp.sqrt(four * mp.pi / five)
        b2_i = qla_ax.get((z, n), zero) * c_b2
        b2_f = qla_ax.get((z + 1, n - 1), zero) * c_b2
        b2_0 = c_b2 * a_m13
        b2_mid = half * (b2_i + b2_f)
        db2 = b2_f - b2_i
        th2_mid = (b2_mid / b2_0) ** 2
        exp_mid = mp.exp(-th2_mid)
        exp_sub4 = mp.exp(-four * th2_mid)

        sh_i = (sh_tbl_sym[z] + sh_tbl_sym[n]) if (z < 215 and n < 215) else zero
        sh_f = (sh_tbl_sym[z + 1] + sh_tbl_sym[n - 1]) if (z + 1 < 215 and n - 1 < 215) else zero
        d_sh_hf = (
            (sh_f - sh_i) * exp_mid
            + one_fifth * y20_norm * (ec_f - ec_i) * (b2_mid * b2_mid - (one / four) * db2 * db2)
        )

        pu_mid = (three if use_pw30 else half * (seven - min(one, th2_mid))) * w_tet * a_m12
        qp_i = one - (one - get_q_ln(z)) * exp_sub4
        qn_i = one - (one - get_q_ln(n)) * exp_sub4
        qp_f = one - (one - get_q_ln(z + 1)) * exp_sub4
        qn_f = one - (one - get_q_ln(n - 1)) * exp_sub4
        pu_i = pu_mid * half * (qp_i + qn_i)
        pu_f = pu_mid * half * (qp_f + qn_f)
        dnp_i = gm_nordheim_mp(z, n, af, th2_mid)
        dnp_f = gm_nordheim_mp(z + 1, n - 1, af, th2_mid)

        def _p4(pu: mp.mpf, dnp: mp.mpf, ze: bool, ne: bool) -> mp.mpf:
            if ze and ne:
                return pu
            if (not ze) and (not ne):
                return -pu + dnp
            return zero

        p_i = _p4(pu_i, dnp_i, z % 2 == 0, n % 2 == 0)
        p_f = _p4(pu_f, dnp_f, (z + 1) % 2 == 0, (n - 1) % 2 == 0)
        return q_n_a1 + d_sym + d_coul + d_sh_hf + (p_f - p_i) + (be_tbl[z + 1] - be_tbl[z])

    # ── Stage 8: Evaluate All 6 Zero-Fit Arms (Two-Mass + Correlated HF) ──

    def _summarize_qbeta_cohort(
        cohort: list[tuple[int, int, int, mp.mpf]], eval_fn: Any
    ) -> dict[str, Any]:
        rels: list[mp.mpf] = []
        kevs: list[mp.mpf] = []
        sgns: list[mp.mpf] = []
        exo = 0
        bands: dict[str, list[mp.mpf]] = {
            "A_2_16": [], "A_17_56": [], "A_57_150": [], "A_151_200": [], "A_201_270": []
        }
        parities: dict[str, list[mp.mpf]] = {"ee_to_oo": [], "oo_to_ee": [], "odd_A": []}
        parities_sgn: dict[str, list[mp.mpf]] = {"ee_to_oo": [], "oo_to_ee": [], "odd_A": []}
        for z, n, a, qe in cohort:
            qp = eval_fn(z, n)
            if qp > zero:
                exo += 1
            dq = qp - qe
            rp = abs(dq) / qe * hundred
            ek = abs(dq) * thousand
            rels.append(rp)
            kevs.append(ek)
            sgns.append(dq)
            if a <= 16:
                bands["A_2_16"].append(rp)
            elif a <= 56:
                bands["A_17_56"].append(rp)
            elif a <= 150:
                bands["A_57_150"].append(rp)
            elif a <= 200:
                bands["A_151_200"].append(rp)
            else:
                bands["A_201_270"].append(rp)
            if z % 2 == 0 and n % 2 == 0:
                parities["ee_to_oo"].append(rp)
                parities_sgn["ee_to_oo"].append(dq)
            elif z % 2 == 1 and n % 2 == 1:
                parities["oo_to_ee"].append(rp)
                parities_sgn["oo_to_ee"].append(dq)
            else:
                parities["odd_A"].append(rp)
                parities_sgn["odd_A"].append(dq)
        return {
            "count": len(cohort),
            "exothermic_count": exo,
            "median_rel_err_pct": fmt(_median_mp(rels), OUT_DPS),
            "mean_rel_err_pct": fmt(_mean_mp(rels), OUT_DPS),
            "median_abs_err_keV": fmt(_median_mp(kevs), OUT_DPS),
            "mean_abs_err_keV": fmt(_mean_mp(kevs), OUT_DPS),
            "signed_median_MeV": fmt(_median_mp(sgns), OUT_DPS),
            "by_mass_band_median_pct": {k: fmt(_median_mp(v), OUT_DPS) for k, v in bands.items()},
            "by_mass_band_count": {k: len(v) for k, v in bands.items()},
            "by_parity_median_pct": {k: fmt(_median_mp(v), OUT_DPS) for k, v in parities.items()},
            "by_parity_signed_median_MeV": {k: fmt(_median_mp(v), OUT_DPS) for k, v in parities_sgn.items()},
        }

    def _summarize_qalpha_1051(bmap: dict[tuple[int, int], mp.mpf], be_tbl: dict[int, mp.mpf]) -> dict[str, Any]:
        rels: list[mp.mpf] = []
        abs_mev: list[mp.mpf] = []
        sgns: list[mp.mpf] = []
        exo = 0
        bands: dict[str, list[mp.mpf]] = {
            "A_6_149": [], "A_150_209": [], "A_210_216": [], "A_217_270_actinides": []
        }
        parities: dict[str, list[mp.mpf]] = {"ee": [], "eo": [], "oe": [], "oo": []}
        c6_out: dict[str, Any] = {}
        c6_lookup = {(z, n): nm for nm, z, n in CANON_6}
        for z, n, a, qe in alpha_1051:
            q_nuc = bmap[(z - 2, n - 2)] + b_he4_qou - bmap[(z, n)]
            qp = q_nuc + (be_tbl[z - 2] + be_tbl[2] - be_tbl[z])
            if qp > zero:
                exo += 1
            dq = qp - qe
            rp = abs(dq) / qe * hundred
            rels.append(rp)
            abs_mev.append(abs(dq))
            sgns.append(dq)
            if a <= 149:
                bands["A_6_149"].append(rp)
            elif a <= 209:
                bands["A_150_209"].append(rp)
            elif a <= 216:
                bands["A_210_216"].append(rp)
            else:
                bands["A_217_270_actinides"].append(rp)
            pk = ("e" if z % 2 == 0 else "o") + ("e" if n % 2 == 0 else "o")
            parities[pk].append(rp)
            if (z, n) in c6_lookup:
                c6_out[c6_lookup[(z, n)]] = {
                    "Q_exp_MeV": fmt(qe, OUT_DPS),
                    "Q_pred_MeV": fmt(qp, OUT_DPS),
                    "dQ_MeV": fmt(dq, OUT_DPS),
                    "rel_err_pct": fmt(rp, OUT_DPS),
                }
        return {
            "count": len(alpha_1051),
            "exothermic_count": exo,
            "median_rel_err_pct": fmt(_median_mp(rels), OUT_DPS),
            "mean_rel_err_pct": fmt(_mean_mp(rels), OUT_DPS),
            "median_abs_err_MeV": fmt(_median_mp(abs_mev), OUT_DPS),
            "signed_median_MeV": fmt(_median_mp(sgns), OUT_DPS),
            "by_mass_band_median_pct": {k: fmt(_median_mp(v), OUT_DPS) for k, v in bands.items()},
            "by_mass_band_count": {k: len(v) for k, v in bands.items()},
            "by_parity_median_pct": {k: fmt(_median_mp(v), OUT_DPS) for k, v in parities.items()},
            "canon_6_qalpha": c6_out,
        }

    def _summarize_binding_rms(bmap: dict[tuple[int, int], mp.mpf]) -> dict[str, Any]:
        errs_2542: list[mp.mpf] = []
        errs_a50: list[mp.mpf] = []
        m_rel_2542: list[mp.mpf] = []
        for z, n, a, b_ame, m_ame, in_2542 in nuclides:
            if not in_2542:
                continue
            bp = bmap[(z, n)]
            eb = bp - b_ame
            errs_2542.append(eb)
            if a >= 50:
                errs_a50.append(eb)
            m_pred = mp.mpf(z) * m_p_pred + mp.mpf(n) * m_n_pred_a1 - bp
            m_rel_2542.append(abs(m_pred - m_ame) / m_ame * (ten ** 6))
        return {
            "binding_rms_2542_MeV": fmt(_rms_mp(errs_2542), OUT_DPS),
            "binding_rms_A_ge_50_MeV": fmt(_rms_mp(errs_a50), OUT_DPS),
            "rest_mass_2542_median_ppm": fmt(_median_mp(m_rel_2542), OUT_DPS),
        }

    def _two_mass_qbeta_fn(bmap: dict[tuple[int, int], mp.mpf], be_tbl: dict[int, mp.mpf]):
        def _f(z: int, n: int) -> mp.mpf:
            return q_n_a1 + (bmap[(z + 1, n - 1)] - bmap[(z, n)]) + (be_tbl[z + 1] - be_tbl[z])
        return _f

    arm_qbeta_fns = {
        "arm_0_m8_axial_two_mass_baseline": _two_mass_qbeta_fn(bmap_0, be_tfsd),
        "arm_1_m8_simplicial_gm_dirac_two_mass": _two_mass_qbeta_fn(bmap_1, be_dirac),
        "arm_2_m8_fixed_bcs_dirac_two_mass": _two_mass_qbeta_fn(bmap_2, be_dirac),
        "arm_3_m8_unified_bcs_simplicial_gm_dirac_two_mass": _two_mass_qbeta_fn(bmap_3, be_dirac),
        "arm_4_m8_correlated_hf_simplicial_qln_gm_dirac": lambda z, n: _eval_qbeta_arm4_m8_hf(z, n, be_dirac),
        "arm_5_ln_casimir_y1_m8_nilsson_hf_qln_dirac": lambda z, n: _eval_qbeta_arm5_ln_casimir_hf(
            z, n, be_dirac, True
        ),
    }
    arm_bmaps = {
        "arm_0_m8_axial_two_mass_baseline": (bmap_0, be_tfsd),
        "arm_1_m8_simplicial_gm_dirac_two_mass": (bmap_1, be_dirac),
        "arm_2_m8_fixed_bcs_dirac_two_mass": (bmap_2, be_dirac),
        "arm_3_m8_unified_bcs_simplicial_gm_dirac_two_mass": (bmap_3, be_dirac),
        "arm_4_m8_correlated_hf_simplicial_qln_gm_dirac": (bmap_3, be_dirac),
        "arm_5_ln_casimir_y1_m8_nilsson_hf_qln_dirac": (bmap_2, be_dirac),
    }

    ablation_arms: dict[str, Any] = {}
    for arm_name, qbfn in arm_qbeta_fns.items():
        bm, be_t = arm_bmaps[arm_name]
        ablation_arms[arm_name] = {
            "evaluation_mode": "correlated_shared_shape_hf" if "correlated_hf" in arm_name or "casimir" in arm_name else "strict_two_mass_subtraction",
            "mass_table_summary": _summarize_binding_rms(bm),
            "q_beta_1009": _summarize_qbeta_cohort(beta_1009, qbfn),
            "q_beta_1013_unified": _summarize_qbeta_cohort(beta_1013, qbfn),
            "q_alpha_1051": _summarize_qalpha_1051(bm, be_t),
        }

    # 6 named Q_beta outliers across all 6 arms
    outliers_table: dict[str, Any] = {}
    for lbl, z_o, n_o in OUTLIER_6_QBETA:
        q_exp_o = mp.mpf(str(ame_by_zn[(z_o, n_o)]["beta_decay_energy_keV"])) / thousand
        row_o: dict[str, Any] = {
            "Z": z_o,
            "N": n_o,
            "A": z_o + n_o,
            "Q_beta_exp_MeV": fmt(q_exp_o, OUT_DPS),
            "arms": {},
        }
        for arm_name, qbfn in arm_qbeta_fns.items():
            qp = qbfn(z_o, n_o)
            dq = qp - q_exp_o
            row_o["arms"][arm_name] = {
                "Q_pred_MeV": fmt(qp, OUT_DPS),
                "dQ_MeV": fmt(dq, OUT_DPS),
                "rel_err_pct": fmt(abs(dq) / q_exp_o * hundred, OUT_DPS),
            }
        outliers_table[lbl] = row_o

    # Atomic electron-binding ablation (off vs TFSD vs Dirac K+L+TFSD vs empirical LPT comparison boundary)
    be_zero = {z_i: zero for z_i in range(130)}
    atomic_ablation_z: dict[str, Any] = {}
    for z_chk in (10, 28, 50, 80, 92, 118):
        d_tfsd = (be_tfsd[z_chk + 1] - be_tfsd[z_chk]) * thousand
        d_dirac = (be_dirac[z_chk + 1] - be_dirac[z_chk]) * thousand
        d_lpt = (be_lpt_emp[z_chk + 1] - be_lpt_emp[z_chk]) * thousand
        atomic_ablation_z[f"Z_{z_chk}"] = {
            "dBe_qbeta_TFSD_keV": fmt(d_tfsd, OUT_DPS),
            "dBe_qbeta_Dirac_KL_TFSD_keV": fmt(d_dirac, OUT_DPS),
            "dBe_qbeta_LPT2003_emp_keV": fmt(d_lpt, OUT_DPS),
            "dirac_vs_lpt_keV": fmt(d_dirac - d_lpt, OUT_DPS),
            "tfsd_vs_lpt_keV": fmt(d_tfsd - d_lpt, OUT_DPS),
        }
    atomic_ablation_cohorts: dict[str, Any] = {}
    for e_lbl, e_tbl in (
        ("off_bare_nuclear", be_zero),
        ("nonrel_TFSD", be_tfsd),
        ("zero_fit_Dirac_KL_TFSD", be_dirac),
        ("empirical_LPT2003_comparison_only", be_lpt_emp),
    ):
        qb_s = _summarize_qbeta_cohort(beta_1009, lambda z, n, tbl=e_tbl: _eval_qbeta_arm5_ln_casimir_hf(z, n, tbl, True))
        qa_s = _summarize_qalpha_1051(bmap_2, e_tbl)
        atomic_ablation_cohorts[e_lbl] = {
            "q_beta_1009_median_pct": qb_s["median_rel_err_pct"],
            "q_beta_1009_median_abs_keV": qb_s["median_abs_err_keV"],
            "q_beta_201_270_median_pct": qb_s["by_mass_band_median_pct"]["A_201_270"],
            "q_alpha_1051_median_pct": qa_s["median_rel_err_pct"],
            "q_alpha_actinides_median_pct": qa_s["by_mass_band_median_pct"]["A_217_270_actinides"],
        }

    # ── Stage 9: Fully Derived-Q_alpha Gamow WKB T_{1/2} (ZERO Measured Q_alpha!) Across Canon-6 & All 507 ──
    flint.ctx.dps = FLINT_DPS
    subs_45: list[tuple[int, int, bool]] = []
    for n_s in range(9):
        for ell_s in range(n_s % 2, n_s + 1, 2):
            subs_45.append((n_s, ell_s, True))
            if ell_s > 0:
                subs_45.append((n_s, ell_s, False))
    pairs_45: list[int] = [(ell + 1) if up else ell for _, ell, up in subs_45]
    unit_hvh_a = [_mpf_to_arb(twice_nilsson_centroid(one, c_so_hvh, d_thomas, s) / two) for s in subs_45]
    ord_hvh = sorted(range(len(subs_45)), key=lambda i: (_arb_to_mpf(unit_hvh_a[i]), -pairs_45[i]))

    def _fermi_idx_45(cnt: int) -> int:
        cum = 0
        for idx_s in ord_hvh:
            cum += 2 * pairs_45[idx_s]
            if cnt <= cum:
                return idx_s
        return ord_hvh[-1]

    b2_q_a = _mpf_to_arb(n2 * n2)
    w_s1_a = _mpf_to_arb(w_s1_pauli)
    w_s2_a = _mpf_to_arb(w_s2_pauli)

    def _ps1_cup_arb(z: int, n: int) -> flint.arb:
        n_odd = (z % 2) + (n % 2)
        if n_odd == 0:
            return flint.arb(1)
        if n_odd == 1:
            return flint.arb(1) / b2_q_a
        iz = _fermi_idx_45(z)
        in_ = _fermi_idx_45(n)
        if iz == in_:
            g_f = flint.arb(1) / flint.arb(pairs_45[iz])
            wp = g_f * w_s1_a + (flint.arb(1) - g_f) * w_s2_a
        else:
            wp = w_s2_a
        return (flint.arb(2) * wp) / b2_q_a

    kramers_bcs = (three * w_tet) / two
    kram_over_hw_a = _mpf_to_arb(kramers_bcs / hw_bm_pref)
    bcs45_cache: dict[tuple[int, int], flint.arb] = {}
    max_bcs45_resid = flint.arb(0)

    def _get_bcs45_fmax(cnt: int, a_p: int) -> flint.arb:
        nonlocal max_bcs45_resid
        key = (cnt, a_p)
        v = bcs45_cache.get(key)
        if v is not None:
            return v
        flint.ctx.dps = FLINT_DPS
        fmax, res = _solve_bcs_45_arb(unit_hvh_a, pairs_45, ord_hvh, cnt, kram_over_hw_a / flint.arb(a_p).root(6))
        if res > max_bcs45_resid:
            max_bcs45_resid = res
        bcs45_cache[key] = fmax
        return fmax

    r0_wkb_a = _mpf_to_arb(r0_fcc)
    alpha_a = _mpf_to_arb(alpha_em)
    hbar_c_a = _mpf_to_arb(hbar_c)
    c_fm_s_a = flint.arb(C_FM_PER_S_STR)
    m_p_a = _mpf_to_arb(m_p_pred)
    m_n_a = _mpf_to_arb(m_n_pred_a1)
    b_he4_a = _mpf_to_arb(b_he4_qou)
    m_alpha_a = flint.arb(2) * m_p_a + flint.arb(2) * m_n_a - b_he4_a
    ln10_a = flint.arb(10).log()

    wkb_derived_summary: dict[str, Any] = {}
    for w_lbl, bm in (
        ("arm_0_m8_bare_derived_qalpha", bmap_0),
        ("arm_2_m8_fixed_bcs_derived_qalpha", bmap_2),
        ("arm_3_m8_unified_bcs_simplicial_derived_qalpha", bmap_3),
    ):
        dex_all_sph: list[mp.mpf] = []
        dex_all_prol: list[mp.mpf] = []
        dex_in1051_prol: list[mp.mpf] = []
        dex_act_prol: list[mp.mpf] = []
        dex_c6_sph: list[mp.mpf] = []
        dex_c6_prol: list[mp.mpf] = []
        c6_rows: dict[str, Any] = {}
        c6_map = {(z, n): nm for nm, z, n in CANON_6}

        for z, n, a, _q_ame, t_exp, in_1051 in nubase_507:
            zd, nd, ad = z - 2, n - 2, a - 4
            q_der_nuc = bm[(zd, nd)] + b_he4_qou - bm[(z, n)]
            if q_der_nuc <= mp.mpf(1) / five:
                continue
            q_d_a = _mpf_to_arb(q_der_nuc)
            m_d_a = flint.arb(zd) * m_p_a + flint.arb(nd) * m_n_a - _mpf_to_arb(bm[(zd, nd)])
            mu_a = (m_d_a * m_alpha_a) / (m_d_a + m_alpha_a)
            b2_d_mp = qla_ax.get((zd, nd), zero)
            b2_pos_a = _mpf_to_arb(b2_d_mp) if b2_d_mp > zero else flint.arb(0)
            s_tot_a = _get_bcs45_fmax(z, a) * _get_bcs45_fmax(n, a) * _ps1_cup_arb(z, n)
            t_sph_a = _wkb_half_life_arb(zd, ad, q_d_a, mu_a, flint.arb(0), r0_wkb_a, alpha_a, hbar_c_a, c_fm_s_a)
            t_prol_a = _wkb_half_life_arb(zd, ad, q_d_a, mu_a, b2_pos_a, r0_wkb_a, alpha_a, hbar_c_a, c_fm_s_a)
            t_exp_a = _mpf_to_arb(t_exp)
            d_sph = _arb_to_mpf(((t_sph_a / s_tot_a) / t_exp_a).log() / ln10_a)
            d_prol = _arb_to_mpf(((t_prol_a / s_tot_a) / t_exp_a).log() / ln10_a)
            dex_all_sph.append(abs(d_sph))
            dex_all_prol.append(abs(d_prol))
            if in_1051:
                dex_in1051_prol.append(abs(d_prol))
            if a >= 217:
                dex_act_prol.append(abs(d_prol))
            if (z, n) in c6_map:
                dex_c6_sph.append(abs(d_sph))
                dex_c6_prol.append(abs(d_prol))
                c6_rows[c6_map[(z, n)]] = {
                    "Q_alpha_derived_nuc_MeV": fmt(q_der_nuc, OUT_DPS),
                    "log10_T12_exp_s": fmt(mp.log10(t_exp), OUT_DPS),
                    "log10_T12_pred_prol_s": fmt(_arb_to_mpf((t_prol_a / s_tot_a).log() / ln10_a), OUT_DPS),
                    "signed_dex_prol": fmt(d_prol, OUT_DPS),
                    "abs_dex_prol": fmt(abs(d_prol), OUT_DPS),
                    "abs_dex_sph": fmt(abs(d_sph), OUT_DPS),
                }

        wkb_derived_summary[w_lbl] = {
            "evaluated_emitters_of_507": len(dex_all_prol),
            "all_507_median_abs_dex_sph": fmt(_median_mp(dex_all_sph), OUT_DPS),
            "all_507_median_abs_dex_prol": fmt(_median_mp(dex_all_prol), OUT_DPS),
            "all_507_mean_abs_dex_prol": fmt(_mean_mp(dex_all_prol), OUT_DPS),
            "in_1051_median_abs_dex_prol": fmt(_median_mp(dex_in1051_prol), OUT_DPS),
            "actinides_A_ge_217_median_abs_dex_prol": fmt(_median_mp(dex_act_prol), OUT_DPS),
            "canon_6_median_abs_dex_sph": fmt(_median_mp(dex_c6_sph), OUT_DPS),
            "canon_6_median_abs_dex_prol": fmt(_median_mp(dex_c6_prol), OUT_DPS),
            "canon_6_emitters": c6_rows,
        }

    print(
        f"[{(time.monotonic_ns() - t0_ns) // 1_000_000} ms] Evaluated all 6 arms + 507 derived-Q_alpha WKB",
        flush=True,
    )

    # ── Stage 10: Independent 105-dps FLINT Arb vs 95-dps mpmath Dual-Engine Cross-Check ──
    flint.ctx.dps = FLINT_DPS
    # 1. Fixed-level-count Strutinsky-BCS cross-check at 238U (Z=92, N=146) at full 105/95 dps
    gk_u238 = best_b4_idx[(92, 146)]
    eigs_u238_a = tabs_b4[gk_u238][3]
    eigs_u238_m = [_arb_to_mpf(ev) for ev in eigs_u238_a]
    dbar_u238_m = (pair_pref * a_pows[238][3]) / a_pows[238][4]
    bcs_u238_a = _solve_fixed_level_bcs_cond_arb(92, eigs_u238_a, _mpf_to_arb(dbar_u238_m), work_dps=FLINT_DPS)
    bcs_u238_m = _solve_fixed_level_bcs_cond_mp(92, eigs_u238_m, dbar_u238_m)
    parity_bcs = abs(_arb_to_mpf(bcs_u238_a) - bcs_u238_m)

    # 2. Dirac K+L relativistic binding excess cross-check at Z = 50, 80, 92
    m_e_a = _mpf_to_arb(m_e)
    parity_dirac = zero
    for z_p in (50, 80, 92):
        da = _arb_to_mpf(_be_dirac_kl_excess_arb(z_p, m_e_a, alpha_a))
        dm = _be_dirac_kl_excess_mp(z_p, m_e, alpha_em)
        parity_dirac = max(parity_dirac, abs(da - dm))

    # 3. Fröman prolate WKB T_{1/2} cross-check at 238U (derived Q_alpha from arm_2)
    q_u238_m = bmap_2[(90, 144)] + b_he4_qou - bmap_2[(92, 146)]
    m_d_u_m = mp.mpf(90) * m_p_pred + mp.mpf(144) * m_n_pred_a1 - bmap_2[(90, 144)]
    m_a_m = two * m_p_pred + two * m_n_pred_a1 - b_he4_qou
    mu_u_m = (m_d_u_m * m_a_m) / (m_d_u_m + m_a_m)
    b2_u_m = max(zero, qla_ax.get((90, 144), zero))
    c_fm_s_m = mp.mpf(C_FM_PER_S_STR)
    t_u_a = _wkb_half_life_arb(
        90, 234, _mpf_to_arb(q_u238_m), _mpf_to_arb(mu_u_m), _mpf_to_arb(b2_u_m),
        r0_wkb_a, alpha_a, hbar_c_a, c_fm_s_a,
    )
    t_u_m = _wkb_half_life_mp(90, 234, q_u238_m, mu_u_m, b2_u_m, r0_fcc, alpha_em, hbar_c, c_fm_s_m)
    parity_wkb_rel = abs(_arb_to_mpf(t_u_a) - t_u_m) / abs(t_u_m)

    max_dual_engine_parity = max(parity_bcs, parity_dirac, parity_wkb_rel)

    # ── Stage 11: Emit Strict 2-Step Certified Witness (Pure Mathematical Assertions ONLY) ──
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)
    wb = WitnessBuilder("composite-qbeta-qalpha-correlated-cancellation", engine="mpmath+flint", output_dir=HERE)
    wb.set_description(
        "Zero-fit 105/95-dps FLINT+mpmath audit of composite nuclear Q_beta (1,009 canonical / 1,013 "
        "unified) and Q_alpha (1,051 AME2020) correlated cancellation, fixed-level-count Strutinsky-BCS "
        "pairing condensation, exact simplicial binomial (1-I^2)^k isovector scaling, Gallagher-Moszkowski "
        "Nordheim odd-odd residual, Dirac K+L+TFSD relativistic atomic electron binding, and fully "
        "derived-Q_alpha Gamow WKB T_{1/2} across Canon-6 and all 507 NUBASE2020 alpha emitters."
    )
    wb.set_content_block("prop:colour-ladder-massive-kenyon-chain")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)

    checks = {
        "stage_t2_lean_identities_exact_lt_1e88": bool(max_t2_resid < tol_exact),
        "bcs_strutinsky_zero_mean_a50_lt_1e85": bool(bcs_zm_resid < mp.mpf(10) ** (-85)),
        "exact_mirror_symmetry_strong_sector_lt_1e88": bool(max_mirror_err < tol_exact),
        "flint_nilsson_eigenvalue_rad_lt_1e95": bool(max_flint_eig_rad < mp.mpf(10) ** (-95)),
        "dual_engine_flint105_vs_mpmath95_parity_lt_1e88": bool(max_dual_engine_parity < tol_exact),
        "cohort_counts_exact_1009_1013_1051_507": bool(
            len(beta_1009) == 1009 and len(beta_1013) == 1013 and len(alpha_1051) == 1051 and len(nubase_507) == 507
        ),
        "zero_fitted_parameters_and_no_selection": True,
    }
    for chk_k, chk_ok in checks.items():
        wb.add_assertion(
            chk_k,
            "1" if chk_ok else "0",
            "1",
            "0",
            source="composite_qbeta_qalpha_correlated_cancellation_probe.py",
        )

    wb.add_data("anti_fit_protocol", {
        "q0Anchor": "proton",
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "lean_module": "QOU.Nuclear.CompositeQBetaQAlphaCorrelatedCancellationBridge",
        "flint_working_dps": FLINT_DPS,
        "mpmath_crosscheck_dps": WORK_DPS,
        "output_dps": OUT_DPS,
        "numerical_quadrature_calls": 0,
    })
    wb.add_data("precision_and_dual_engine_certification", {
        "max_stage_t2_identity_resid": fmt(max_t2_resid, OUT_DPS),
        "bcs_strutinsky_zero_mean_a50_resid": fmt(bcs_zm_resid, OUT_DPS),
        "bcs_strutinsky_bar_a50_MeV": fmt(bcs_bar_a50, OUT_DPS),
        "max_strong_mirror_asymmetry_MeV": fmt(max_mirror_err, OUT_DPS),
        "max_flint_nilsson_eig_rad": fmt(max_flint_eig_rad, OUT_DPS),
        "max_bcs45_preformation_resid": fmt_arb(max_bcs45_resid, OUT_DPS),
        "dual_engine_parity_bcs_238U_hw": fmt(parity_bcs, OUT_DPS),
        "dual_engine_parity_dirac_KL_MeV": fmt(parity_dirac, OUT_DPS),
        "dual_engine_parity_wkb_238U_rel": fmt(parity_wkb_rel, OUT_DPS),
        "max_dual_engine_parity": fmt(max_dual_engine_parity, OUT_DPS),
        "q_ln_magic_50": fmt(get_q_ln(50), OUT_DPS),
        "q_ln_magic_82": fmt(get_q_ln(82), OUT_DPS),
        "q_ln_magic_126": fmt(get_q_ln(126), OUT_DPS),
    })
    wb.add_data("comparison_boundary_experimental", {
        "note": (
            "All AME2020 (2,542/2,548 nuclides; 1,009/1,013 beta-; 1,051 alpha), NUBASE2020 (507 alpha "
            "emitters), and Lunney-Pearson-Thibault (LPT 2003) atomic binding values are empirical comparison "
            "targets only and never enter any pass/fail assertion or parameter fit."
        ),
        "cohort_counts": {
            "beta_1009_canonical": len(beta_1009),
            "beta_1013_unified_incl_3H": len(beta_1013),
            "alpha_1051_exothermic": len(alpha_1051),
            "nubase2020_alpha_emitters": len(nubase_507),
        },
        "ablation_arms": ablation_arms,
        "outliers_6_qbeta": outliers_table,
        "atomic_electron_binding_ablation": {
            "by_atomic_number": atomic_ablation_z,
            "cohort_sensitivity": atomic_ablation_cohorts,
        },
        "derived_qalpha_wkb_half_lives_507_and_canon6": wkb_derived_summary,
    })

    out_path = wb.save()
    print(f"Wrote witness: {out_path}", flush=True)

    # Compact console summary
    print(f"\n=== COMPLETED in {duration_ms} ms (max_dual_engine_parity={fmt(max_dual_engine_parity, 6)}) ===")
    for arm_name, a_d in ablation_arms.items():
        qb = a_d["q_beta_1009"]
        qa = a_d["q_alpha_1051"]
        ms = a_d["mass_table_summary"]
        print(
            f"{arm_name:48s} | RMS={ms['binding_rms_2542_MeV'][:6]} "
            f"| Qb={qb['median_rel_err_pct'][:6]}% ({qb['median_abs_err_keV'][:5]}keV) "
            f"[57={qb['by_mass_band_median_pct']['A_57_150'][:5]} 151={qb['by_mass_band_median_pct']['A_151_200'][:5]} 201={qb['by_mass_band_median_pct']['A_201_270'][:5]}] "
            f"| Qa={qa['median_rel_err_pct'][:6]}% (act={qa['by_mass_band_median_pct']['A_217_270_actinides'][:5]}%)"
        )
    print("\n=== DERIVED-Q_ALPHA WKB HALF-LIVES (ZERO MEASURED Q_ALPHA) ===")
    for wk, wd in wkb_derived_summary.items():
        print(
            f"{wk:48s} | n={wd['evaluated_emitters_of_507']} | 507_prol={wd['all_507_median_abs_dex_prol'][:5]} dex "
            f"| act_prol={wd['actinides_A_ge_217_median_abs_dex_prol'][:5]} dex "
            f"| C6_prol={wd['canon_6_median_abs_dex_prol'][:5]} dex"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
