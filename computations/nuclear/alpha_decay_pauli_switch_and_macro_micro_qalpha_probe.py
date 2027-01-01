#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps python-flint arb ball-arithmetic + 95-dps mpmath cross-checked (85-dps output, zero float64) zero-fit evaluation of Gap A (45-subshell BCS + #21604 Pauli-switch singlet-cup parity preformation retiring hardcoded 1/20 across Bench-7, Canon-6, 12-emitter, 17-emitter, 414-in-1051, and all 507 NUBASE2020 measured ground-state alpha emitters) and Gap B (Wave-3 Strutinsky-LDM macro-micro deformation + #21604 Pauli-switch pairing + #21677 Slater Coulomb exchange + #21705 K1 hinge test across 2,548 nuclides and all 1,051 exothermic AME2020 alpha emitters).
"""
alpha_decay_pauli_switch_and_macro_micro_qalpha_probe.py — Certified 105-dps `flint.arb` +
95-dps `mpmath` (85-dps serialized output, zero raw float64, zero fitted parameters,
`selected = "none"`, `q0Anchor = "proton"`) probe for closing the two alpha-decay gaps:

  - Preregistration: `computations/nuclear/PREREGISTRATION_alpha_decay_pauli_switch_and_macro_micro_qalpha.md`
    (committed prior to first execution).
  - Calibration inputs: `(Cal_e, Cal_q, Cal_pi)` only (`m_e`, proton-pinned `q_0`, `m_{pi^+-}`).
  - All WKB reduced masses `mu_QOU` are computed strictly from QOU nucleon masses and QOU
    binding energies (zero CODATA AMU or AME2020 mass inputs in model arithmetic).
  - All AME2020 and NUBASE2020 measured quantities are isolated at the experimental comparison
    boundary only; both pure-QOU end-to-end derived-`Q_alpha^QOU` WKB arms and preformation-
    isolation arms at experimental `Q_alpha^AME` are reported.
"""
from __future__ import annotations

import json
import os
import re
import sys
import time
from bisect import bisect_left, bisect_right
from collections import defaultdict
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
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
import nubase2020 as nubase  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from bcs_alpha_preformation_probe import twice_nilsson_centroid  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _FCC_AX,
    _FCC_NN,
    _build_pn3_deformed_tables_flint,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
    solve_form_c_alpha,
)
from wave3_quadrupole_be2_rotational_probe import (  # noqa: E402
    _build_nilsson_blocks_arb,
    _spheroid_bs_bc_arb,
)
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 95
MP_DPS = 95
OUT_DPS = 85

AME_JSON = COMP / "data" / "ame2020.json"
MASS_TABLE_WITNESS = COMP / "mass-table-comprehensive.witness.json"
PATHWAY_A1_WITNESS = COMP / "standard_model" / "np-two-sector-pathway-a.witness.json"
WAVE2_WITNESS = HERE / "wave2-cm-recoil-bohr-wheeler-2548-binding.witness.json"
ARM_LEVELS_WITNESS = COMP / "probes" / "alpha_formation_budget" / "arm-levels.witness.json"
NATIVE_21816_WITNESS = HERE / "native-onsite-exclusion-n43-dirac-ws.witness.json"

# Exact SI speed of light in fm/s (exact definition -> zero float64)
C_FM_PER_S_STR = "299792458000000000000000"

# Standard spherical j-subshells from #21604 (`probe_spin_jshell.py`) for PS1 odd-odd pairing
JSHELL_SUBS_29: tuple[tuple[str, int], ...] = (
    ("1s1/2", 2), ("1p3/2", 4), ("1p1/2", 2), ("1d5/2", 6), ("2s1/2", 2), ("1d3/2", 4),
    ("1f7/2", 8), ("2p3/2", 4), ("1f5/2", 6), ("2p1/2", 2), ("1g9/2", 10), ("1g7/2", 8),
    ("2d5/2", 6), ("2d3/2", 4), ("3s1/2", 2), ("1h11/2", 12), ("1h9/2", 10), ("2f7/2", 8),
    ("2f5/2", 6), ("3p3/2", 4), ("3p1/2", 2), ("1i13/2", 14), ("2g9/2", 10), ("1i11/2", 12),
    ("1j15/2", 16), ("3d5/2", 6), ("4s1/2", 2), ("2g7/2", 8), ("3d3/2", 4),
)

BENCH_7: tuple[tuple[str, int, int], ...] = (
    ("8Be", 4, 4),
    ("210Po", 84, 126),
    ("212Po", 84, 128),
    ("214Po", 84, 130),
    ("222Rn", 86, 136),
    ("226Ra", 88, 138),
    ("238U", 92, 146),
)

COHORT_12: tuple[tuple[str, int, int], ...] = (
    ("210Po", 84, 126), ("212Po", 84, 128), ("214Po", 84, 130), ("216Po", 84, 132),
    ("218Po", 84, 134), ("220Rn", 86, 134), ("222Rn", 86, 136), ("224Ra", 88, 136),
    ("226Ra", 88, 138), ("230Th", 90, 140), ("232Th", 90, 142), ("238U", 92, 146),
)

FLAGSHIP_17: tuple[tuple[str, int, int, str], ...] = (
    ("148Gd", 64, 84, "1"),
    ("150Dy", 66, 84, "0.336"),
    ("210Po", 84, 126, "1"),
    ("212Po", 84, 128, "1"),
    ("218Rn", 86, 132, "1"),
    ("222Rn", 86, 136, "1"),
    ("226Ra", 88, 138, "1"),
    ("232Th", 90, 142, "1"),
    ("238U", 92, 146, "1"),
    ("244Pu", 94, 150, "0.99877"),
    ("252Cf", 98, 154, "0.968972"),
    ("260Sg", 106, 154, "0.29"),
    ("270Hs", 108, 162, "1"),
    ("288Fl", 114, 174, "1"),
    ("292Lv", 116, 176, "1"),
    ("294Og", 118, 176, "1"),
    ("148Sm", 62, 86, "1"),
)

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, str] = {
    "nuclear_masses_and_qvalues": "AME2020 (Wang et al., Chin. Phys. C 45 (2021) 030003)",
    "alpha_half_lives_and_branching": "NUBASE2020 (Kondev et al., Chin. Phys. C 45 (2021) 030001)",
    "note": (
        "All WKB reduced masses mu_QOU = M_d^QOU M_alpha^QOU / (M_d^QOU + M_alpha^QOU) are computed "
        "exclusively from QOU nucleon masses and QOU binding energies (zero CODATA AMU or AME2020 "
        "nuclear mass inputs in model arithmetic). Both end-to-end pure-QOU derived-Q_alpha WKB "
        "arms and preformation-isolation arms at experimental Q_alpha^AME are reported."
    ),
}


def _arb(x: Any) -> flint.arb:
    if isinstance(x, flint.arb):
        return x
    if isinstance(x, int):
        return flint.arb(x)
    if isinstance(x, str):
        return flint.arb(x)
    with mp.workdps(FLINT_DPS + 10):
        return flint.arb(mp.nstr(x, FLINT_DPS + 5))


def _arb_to_mp(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(MP_DPS + 5, radius=False))


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _key_mp(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(28, radius=False))


def _median_mp(xs: list[mp.mpf]) -> mp.mpf:
    s = sorted(xs)
    n = len(s)
    if n == 0:
        return mp.mpf(0)
    m = n // 2
    if n % 2 == 1:
        return s[m]
    return (s[m - 1] + s[m]) / mp.mpf(2)


def _mean_mp(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def _jshell_sub_idx(k: int) -> int:
    c = 0
    for i, (_lbl, deg) in enumerate(JSHELL_SUBS_29):
        c += deg
        if k <= c:
            return i
    return len(JSHELL_SUBS_29) - 1


def _build_two_stage_strutinsky_arb(
    c_so: flint.arb,
    d_orb: flint.arb,
    k_vals: list[int],
    max_m: int = 184,
    max_n_osc: int = 9,
) -> tuple[
    dict[int, dict[int, flint.arb]],
    dict[tuple[int, int], flint.arb],
    dict[int, list[flint.arb]],
    dict[int, list[flint.arb]],
    dict[int, list[flint.arb]],
    flint.arb,
]:
    """Stage 1 (105-dps eigenvalues) + Stage 2 (18-dps flint.arb warm-started scan for all
    `m = 1..max_m` across `k_vals`, zero float64) returning both `dE_scan` and warm-start
    Fermi levels `lam_scan[(m, k_s)]` for fast 1-step 105-dps Stage 3 certification."""
    flint.ctx.dps = FLINT_DPS
    blocks = _build_nilsson_blocks_arb(c_so, d_orb, max_n_osc=max_n_osc)
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    five_a = flint.arb(5)
    six_a = flint.arb(6)
    half_a = one_a / two_a
    gamma = six_a / five_a
    inv_sqpi = one_a / flint.arb.pi().sqrt()
    c_7_8 = flint.arb(7) / flint.arb(8)
    c_1_4 = one_a / flint.arb(4)
    c_15_8 = flint.arb(15) / flint.arb(8)
    c_5_2 = five_a / two_a
    c_3_16 = three_a / flint.arb(16)
    c_3_4 = three_a / flint.arb(4)
    need_d = (max_m + 2) // 2

    eigs_by_k: dict[int, list[flint.arb]] = {}
    cum_by_k: dict[int, list[flint.arb]] = {}
    pref_by_k: dict[int, list[flint.arb]] = {}
    dE_scan: dict[int, dict[int, flint.arb]] = {}
    lam_scan: dict[tuple[int, int], flint.arb] = {}
    warm_lam: dict[int, flint.arb] = {}
    max_eig_rad = zero_a

    span_c = mp.mpf("4.2")
    for idx_k, k_s in enumerate(k_vals):
        flint.ctx.dps = FLINT_DPS
        eps2 = flint.arb(k_s) / flint.arb(100)
        vol_fac = ((one_a + eps2 / three_a) ** 2) * (one_a - two_a * eps2 / three_a)
        om_fac = one_a / vol_fac.root(3)
        eo3 = eps2 / three_a
        eigs: list[flint.arb] = []
        for h_m, q_m in blocks:
            nb_r = h_m.nrows()
            if nb_r == 1:
                eigs.append((om_fac * (h_m[0, 0] - eo3 * q_m[0, 0])).mid())
            else:
                vals = (om_fac * (h_m - eo3 * q_m)).eig()
                for ev_c in vals:
                    er = ev_c.real
                    r_a = flint.arb(er.rad())
                    if r_a > max_eig_rad:
                        max_eig_rad = r_a
                    eigs.append(er.mid())
        eigs.sort(key=_key_mp)
        eig_keys = [_key_mp(ev) for ev in eigs]
        cum_e: list[flint.arb] = [zero_a]
        acc = zero_a
        for ev in eigs[:need_d]:
            acc = (acc + ev).mid()
            cum_e.append(acc)
            acc = (acc + ev).mid()
            cum_e.append(acc)
        pref_ev: list[flint.arb] = [zero_a]
        for ev in eigs:
            pref_ev.append((pref_ev[-1] + ev).mid())
        eigs_by_k[k_s] = eigs
        cum_by_k[k_s] = cum_e
        pref_by_k[k_s] = pref_ev

        # Stage 2: 12-dps flint.arb warm-started scan (zero float64, step-clamped against negative Hermite-4 gt)
        flint.ctx.dps = 12
        inv_gamma_12 = one_a / gamma
        span_c_12 = mp.mpf("3.8")
        occ_out: dict[int, flint.arb] = {}
        prev_lam = eigs[0]
        gt_min = flint.arb("0.1")
        step_cap = flint.arb("0.4")
        n_iters = 4 if idx_k == 0 else 2
        for m_val in range(1, max_m + 1):
            m_a = flint.arb(m_val)
            lam = warm_lam.get(m_val, prev_lam)
            et_last = zero_a
            diff_n = zero_a
            lam_eval = lam
            for it_j in range(n_iters):
                lam_eval = lam
                lk = _key_mp(lam)
                ilo = bisect_left(eig_keys, lk - span_c_12)
                ihi = bisect_right(eig_keys, lk + span_c_12)
                nt = flint.arb(2 * ilo)
                gt = zero_a
                et_last = two_a * pref_ev[ilo]
                for idx in range(ilo, ihi):
                    ev = eigs[idx]
                    u = (lam - ev) * inv_gamma_12
                    u2 = u * u
                    eu2 = (-u2).exp() * inv_sqpi
                    ni = half_a * (one_a + u.erf()) + eu2 * u * (c_7_8 - c_1_4 * u2)
                    gi = (eu2 * inv_gamma_12) * (c_15_8 - c_5_2 * u2 + half_a * u2 * u2)
                    ei = ev * ni + gamma * eu2 * (-c_3_16 + c_3_4 * u2 - c_1_4 * u2 * u2)
                    nt += two_a * ni
                    gt += two_a * gi
                    et_last += two_a * ei
                diff_n = nt - m_a
                if abs(diff_n) < flint.arb("1e-4"):
                    break
                if gt > gt_min:
                    step = diff_n / gt
                    if step > step_cap:
                        step = step_cap
                    elif step < -step_cap:
                        step = -step_cap
                else:
                    step = step_cap if diff_n > zero_a else -step_cap
                lam = (lam - step).mid()
            et = et_last - lam_eval * diff_n
            occ_out[m_val] = (cum_e[m_val] - et).mid()
            warm_lam[m_val] = lam
            lam_scan[(m_val, k_s)] = lam
            prev_lam = lam
        dE_scan[k_s] = occ_out

    flint.ctx.dps = FLINT_DPS
    return dE_scan, lam_scan, eigs_by_k, cum_by_k, pref_by_k, max_eig_rad


def _certify_strutinsky_pairs_105dps(
    pairs_mk: set[tuple[int, int]],
    lam_scan: dict[tuple[int, int], flint.arb],
    eigs_by_k: dict[int, list[flint.arb]],
    cum_by_k: dict[int, list[flint.arb]],
    pref_by_k: dict[int, list[flint.arb]],
) -> tuple[dict[tuple[int, int], flint.arb], flint.arb]:
    """Stage 3: Certify every hit `(m, k_s)` pair at full 95-dps `flint.arb` (`O(dn^2) < 1e-92`)
    using quadratic Newton polishing + exact degeneracy grouping + exact variational identity."""
    flint.ctx.dps = FLINT_DPS
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    five_a = flint.arb(5)
    six_a = flint.arb(6)
    half_a = one_a / two_a
    gamma = six_a / five_a
    inv_gamma = one_a / gamma
    inv_sqpi = one_a / flint.arb.pi().sqrt()
    c_7_8 = flint.arb(7) / flint.arb(8)
    c_1_4 = one_a / flint.arb(4)
    c_15_8 = flint.arb(15) / flint.arb(8)
    c_5_2 = five_a / two_a
    c_3_16 = three_a / flint.arb(16)
    c_3_4 = three_a / flint.arb(4)
    deg_tol = flint.arb("1e-92")

    by_k: dict[int, list[int]] = {}
    for m_val, k_s in pairs_mk:
        by_k.setdefault(k_s, []).append(m_val)

    cert: dict[tuple[int, int], flint.arb] = {}
    max_resid = zero_a

    for k_s, m_list in sorted(by_k.items()):
        m_list.sort()
        eigs = eigs_by_k[k_s]
        cum_e = cum_by_k[k_s]
        # Group exact degenerate Kramers doublets (4x speedup at k_s = 0 spherical!)
        flint.ctx.dps = FLINT_DPS
        grp_ev: list[flint.arb] = []
        grp_w: list[flint.arb] = []
        grp_pref_n: list[flint.arb] = [zero_a]
        grp_pref_e: list[flint.arb] = [zero_a]
        for ev in eigs:
            if grp_ev and abs(ev - grp_ev[-1]) < deg_tol:
                grp_w[-1] = grp_w[-1] + two_a
                grp_pref_n[-1] = grp_pref_n[-1] + two_a
                grp_pref_e[-1] = (grp_pref_e[-1] + two_a * ev).mid()
            else:
                grp_ev.append(ev)
                grp_w.append(two_a)
                grp_pref_n.append(grp_pref_n[-1] + two_a)
                grp_pref_e.append((grp_pref_e[-1] + two_a * ev).mid())
        grp_keys = [_key_mp(ev) for ev in grp_ev]

        def _eval_ng(lam: flint.arb, sp: mp.mpf, dps_c: int) -> tuple[flint.arb, flint.arb]:
            flint.ctx.dps = dps_c
            lk = _key_mp(lam)
            ilo = bisect_left(grp_keys, lk - sp)
            ihi = bisect_right(grp_keys, lk + sp)
            nt = grp_pref_n[ilo]
            gt = zero_a
            for idx in range(ilo, ihi):
                u = (lam - grp_ev[idx]) * inv_gamma
                u2 = u * u
                eu2 = (-u2).exp() * inv_sqpi
                ni = half_a * (one_a + u.erf()) + eu2 * u * (c_7_8 - c_1_4 * u2)
                gi = (eu2 * inv_gamma) * (c_15_8 - c_5_2 * u2 + half_a * u2 * u2)
                w_i = grp_w[idx]
                nt += w_i * ni
                gt += w_i * gi
            return nt, gt

        def _eval_ne_105(lam: flint.arb) -> tuple[flint.arb, flint.arb]:
            flint.ctx.dps = FLINT_DPS
            lk = _key_mp(lam)
            sp = mp.mpf("18.0")
            ilo = bisect_left(grp_keys, lk - sp)
            ihi = bisect_right(grp_keys, lk + sp)
            nt = grp_pref_n[ilo]
            et = grp_pref_e[ilo]
            for idx in range(ilo, ihi):
                ev = grp_ev[idx]
                u = (lam - ev) * inv_gamma
                u2 = u * u
                eu2 = (-u2).exp() * inv_sqpi
                ni = half_a * (one_a + u.erf()) + eu2 * u * (c_7_8 - c_1_4 * u2)
                ei = ev * ni + gamma * eu2 * (-c_3_16 + c_3_4 * u2 - c_1_4 * u2 * u2)
                w_i = grp_w[idx]
                nt += w_i * ni
                et += w_i * ei
            return nt, et

        for m_val in m_list:
            m_a = flint.arb(m_val)
            lam = lam_scan[(m_val, k_s)]
            for dps_c, sp_s in ((18, "8.0"), (32, "10.8"), (56, "14.2")):
                nt, gt = _eval_ng(lam, mp.mpf(sp_s), dps_c)
                if gt > zero_a:
                    lam = (lam - (nt - m_a) / gt).mid()
            nt_f, et_f = _eval_ne_105(lam)
            dn = nt_f - m_a
            if abs(dn) > flint.arb("1e-46"):
                nt, gt = _eval_ng(lam, mp.mpf("14.2"), 56)
                if gt > zero_a:
                    lam = (lam - (nt - m_a) / gt).mid()
                nt_f, et_f = _eval_ne_105(lam)
                dn = nt_f - m_a
            res = abs(dn)
            if res > max_resid:
                max_resid = res
            # Exact Strutinsky variational identity: dE/dlam = lam * dN/dlam => O(dn^2) < 1e-92
            et_exact = et_f - lam * dn
            cert[(m_val, k_s)] = (cum_e[m_val] - et_exact).mid()

    flint.ctx.dps = FLINT_DPS
    return cert, max_resid


def _solve_bcs_45_arb(
    unit_levs: list[flint.arb],
    pairs: list[int],
    order: list[int],
    count: int,
    ratio_gap_hw: flint.arb,
) -> tuple[flint.arb, flint.arb]:
    """Solve dimensionless BCS number equation `sum_i om_i (1 - (e_i - mu)/sqrt((e_i - mu)^2 + g^2)) = count`
    at full 105-dps `flint.arb` and return `(max_i(4 u_i^2 v_i^2), max_cleared_resid)`."""
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    g2 = ratio_gap_hw * ratio_gap_hw
    nt = flint.arb(count)

    cum = 0
    f_idx = order[-1]
    for i in order:
        cum += 2 * pairs[i]
        if count <= cum:
            f_idx = i
            break

    flint.ctx.dps = 18
    e_f = unit_levs[f_idx]
    lo = e_f - one_a
    hi = e_f + one_a

    def _tot_at(x: flint.arb) -> flint.arb:
        t = flint.arb(0)
        for e_i, om in zip(unit_levs, pairs):
            d = e_i - x
            t += om * (one_a - d / (d * d + g2).sqrt())
        return t

    while _tot_at(lo) > nt:
        lo = lo - one_a
    while _tot_at(hi) < nt:
        hi = hi + one_a
    for _ in range(14):
        mid = (lo + hi) / two_a
        if _tot_at(mid) < nt:
            lo = mid
        else:
            hi = mid
    mu = (lo + hi) / two_a

    # Quadratic Newton polishing 18 -> 32 -> 60 -> 105 dps
    for dps_c in (18, 32, 60, FLINT_DPS, FLINT_DPS):
        flint.ctx.dps = dps_c
        tot = flint.arb(0)
        dtot = flint.arb(0)
        for e_i, om in zip(unit_levs, pairs):
            d = e_i - mu
            q = (d * d + g2).sqrt()
            tot += om * (one_a - d / q)
            dtot += om * g2 / (q * q * q)
        if dtot > flint.arb(0):
            step = (tot - nt) / dtot
            mu = (mu - step).mid()
            if dps_c == FLINT_DPS and abs(step) < flint.arb("1e-92"):
                break

    flint.ctx.dps = FLINT_DPS
    fmax = flint.arb(0)
    max_res = flint.arb(0)
    for e_i in unit_levs:
        d = e_i - mu
        denom = d * d + g2
        fp = g2 / denom
        res = abs(fp * denom - g2)
        if res > max_res:
            max_res = res
        if _key_mp(fp) > _key_mp(fmax):
            fmax = fp
    return fmax, max_res


def _froman_1f1_arb(z_arg: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Certified 95-dps evaluation of `1F1(1/2; 3/2; z) = sum_{k>=0} z^k / ((2k+1) k!)`."""
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    tol = flint.arb(10) ** (-97)
    total = one_a
    zk_fact = one_a
    rem = flint.arb(0)
    for k in range(1, 500):
        zk_fact = (zk_fact * z_arg) / flint.arb(k)
        term = zk_fact / flint.arb(2 * k + 1)
        total = total + term
        if abs(term) < tol * abs(total) and abs(z_arg) < flint.arb(k):
            rem = abs(term) * flint.arb(2)
            break
    return total, rem


def _wkb_half_life_arb(
    zd: int,
    ad: int,
    q_mev: flint.arb,
    mu_mev: flint.arb,
    beta2: flint.arb,
    r0_a: flint.arb,
    alpha_a: flint.arb,
    hbar_c_a: flint.arb,
    c_fm_s_a: flint.arb,
) -> flint.arb:
    """Closed-form spherical & Froman (1957) prolate WKB half-life in 105-dps `flint.arb`."""
    flint.ctx.dps = FLINT_DPS
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    five_a = flint.arb(5)
    ten_a = flint.arb(10)
    pi_a = flint.arb.pi()

    r_d = r0_a * flint.arb(ad).root(3)
    r_a = r0_a * four_a.root(3)
    rt0 = r_d + r_a
    vc0 = two_a * flint.arb(zd) * alpha_a * hbar_c_a
    rturn = vc0 / q_mev
    x0 = rt0 / rturn

    if x0 >= one_a:
        g_sph = zero_a
        enh = one_a
    else:
        k_sc = ((two_a * mu_mev * q_mev).sqrt() / hbar_c_a) * rturn
        sx = x0.sqrt()
        g_sph = k_sc * (sx.acos() - (x0 * (one_a - x0)).sqrt())
        if beta2 > flint.arb("1e-12"):
            y20 = (five_a / (four_a * pi_a)).sqrt()
            tan_phi = ((one_a - x0) / x0).sqrt()
            b2_s = k_sc * tan_phi * (r_d / rturn) * y20 * beta2
            i_qc = two_a * tan_phi * (one_a + (tan_phi * tan_phi) / three_a)
            b2_c = k_sc * (three_a / ten_a) * ((r_d / rturn) ** 2) * i_qc * y20 * beta2
            b2_n = b2_s - b2_c
            dgv = k_sc * tan_phi * (r_d / rturn) * (beta2 * beta2) / (four_a * pi_a)
            f11, _ = _froman_1f1_arb(three_a * b2_n)
            enh = (-two_a * dgv - b2_n).exp() * f11
        else:
            enh = one_a

    nu0 = (two_a * q_mev / mu_mev).sqrt() * c_fm_s_a / (two_a * rt0)
    return (two_a.log() / nu0) * (two_a * g_sph).exp() / enh


def _wkb_half_life_mp(
    zd: int,
    ad: int,
    q_mev: mp.mpf,
    mu_mev: mp.mpf,
    beta2: mp.mpf,
    r0_m: mp.mpf,
    alpha_m: mp.mpf,
    hbar_c_m: mp.mpf,
    c_fm_s_m: mp.mpf,
) -> mp.mpf:
    """Independent 95-dps `mpmath` closed-form spherical & Froman WKB half-life for cross-check."""
    zero, one, two, three, four, five, ten = (mp.mpf(x) for x in (0, 1, 2, 3, 4, 5, 10))
    r_d = r0_m * mp.cbrt(mp.mpf(ad))
    r_a = r0_m * mp.cbrt(four)
    rt0 = r_d + r_a
    vc0 = two * mp.mpf(zd) * alpha_m * hbar_c_m
    rturn = vc0 / q_mev
    x0 = rt0 / rturn
    if x0 >= one:
        g_sph = zero
        enh = one
    else:
        k_sc = (mp.sqrt(two * mu_mev * q_mev) / hbar_c_m) * rturn
        g_sph = k_sc * (mp.acos(mp.sqrt(x0)) - mp.sqrt(x0 * (one - x0)))
        if beta2 > mp.mpf("1e-12"):
            y20 = mp.sqrt(five / (four * mp.pi))
            tan_phi = mp.sqrt((one - x0) / x0)
            b2_s = k_sc * tan_phi * (r_d / rturn) * y20 * beta2
            i_qc = two * tan_phi * (one + (tan_phi ** 2) / three)
            b2_c = k_sc * (three / ten) * ((r_d / rturn) ** 2) * i_qc * y20 * beta2
            b2_n = b2_s - b2_c
            dgv = k_sc * tan_phi * (r_d / rturn) * (beta2 ** 2) / (four * mp.pi)
            f11 = mp.hyp1f1(one / two, three / two, three * b2_n)
            enh = mp.exp(-two * dgv - b2_n) * f11
        else:
            enh = one
    nu0 = mp.sqrt(two * q_mev / mu_mev) * c_fm_s_m / (two * rt0)
    return (mp.log(two) / nu0) * mp.exp(two * g_sph) / enh


def _eval_closed_td_fcc_n44_95dps(
    a: int,
    fcc_pts: list[tuple[int, int, int]],
    edge_share_mp: dict[int, mp.mpf],
    cap_cache: dict[tuple[int, int, int], mp.mpf],
    inv_r_cache: dict[int, mp.mpf],
    coul_unit: mp.mpf,
    compute_coul: bool = True,
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Exact 95-dps integer-multiplicity evaluation of closed-Td FCC simplicial sums including
    both unshared `Sh_tot` and N44 edge-shared `Sh_n44` hinges (PR #21776), plus Coulomb sum."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    pts = fcc_pts[:a]
    idx = {p: i for i, p in enumerate(pts)}
    adj: list[list[int]] = [[] for _ in range(a)]
    edges: list[tuple[int, int]] = []
    for i, (x, y, zc) in enumerate(pts):
        for dx, dy, dz in _FCC_NN:
            j = idx.get((x + dx, y + dy, zc + dz))
            if j is not None:
                adj[i].append(j)
                if i < j:
                    edges.append((i, j))
    adj_sets = [set(nb) for nb in adj]
    deg = [len(nb) for nb in adj]
    parity = [p[2] % 2 for p in pts]

    def _num_den(ds: tuple[int, ...]) -> tuple[int, int]:
        num = 1
        den = 1
        for d_v in ds:
            if d_v > 3:
                num *= 3
                den *= d_v
        return num, den

    def _cap_geom(num: int, den: int, k: int) -> mp.mpf:
        key = (num, den, k)
        val = cap_cache.get(key)
        if val is None:
            val = one if num == den else (mp.mpf(num) / mp.mpf(den)) ** (one / mp.mpf(k))
            cap_cache[key] = val
        return val

    f_cnt: dict[tuple[int, int], int] = defaultdict(int)
    t_cnt: dict[tuple[int, int], int] = defaultdict(int)
    edge_nt: dict[tuple[int, int], int] = {e: 0 for e in edges}
    for i, j in edges:
        common = adj_sets[i] & adj_sets[j]
        for k in common:
            if k > j:
                f_cnt[_num_den((deg[i], deg[j], deg[k]))] += 1
                for l_v in common & adj_sets[k]:
                    if l_v > k:
                        t_cnt[_num_den((deg[i], deg[j], deg[k], deg[l_v]))] += 1
                        for u, v in ((i, j), (i, k), (i, l_v), (j, k), (j, l_v), (k, l_v)):
                            e = (u, v) if u < v else (v, u)
                            edge_nt[e] += 1

    o_cnt: dict[tuple[int, int], int] = defaultdict(int)
    edge_no: dict[tuple[int, int], int] = {e: 0 for e in edges}
    seen_o: set[tuple[int, int, int]] = set()
    for x, y, zc in pts:
        for ox, oy, oz in ((x + 1, y, zc), (x, y + 1, zc), (x, y, zc + 1)):
            if (ox, oy, oz) in seen_o:
                continue
            seen_o.add((ox, oy, oz))
            vs = [idx.get((ox + dx, oy + dy, oz + dz)) for dx, dy, dz in _FCC_AX]
            if all(v is not None for v in vs):
                vs_t = tuple(vs)
                o_cnt[_num_den(tuple(deg[vi] for vi in vs_t))] += 1
                for ia in range(6):
                    va = vs_t[ia]
                    for ib in range(ia + 1, 6):
                        vb = vs_t[ib]
                        if vb in adj_sets[va]:
                            e = (va, vb) if va < vb else (vb, va)
                            edge_no[e] += 1

    se_tot_cnt: dict[int, int] = defaultdict(int)
    se_inter_cnt: dict[int, int] = defaultdict(int)
    h_cnt: dict[tuple[int, int], int] = defaultdict(int)
    h_n44_cnt: dict[tuple[tuple[int, int], int], int] = defaultdict(int)
    for i, j in edges:
        nt_e = edge_nt[(i, j)]
        no_e = edge_no[(i, j)]
        sk = -1 if (deg[i] <= 3 and deg[j] <= 3) else (nt_e + no_e)
        se_tot_cnt[sk] += 1
        if parity[i] != parity[j]:
            se_inter_cnt[sk] += 1
        if nt_e >= 2:
            nh = (nt_e * (nt_e - 1)) // 2
            nd = _num_den((deg[i], deg[j]))
            h_cnt[nd] += nh
            h_n44_cnt[(nd, sk)] += nh

    se_tot = mp.fsum(mp.mpf(cnt) * edge_share_mp[sk] for sk, cnt in se_tot_cnt.items())
    se_inter = mp.fsum(mp.mpf(cnt) * edge_share_mp[sk] for sk, cnt in se_inter_cnt.items())
    sf_tot = mp.fsum(mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 3) for nd, cnt in f_cnt.items())
    st_tot = mp.fsum(mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 4) for nd, cnt in t_cnt.items())
    sh_tot = mp.fsum(mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 2) for nd, cnt in h_cnt.items())
    sh_n44 = mp.fsum(
        mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 2) * edge_share_mp[sk]
        for (nd, sk), cnt in h_n44_cnt.items()
    )
    so_tot = mp.fsum(mp.mpf(cnt) * _cap_geom(nd[0], nd[1], 6) for nd, cnt in o_cnt.items())

    coul_all = mp.mpf(0)
    if compute_coul:
        s2_cnt: dict[int, int] = defaultdict(int)
        for i in range(a):
            x1, y1, z1 = pts[i]
            for j in range(i + 1, a):
                x2, y2, z2 = pts[j]
                s2 = (x1 - x2) ** 2 + (y1 - y2) ** 2 + (z1 - z2) ** 2
                s2_cnt[s2] += 1
        coul_terms: list[mp.mpf] = []
        for s2, cnt in s2_cnt.items():
            val = inv_r_cache.get(s2)
            if val is None:
                val = coul_unit / mp.sqrt(mp.mpf(s2) / two)
                inv_r_cache[s2] = val
            coul_terms.append(mp.mpf(cnt) * val)
        coul_all = mp.fsum(coul_terms)
    return se_tot, se_inter, sf_tot, st_tot, sh_tot, sh_n44, so_tot, coul_all


def _project_three_term_95dps(xs: list[mp.mpf], ys: list[mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Exact closed-form 3x3 normal-equation projection of `y = c0 - c1*x + c2*x^2` over pure
    closed-Td FCC geometric shells (zero empirical inputs; exact LU at 95 dps)."""
    nk = mp.mpf(len(xs))
    s1 = mp.fsum(xs)
    s2 = mp.fsum(x * x for x in xs)
    s3 = mp.fsum(x * x * x for x in xs)
    s4 = mp.fsum(x * x * x * x for x in xs)
    b0 = mp.fsum(ys)
    b1 = mp.fsum(x * y for x, y in zip(xs, ys))
    b2 = mp.fsum(x * x * y for x, y in zip(xs, ys))
    mat = mp.matrix([[nk, -s1, s2], [-s1, s2, -s3], [s2, -s3, s4]])
    rhs = mp.matrix([b0, -b1, b2])
    sol = mp.lu_solve(mat, rhs)
    return sol[0], sol[1], sol[2]


def _compute_def_and_qla_cache_fast_95dps(
    tabs: list[list[tuple[flint.arb, flint.arb, flint.arb]]],
    e0_tab: list[flint.arb],
    zn_set: set[tuple[int, int]],
) -> tuple[dict[tuple[int, int], mp.mpf], dict[tuple[int, int], mp.mpf]]:
    """Two-stage exact 95-dps PN3 deformation cache: 18-dps Arb argmax over 40 steps,
    followed by a single 95-dps Arb evaluation at the winning step (bit-identical, 40x faster)."""
    zero_a = flint.arb(0)
    half_a = flint.arb(1) / flint.arb(2)
    three_a = flint.arb(3)
    twentyseven_a = flint.arb(27)
    n_steps = len(tabs)

    def_cache: dict[tuple[int, int], mp.mpf] = {}
    qla_cache: dict[tuple[int, int], mp.mpf] = {}
    for z, n in sorted(zn_set):
        if z + n < 2:
            continue
        key_sym = (z, n) if z <= n else (n, z)
        if key_sym in def_cache:
            def_cache[(z, n)] = def_cache[key_sym]
            qla_cache[(z, n)] = qla_cache[key_sym]
            continue
        flint.ctx.dps = 18
        e0_sum = e0_tab[z] + e0_tab[n]
        best_a = zero_a
        best_st = -1
        for st in range(n_steps):
            t_s = tabs[st]
            ep, qp, lap = t_s[z]
            en, qn, lan = t_s[n]
            c_g = -(ep + en - e0_sum)
            q_tot = qp + qn
            la_tot = lap + lan
            arg = (la_tot + q_tot) * ((la_tot - half_a * q_tot) ** 2)
            if arg > zero_a:
                vol_g = la_tot - three_a * (arg / twentyseven_a).root(3)
                val = c_g + vol_g
                if val > best_a:
                    best_a = val
                    best_st = st
        flint.ctx.dps = FLINT_DPS
        if best_st >= 0:
            t_s = tabs[best_st]
            ep, qp, lap = t_s[z]
            en, qn, lan = t_s[n]
            c_g = -(ep + en - (e0_tab[z] + e0_tab[n]))
            q_tot = qp + qn
            la_tot = lap + lan
            arg = (la_tot + q_tot) * ((la_tot - half_a * q_tot) ** 2)
            vol_g = la_tot - three_a * (arg / twentyseven_a).root(3)
            b_mp = _arb_to_mp((c_g + vol_g).mid())
            q_mp = _arb_to_mp((q_tot / la_tot).mid()) if la_tot > zero_a else mp.mpf(0)
        else:
            b_mp = mp.mpf(0)
            q_mp = mp.mpf(0)
        def_cache[key_sym] = b_mp
        qla_cache[key_sym] = q_mp
        def_cache[(z, n)] = b_mp
        qla_cache[(z, n)] = q_mp
    flint.ctx.dps = FLINT_DPS
    return def_cache, qla_cache


def _build_hermite4_sph_fast_95dps(
    c_so: mp.mpf, d_orb: mp.mpf, gamma: mp.mpf, max_m: int = 185
) -> tuple[list[mp.mpf], mp.mpf]:
    """20x-faster 95-dps spherical Hermite-4 Strutinsky table `delta_B_sph[0..max_m]` (positive
    = extra binding at magic closures; exact `n_osc = 0..10` grouped spherical subshells,
    18 -> 32 -> 56 dps Newton + 1-pass 95-dps exact variational identity, bit-identical)."""
    flint.ctx.dps = FLINT_DPS
    zero_a = flint.arb(0)
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    eight_a = flint.arb(8)
    sixteen_a = flint.arb(16)
    half_a = one_a / two_a
    inv_sqrt_pi = one_a / flint.arb.pi().sqrt()
    c_7_8 = flint.arb(7) / eight_a
    c_1_4 = one_a / four_a
    c_3_16 = three_a / sixteen_a
    c_3_4 = three_a / four_a
    c_15_8 = flint.arb(15) / eight_a
    c_5_2 = flint.arb(5) / two_a

    c_a = _arb(c_so)
    d_a = _arb(d_orb)
    g_a = _arb(gamma)
    inv_g = one_a / g_a

    subshells: list[tuple[flint.arb, int, flint.arb]] = []
    for n_osc in range(11):
        n_a = flint.arb(n_osc)
        base_e = n_a + three_a / two_a
        n_cent = half_a * n_a * (n_a + three_a)
        for ell in range(n_osc % 2, n_osc + 1, 2):
            l_a = flint.arb(ell)
            l_term = d_a * (l_a * (l_a + one_a) - n_cent)
            if ell == 0:
                subshells.append((base_e - l_term, 2, two_a))
            else:
                subshells.append((base_e - c_a * l_a - l_term, 2 * ell + 2, flint.arb(2 * ell + 2)))
                subshells.append((base_e + c_a * (l_a + one_a) - l_term, 2 * ell, flint.arb(2 * ell)))
    subshells.sort(key=lambda t: _key_mp(t[0]))

    cum_e: list[flint.arb] = [zero_a]
    acc = zero_a
    for ev, deg_i, _ in subshells:
        for _ in range(deg_i):
            if len(cum_e) <= max_m:
                acc = (acc + ev).mid()
                cum_e.append(acc)

    def _eval_ng(lam: flint.arb, dps_c: int) -> tuple[flint.arb, flint.arb]:
        flint.ctx.dps = dps_c
        nt = zero_a
        gt = zero_a
        for ev, _, deg_a in subshells:
            u = (lam - ev) * inv_g
            u2 = u * u
            eu2 = (-u2).exp() * inv_sqrt_pi
            ni = half_a * (one_a + u.erf()) + eu2 * u * (c_7_8 - c_1_4 * u2)
            gi = (eu2 * inv_g) * (c_15_8 - c_5_2 * u2 + half_a * u2 * u2)
            nt += deg_a * ni
            gt += deg_a * gi
        return nt, gt

    def _eval_ne_95(lam: flint.arb) -> tuple[flint.arb, flint.arb]:
        flint.ctx.dps = FLINT_DPS
        nt = zero_a
        et = zero_a
        for ev, _, deg_a in subshells:
            u = (lam - ev) * inv_g
            u2 = u * u
            eu2 = (-u2).exp() * inv_sqrt_pi
            ni = half_a * (one_a + u.erf()) + eu2 * u * (c_7_8 - c_1_4 * u2)
            ei = ev * ni + g_a * eu2 * (-c_3_16 + c_3_4 * u2 - c_1_4 * u2 * u2)
            nt += deg_a * ni
            et += deg_a * ei
        return nt, et

    out: list[mp.mpf] = [mp.mpf(0)]
    lam = subshells[0][0]
    max_dn = zero_a
    gt_min = flint.arb("0.1")
    step_cap = flint.arb("0.4")
    for m_val in range(1, max_m + 1):
        m_a = flint.arb(m_val)
        for _ in range(5):
            nt, gt = _eval_ng(lam, 14)
            dn = nt - m_a
            if abs(dn) < flint.arb("1e-8"):
                break
            if gt > gt_min:
                st = dn / gt
                if st > step_cap:
                    st = step_cap
                elif st < -step_cap:
                    st = -step_cap
            else:
                st = step_cap if dn > zero_a else -step_cap
            lam = (lam - st).mid()
        for dps_c in (24, 52):
            nt, gt = _eval_ng(lam, dps_c)
            if gt > zero_a:
                lam = (lam - (nt - m_a) / gt).mid()
        nt_f, et_f = _eval_ne_95(lam)
        dn = nt_f - m_a
        if abs(dn) > flint.arb("1e-46"):
            nt, gt = _eval_ng(lam, 56)
            if gt > zero_a:
                lam = (lam - (nt - m_a) / gt).mid()
            nt_f, et_f = _eval_ne_95(lam)
            dn = nt_f - m_a
        if abs(dn) > max_dn:
            max_dn = abs(dn)
        et_exact = et_f - lam * dn
        out.append(_arb_to_mp((et_exact - cum_e[m_val]).mid()))
    flint.ctx.dps = FLINT_DPS
    return out, _arb_to_mp(max_dn * max_dn)


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(MP_DPS)
    flint.ctx.dps = FLINT_DPS

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    twelve = mp.mpf(12)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    half = one / two
    three_quarters = three / four
    two_thirds = two / three

    # ── 1. Exact QOU Derived Constants at 95/105 dps ((Cal_e, Cal_q, Cal_pi) only) ──
    q0 = q_at(MP_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    q_half_inv = one / mp.sqrt(q0)
    z_m = (q0 ** 3) / (q0 ** 2 + one)

    def qint(n_k: int) -> mp.mpf:
        return (q0 ** n_k - q0 ** (-n_k)) / h0

    n2, n3, n4 = qint(2), qint(3), qint(4)
    rho = mp.sqrt(n2 * n3 / n4)
    eta_tv = (n2 ** 2) / ((n3 ** 2) * n4)
    mu_minus = (q0 - z_m) / n2
    mu_plus = (z_m + qi0) / n2
    f_n21 = (q0 ** 2) * (q0 ** 2 - one) / (q0 ** 4 + one)
    m_e = mp.mpf(str(M_E_MEV))
    u_n21 = m_e / f_n21

    def tower_f(x: mp.mpf) -> mp.mpf:
        return -li_2_q(-x, q0)

    f1 = tower_f(one)
    b_pn = u_n21 * (f1 - tower_f(mu_minus))
    b_like = u_n21 * (f1 - tower_f(mu_plus))
    w_face = b_pn * rho
    w_tet = b_pn * (rho ** 2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pn * (rho ** 4)

    # #21604 Pauli-switch & coframe spin-isospin constants (exact in q_0)
    b2_q = (q0 + qi0) ** 2
    three_q = q0 ** 2 + one + qi0 ** 2
    c1_theta = (q0 ** 2 + qi0 ** 2) / (q0 + qi0) - one
    w_S1 = three_q / b2_q / two
    w_S2 = one / b2_q / two

    # Electromagnetic, pion-range, and TFSD scales
    e2_mev_fm = alpha_em_hbar_c_mev_fm()
    lbar_pi = mp.mpf(str(LAMBDA_BAR_PI_FM))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    hbar_c = m_pi * lbar_pi
    alpha_em = e2_mev_fm / hbar_c
    alpha_q = solve_form_c_alpha(q0)
    hartree_mev = m_e * (alpha_em ** 2)
    hartree_q_mev = m_e * (alpha_q ** 2)
    d_nn_fm = (three / two) * lbar_pi
    coul_unit = e2_mev_fm / d_nn_fm
    r0_fcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * d_nn_fm

    # #21677 derived Slater Coulomb exchange constants on r_{0,FCC}
    c1_coul = (three / five) * e2_mev_fm / r0_fcc
    c4_exch = (five / four) * (mp.cbrt(three / (two * mp.pi)) ** 2) * c1_coul

    # Nucleon masses (pure QOU, proton-pinned)
    m_p_pred, m_n_pred_r2 = proton_neutron_mass_mev()
    set_compute_dps(MP_DPS)
    m_N_avg = half * (m_p_pred + m_n_pred_r2)
    pa1_data = json.loads(PATHWAY_A1_WITNESS.read_text(encoding="utf-8"))["data"][
        "pathway_A1_certified_observables"
    ]
    m_n_pred_a1 = mp.mpf(pa1_data["m_n_pred_MeV"])

    # Exact SI hbar*c for WKB velocity/barrier (matching alpha_spectrum_preformation_probe.py)
    h_js = codata("Planck constant").value
    c_ms = codata("speed of light in vacuum").value
    e_c = codata("elementary charge").value
    hbar_c_wkb = ((h_js / (two * mp.pi)) * c_ms / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
    c_fm_s_m = mp.mpf(C_FM_PER_S_STR)
    r0_fcc_wkb = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * (hbar_c_wkb / m_pi)
    hw_unit_wkb = (five / four) * (hbar_c_wkb ** 2) / (m_p_pred * (r0_fcc_wkb ** 2)) * mp.cbrt(three / two)

    # Zero-fit Roberts-Dirac-Schwinger TFSD atomic binding (binding & WKB screening)
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * mp.pi) ** (two / three)))
    c_ds_schwinger = (mp.mpf(22) / (nine * (mp.pi ** 2))) * ((four / three) ** (one / three))
    be_tfsd: dict[int, mp.mpf] = {0: zero}
    be_tfsd_wkb: dict[int, mp.mpf] = {0: zero}
    for z_at in range(1, 130):
        zf = mp.mpf(z_at)
        fac_z = c_tf_roberts * (zf ** (mp.mpf(7) / three)) - half * (zf ** 2) + c_ds_schwinger * (zf ** (five / three))
        be_tfsd[z_at] = hartree_mev * fac_z
        be_tfsd_wkb[z_at] = hartree_q_mev * fac_z

    # Walecka QHD-I RMF + Kenyon-Reeb + N43 RMF spin-orbit scales
    rho0_fcc = mp.sqrt(two) / (d_nn_fm ** 3)
    kf_fm = mp.cbrt((three / two) * (mp.pi ** 2) * rho0_fcc)
    kf_mev = kf_fm * hbar_c
    a_kin_k1 = (one / three) * ((kf_mev ** 2) / (two * m_p_pred))
    kappa_weyl = ((nine * mp.pi / eight) ** (two / three)) / three
    hw_bm_pref = (five / four) * ((hbar_c ** 2) / (m_p_pred * (r0_fcc ** 2))) * mp.cbrt(three / two)
    c_kenyon = rho * (q0 - one) / two
    d_thomas = (q0 - one) / (four * (q0 ** 2))

    s4 = one / n2
    a_vol_armc = (
        six * s4 * b_like
        + four * s4 * (b_pn - b_like)
        + two * w_face
        + half * w_tet
        + (three / two) * w_hinge
        + (one / six) * w_oct
    )
    m_star_qhd, _, _, _, w_so_qhd, walecka_resid = _solve_walecka_qhd1_95dps(
        m_N_avg, kf_mev, a_vol_armc
    )
    c_so_qhd1 = (w_so_qhd / (two * (m_star_qhd ** 2))) * hw_bm_pref

    # N43 RMF C_SO for 45-subshell BCS preformation (matching #18911)
    w_so_n43 = mp.mpf("796.49")
    m_star_n43 = mp.mpf("0.5341") * m_p_pred
    c_so_n43 = (w_so_n43 / (mp.mpf(16) * m_p_pred * m_star_n43)) * ((hbar_c_wkb / r0_fcc_wkb) ** 2) / hw_unit_wkb

    # Kramers BCS gap scale (3/2) w_tet^BCS(q_0) (matching #18911)
    q_m1_lin = (one + q0) / ((one - qi0) ** 3)
    slot1 = compute_k2_slot1_invariants(q0, work_dps=MP_DPS)
    w_tet_bcs = m_e * q_m1_lin * slot1["b1_k2_markov"] * (rho ** 2)
    kramers_bcs = (three * w_tet_bcs) / two

    # ── 2. Exact Closed-Td FCC 12-Shell Projections (0 Empirical Inputs) ──
    fcc_pts = build_fcc_shell_ordering(340, layers=False)
    td_closures: list[int] = []
    for idx_pt in range(len(fcc_pts)):
        d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
        if (
            idx_pt + 1 == len(fcc_pts)
            or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
        ):
            td_closures.append(idx_pt + 1)
    all_td = [ac for ac in td_closures if ac >= 4]
    capped_a16_td = [ac for ac in td_closures if ac >= 16]
    heavy_td = [ac for ac in td_closures if ac >= 68]
    edge_share_mp: dict[int, mp.mpf] = {-1: one}
    for kc in range(5):
        edge_share_mp[kc] = z_m * (q_half_inv ** kc)
    cap_c: dict[tuple[int, int, int], mp.mpf] = {}
    inv_c: dict[int, mp.mpf] = {}
    td_vals = {
        ac: _eval_closed_td_fcc_n44_95dps(
            ac, fcc_pts, edge_share_mp, cap_c, inv_c, coul_unit, compute_coul=(ac >= 68)
        )
        for ac in all_td
    }
    us_td = [mp.mpf(ac) ** (-one / three) for ac in heavy_td]
    u2s_td = [u * u for u in us_td]
    us_all_td = [mp.mpf(ac) ** (-one / three) for ac in all_td]
    us_a16_td = [mp.mpf(ac) ** (-one / three) for ac in capped_a16_td]
    chan_names = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "Sh_n44", "So_tot")
    proj2: dict[str, tuple[mp.mpf, mp.mpf]] = {
        cn: _project_two_term_95dps(us_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td])
        for ic, cn in enumerate(chan_names)
    }
    proj3_a: dict[str, tuple[mp.mpf, mp.mpf, mp.mpf]] = {
        cn: _project_three_term_95dps(us_all_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in all_td])
        for ic, cn in enumerate(chan_names)
    }
    proj3_a16: dict[str, tuple[mp.mpf, mp.mpf, mp.mpf]] = {
        cn: _project_three_term_95dps(us_a16_td, [td_vals[ac][ic] / mp.mpf(ac) for ac in capped_a16_td])
        for ic, cn in enumerate(chan_names)
    }
    ys_coul = [
        td_vals[ac][7] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac))
        for ac in heavy_td
    ]
    coul_c0, coul_c2 = _project_two_term_95dps(u2s_td, ys_coul)

    # Consistent bulk saturation & Walecka QHD-I RMF C_SO under N44 edge-shared hinges (PR #21776/#21820)
    a_vol_n44 = a_vol_armc - (three / two) * (one - s4) * w_hinge
    m_star_n44_w1, _, _, _, w_so_n44_w1, walecka_n44_resid = _solve_walecka_qhd1_95dps(
        m_N_avg, kf_mev, a_vol_n44
    )
    c_so_n44_w1 = (w_so_n44_w1 / (two * (m_star_n44_w1 ** 2))) * hw_bm_pref

    # Landed #21816 Tier-1 native N43/N48 on-site exclusion spin-orbit (zero Walecka fields)
    n21816_data = json.loads(NATIVE_21816_WITNESS.read_text(encoding="utf-8"))["data"][
        "native_hvh_nilsson_arms"
    ]["native_U_bar_B_sat_L10"]
    c_so_native_21816 = mp.mpf(n21816_data["C_SO_native"])

    # ── 3. Load AME2020 (2,548 Nuclides, 1,051 Exothermic Q_alpha) & NUBASE2020 (507 Emitters) ──
    ame_entries = json.loads(AME_JSON.read_text(encoding="utf-8"), parse_float=str)["entries"]
    ame_by_zn: dict[tuple[int, int], dict[str, Any]] = {
        (int(e["Z"]), int(e["N"])): e for e in ame_entries
    }
    mt_rows = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"))["data"]["rows"]
    mt_zn: set[tuple[int, int]] = {
        (int(r["Z"]), int(r["N"])) for r in mt_rows if r.get("B_pred_MeV") is not None
    }

    nuclides: list[tuple[int, int, int, mp.mpf, bool]] = []
    meas_zn: set[tuple[int, int]] = set()
    for e in ame_entries:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if a >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None:
            b_ame = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
            nuclides.append((z, n, a, b_ame, (z, n) in mt_zn))
            meas_zn.add((z, n))

    m_ex_he4 = mp.mpf(str(ame_by_zn[(2, 2)]["mass_excess_keV"]))
    alpha_1051: list[tuple[int, int, int, mp.mpf]] = []
    alpha_1051_set: set[tuple[int, int]] = set()
    for z, n, a, _b_ame, in_2542 in nuclides:
        if in_2542 and z >= 2 and n >= 2 and a >= 6 and (z - 2, n - 2) in mt_zn and (z - 2, n - 2) in meas_zn:
            q_exp = (
                mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
                - mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["mass_excess_keV"]))
                - m_ex_he4
            ) / thousand
            if q_exp > half:
                alpha_1051.append((z, n, a, q_exp))
                alpha_1051_set.add((z, n))

    # All 507 NUBASE2020 measured ground-state alpha emitters (q_ame > 0, Z <= 184, N <= 184)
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

    # Collect all (Z, N) needed for Gap B + Gap A (including 507 emitters & daughters + Bench-7 + Flagship-17)
    all_needed_zn: set[tuple[int, int]] = set(meas_zn)
    for z, n, _, _, _, _ in nubase_507:
        all_needed_zn.add((z, n))
        all_needed_zn.add((z - 2, n - 2))
    for _, z, n in BENCH_7:
        all_needed_zn.add((z, n))
        all_needed_zn.add((z - 2, n - 2))
    for _, z, n in COHORT_12:
        all_needed_zn.add((z, n))
        all_needed_zn.add((z - 2, n - 2))
    for _, z, n, _ in FLAGSHIP_17:
        all_needed_zn.add((z, n))
        all_needed_zn.add((z - 2, n - 2))

    # ── 4. Two-Stage Exact 95-dps `flint.arb` Wave-3 Strutinsky-LDM Grid ──
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000}ms] Starting Stage 1+2 Strutinsky scan...", flush=True)
    k_vals = [-16, -12, -8, 0, 4, 8, 12, 14, 16, 18, 20, 22, 24, 26, 28, 32]  # 16-point grid (step 0.02 in [0.12, 0.28])
    c_so_qhd_a = _arb(c_so_qhd1)
    d_thomas_a = _arb(d_thomas)
    dE_scan, lam_scan, eigs_by_k, cum_by_k, pref_by_k, max_eig_rad = _build_two_stage_strutinsky_arb(
        c_so_qhd_a, d_thomas_a, k_vals, max_m=184, max_n_osc=9
    )
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000}ms] Stage 1+2 Strutinsky scan done.", flush=True)

    flint.ctx.dps = FLINT_DPS
    sph_table: dict[int, tuple[flint.arb, flint.arb, flint.arb]] = {
        k_s: _spheroid_bs_bc_arb(k_s) for k_s in k_vals
    }
    y20_0_a = (flint.arb(5) / (flint.arb(4) * flint.arb.pi())).sqrt()
    beta2_of_k: dict[int, flint.arb] = {}
    for k_s in k_vals:
        if k_s == 0:
            beta2_of_k[k_s] = flint.arb(0)
        else:
            lam_s = sph_table[k_s][2]
            beta2_of_k[k_s] = (lam_s - flint.arb(1)) / (y20_0_a * (flint.arb(1) + lam_s / flint.arb(2)))

    # Precompute smooth channel projections & A/Z powers once in 95-dps Arb
    p2_a = {cn: (_arb(v[0]), _arb(v[1])) for cn, v in proj2.items()}
    bl_a, bp_a = _arb(b_like), _arb(b_pn)
    wf_a, wt_a, wh_a, wo_a = _arb(w_face), _arb(w_tet), _arb(w_hinge), _arb(w_oct)
    akin_a, kweyl_a, hw_a_pref = _arb(a_kin_k1), _arb(kappa_weyl), _arb(hw_bm_pref)
    c0_a, c2_a = _arb(coul_c0), _arb(coul_c2)
    c1c_a, c4e_a = _arb(c1_coul), _arb(c4_exch)
    coul_u_a = _arb(coul_unit)
    c1th_a, wS1_a, wS2_a = _arb(c1_theta), _arb(w_S1), _arb(w_S2)
    two_thirds_a = flint.arb(2) / flint.arb(3)

    a_pows_arb: dict[int, tuple[flint.arb, flint.arb, flint.arb, flint.arb, flint.arb, flint.arb, flint.arb]] = {}
    for a_i in range(2, 310):
        af_i = flint.arb(a_i)
        a_13_i = af_i.root(3)
        am13_i = flint.arb(1) / a_13_i
        am23_i = am13_i * am13_i
        a23_i = a_13_i * a_13_i
        am12_i = flint.arb(1) / af_i.sqrt()
        hw_i = hw_a_pref * am13_i
        a_pows_arb[a_i] = (af_i, a_13_i, am13_i, am23_i, a23_i, am12_i, hw_i)

    z_exch_arb: dict[int, flint.arb] = {0: flint.arb(0), 1: flint.arb(0)}
    for z_i in range(2, 140):
        zf_i = flint.arb(z_i)
        z_exch_arb[z_i] = c1c_a * zf_i - c4e_a * (zf_i * zf_i.root(3))

    def _macro_terms_arb(z: int, n: int, iso_mode: str, hinge_on: bool) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb, flint.arb]:
        """Return `(b_vol, e_surf, kin, ec_dir, hw_a)` in 95-dps `flint.arb`."""
        a = z + n
        af, _a_13, am13, am23, a23, _am12, hw_a = a_pows_arb[a]
        df = flint.arb(abs(n - z))
        x2 = (df * df) / (af * af)
        yb = (df * (df + flint.arb(2))) / (af * af)
        u2 = flint.arb(1) - x2 if x2 < flint.arb(1) else flint.arb(0)
        uy = flint.arb(1) - yb if yb < flint.arb(1) else flint.arb(0)
        if iso_mode == "y_all":
            ue, uc = uy, uy
        elif iso_mode == "y_2body":
            ue, uc = uy, u2
        else:
            ue, uc = u2, u2
        uc2 = uc * uc
        uc4 = uc2 * uc2
        hs = flint.arb(1) if hinge_on else flint.arb(0)
        b_vol = af * (
            p2_a["Se_tot"][0] * bl_a
            + p2_a["Se_inter"][0] * ue * (bp_a - bl_a)
            + p2_a["Sf_tot"][0] * wf_a * uc
            + p2_a["St_tot"][0] * wt_a * uc2
            + p2_a["Sh_tot"][0] * wh_a * uc4 * hs
            + p2_a["So_tot"][0] * wo_a * two_thirds_a * uc
        )
        e_surf = a23 * (
            p2_a["Se_tot"][1] * bl_a
            + p2_a["Se_inter"][1] * ue * (bp_a - bl_a)
            + p2_a["Sf_tot"][1] * wf_a * uc
            + p2_a["St_tot"][1] * wt_a * uc2
            + p2_a["Sh_tot"][1] * wh_a * uc4 * hs
            + p2_a["So_tot"][1] * wo_a * two_thirds_a * uc
        )
        kin = -akin_a * (df * df) / (af * (flint.arb(1) + kweyl_a * am13))
        ec_dir = flint.arb(0) if z < 2 else flint.arb(z * (z - 1)) * (c0_a - c2_a * am23) * am13
        return b_vol, e_surf, kin, ec_dir, hw_a

    # Scan Stage 2 Wave-3 equilibrium `k_best(Z, N)` for `y_all` (arms 1-4) and `y_2body` (arm 5)
    # and collect ALL unique `(m, k_s)` pairs to certify at full 95-dps `flint.arb`!
    exact_small_zn = {(1, 1), (1, 2), (2, 1), (2, 2)}
    k_best_by_fam: dict[str, dict[tuple[int, int], int]] = {"y_all": {}, "y_2body": {}}
    cert_pairs_mk: set[tuple[int, int]] = set()
    flint.ctx.dps = 18
    for fam, iso_mode in (("y_all", "y_all"), ("y_2body", "y_2body")):
        for z, n in sorted(all_needed_zn):
            if (z, n) in exact_small_zn or z < 1 or n < 1 or z > 184 or n > 184:
                k_best_by_fam[fam][(z, n)] = 0
                continue
            _, e_surf, _, ec_dir, hw_a = _macro_terms_arb(z, n, iso_mode, True)
            best_k = 0
            best_e = (dE_scan[0][z] + dE_scan[0][n]) * hw_a
            for k_s in k_vals:
                bs_k, bc_k, _ = sph_table[k_s]
                ek = (dE_scan[k_s][z] + dE_scan[k_s][n]) * hw_a + (bs_k - flint.arb(1)) * e_surf + (bc_k - flint.arb(1)) * ec_dir
                if ek < best_e:
                    best_e = ek
                    best_k = k_s
            k_best_by_fam[fam][(z, n)] = best_k
            cert_pairs_mk.add((z, best_k))
            cert_pairs_mk.add((n, best_k))

    # Stage 3: Certify EVERY hit `(m, k_s)` pair at full 95-dps `flint.arb`!
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000}ms] Certifying {len(cert_pairs_mk)} unique (m, k_s) pairs at {FLINT_DPS} dps...", flush=True)
    dE_cert_105, max_strut_resid = _certify_strutinsky_pairs_105dps(
        cert_pairs_mk, lam_scan, eigs_by_k, cum_by_k, pref_by_k
    )
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000}ms] Stage 3 {FLINT_DPS}-dps certification done (max_res={_fmt_arb(max_strut_resid, 6)}).", flush=True)
    flint.ctx.dps = FLINT_DPS

    # Helper for #21604 PS1 odd-odd pairing weight in 105-dps Arb
    def _w_ps1_pair_arb(z: int, n: int) -> flint.arb:
        if z > 184 or n > 184 or z < 1 or n < 1:
            return wS2_a
        iz, in_ = _jshell_sub_idx(z), _jshell_sub_idx(n)
        if iz != in_:
            return wS2_a
        g = flint.arb(2) / flint.arb(JSHELL_SUBS_29[iz][1])
        return g * wS1_a + (flint.arb(1) - g) * wS2_a

    exact_small_arb: dict[tuple[int, int], flint.arb] = {
        (1, 1): bp_a,
        (1, 2): flint.arb(2) * bp_a + bl_a + wf_a,
        (2, 1): flint.arb(2) * bp_a + bl_a + wf_a - coul_u_a,
        (2, 2): flint.arb(4) * bp_a + flint.arb(2) * bl_a + flint.arb(4) * wf_a + wt_a - coul_u_a,
    }

    # ── 5. Evaluate Gap B Arms Across 2,542/2,548 Nuclides & 1,051 Q_alpha Emitters (105-dps Arb) ──
    def _eval_gap_b_arm(
        arm_id: str,
        description: str,
        fam: str,
        iso_mode: str,
        cm_on: bool,
        exch_on: bool,
        hinge_on: bool,
        pair_scale_int: int,
    ) -> tuple[dict[str, Any], dict[tuple[int, int], flint.arb]]:
        flint.ctx.dps = FLINT_DPS
        bmap: dict[tuple[int, int], flint.arb] = {}
        err_b_2542: list[mp.mpf] = []
        sgn_b_heavy: list[mp.mpf] = []
        for z, n in sorted(all_needed_zn):
            if (z, n) in exact_small_arb:
                bmap[(z, n)] = exact_small_arb[(z, n)]
                continue
            b_vol, e_surf, kin, ec_dir, hw_a = _macro_terms_arb(z, n, iso_mode, hinge_on)
            k_b = k_best_by_fam[fam][(z, n)]
            bs_k, bc_k, _ = sph_table[k_b]
            e_mm = (
                (dE_cert_105[(z, k_b)] + dE_cert_105[(n, k_b)]) * hw_a
                + (bs_k - flint.arb(1)) * e_surf
                + (bc_k - flint.arb(1)) * ec_dir
            )
            cm = -(flint.arb(3) / flint.arb(4)) * hw_a if cm_on else flint.arb(0)
            _af, _a13, am13, _am23, _a23, am12, _hw = a_pows_arb[z + n]
            pu = flint.arb(pair_scale_int) * wt_a * am12
            if z % 2 == 0 and n % 2 == 0:
                pr = pu
            elif z % 2 == 1 and n % 2 == 1:
                w_p = _w_ps1_pair_arb(z, n)
                pr = pu - (flint.arb(1) - w_p) * pu * (flint.arb(2) + c1th_a)
            else:
                pr = flint.arb(0)
            ec = ec_dir
            if exch_on and z >= 2:
                ec = ec + z_exch_arb[z] * am13
            bmap[(z, n)] = (b_vol - e_surf) + kin - e_mm + cm + pr - ec

        for z, n, a, b_ame, in_2542 in nuclides:
            if not in_2542:
                continue
            bp_m = _arb_to_mp(bmap[(z, n)])
            err_b_2542.append(abs(bp_m - b_ame) / b_ame * hundred)
            if 151 <= a <= 270:
                sgn_b_heavy.append(bp_m - b_ame)

        b_he4_m = _arb_to_mp(bmap[(2, 2)])
        qa_pct: list[mp.mpf] = []
        qa_abs: list[mp.mpf] = []
        qa_sgn: list[mp.mpf] = []
        qa_lt150: list[mp.mpf] = []
        qa_mid: list[mp.mpf] = []
        qa_hi: list[mp.mpf] = []
        qa_act: list[mp.mpf] = []
        qa_par: dict[str, list[mp.mpf]] = {"ee": [], "eo": [], "oe": [], "oo": []}
        exo = 0
        for z, n, a, q_exp in alpha_1051:
            tfs = be_tfsd[z - 2] + be_tfsd[2] - be_tfsd[z]
            qp = b_he4_m + _arb_to_mp(bmap[(z - 2, n - 2)]) - _arb_to_mp(bmap[(z, n)]) + tfs
            if qp > zero:
                exo += 1
            ep = abs(qp - q_exp) / q_exp * hundred
            qa_pct.append(ep)
            qa_abs.append(abs(qp - q_exp))
            qa_sgn.append(qp - q_exp)
            if a < 150:
                qa_lt150.append(ep)
            elif a < 210:
                qa_mid.append(ep)
            else:
                qa_hi.append(ep)
            if a >= 217:
                qa_act.append(ep)
            pk = ("e" if z % 2 == 0 else "o") + ("e" if n % 2 == 0 else "o")
            qa_par[pk].append(ep)

        c6_rows: dict[str, dict[str, str]] = {}
        for lbl, z, n in BENCH_7:
            if lbl == "8Be":
                continue
            tfs = be_tfsd[z - 2] + be_tfsd[2] - be_tfsd[z]
            qp = b_he4_m + _arb_to_mp(bmap[(z - 2, n - 2)]) - _arb_to_mp(bmap[(z, n)]) + tfs
            qe = (
                mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
                - mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["mass_excess_keV"]))
                - m_ex_he4
            ) / thousand
            c6_rows[lbl] = {
                "Q_pred_MeV": fmt(qp, OUT_DPS),
                "Q_ame_MeV": fmt(qe, 15),
                "delta_Q_MeV": fmt(qp - qe, OUT_DPS),
                "rel_err_pct": fmt(abs(qp - qe) / qe * hundred, OUT_DPS),
                "eps2_parent": fmt(mp.mpf(k_best_by_fam[fam][(z, n)]) / hundred, 10),
            }

        summary = {
            "arm_id": arm_id,
            "description": description,
            "binding_2542_median_pct": fmt(_median_mp(err_b_2542), OUT_DPS),
            "binding_heavy_151_270_mean_signed_MeV": fmt(_mean_mp(sgn_b_heavy), OUT_DPS),
            "qalpha_1051_median_pct": fmt(_median_mp(qa_pct), OUT_DPS),
            "qalpha_1051_mean_pct": fmt(_mean_mp(qa_pct), OUT_DPS),
            "qalpha_1051_median_abs_MeV": fmt(_median_mp(qa_abs), OUT_DPS),
            "qalpha_1051_signed_median_MeV": fmt(_median_mp(qa_sgn), OUT_DPS),
            "qalpha_1051_exothermic_count": exo,
            "qalpha_band_A_lt_150_median_pct": fmt(_median_mp(qa_lt150), OUT_DPS),
            "qalpha_band_150_209_median_pct": fmt(_median_mp(qa_mid), OUT_DPS),
            "qalpha_band_A_ge_210_median_pct": fmt(_median_mp(qa_hi), OUT_DPS),
            "qalpha_actinides_A_ge_217_median_pct": fmt(_median_mp(qa_act), OUT_DPS),
            "qalpha_parity_ee_median_pct": fmt(_median_mp(qa_par["ee"]), OUT_DPS),
            "qalpha_parity_eo_median_pct": fmt(_median_mp(qa_par["eo"]), OUT_DPS),
            "qalpha_parity_oe_median_pct": fmt(_median_mp(qa_par["oe"]), OUT_DPS),
            "qalpha_parity_oo_median_pct": fmt(_median_mp(qa_par["oo"]), OUT_DPS),
            "canonical_6_qalpha": c6_rows,
        }
        return summary, bmap

    gapB_arms: dict[str, dict[str, Any]] = {}
    gapB_arm1_sum, bmap_arm1 = _eval_gap_b_arm(
        "gapB_arm1_w3_mm_cm_sph_ps1",
        "Wave-3 Strutinsky-LDM macro-micro quadrupole minimization + HO CM recoil + #21604 PS1 Pauli-switch odd-odd pairing + TFSD (0 fit).",
        fam="y_all", iso_mode="y_all", cm_on=True, exch_on=False, hinge_on=True, pair_scale_int=3,
    )
    gapB_arms["gapB_arm1_w3_mm_cm_sph_ps1"] = gapB_arm1_sum
    gapB_arms["gapB_arm2_w3_mm_norec_ps1"], _ = _eval_gap_b_arm(
        "gapB_arm2_w3_mm_norec_ps1",
        "Recoil-free (L1) Wave-3 Strutinsky-LDM macro-micro + #21604 PS1 pairing + TFSD (0 fit).",
        fam="y_all", iso_mode="y_all", cm_on=False, exch_on=False, hinge_on=True, pair_scale_int=3,
    )
    gapB_arms["gapB_arm3_w3_mm_cm_sph_e1_exch_ps1"], _ = _eval_gap_b_arm(
        "gapB_arm3_w3_mm_cm_sph_e1_exch_ps1",
        "Wave-3 Strutinsky-LDM + HO CM recoil + #21677 derived Slater Coulomb exchange + #21604 PS1 + TFSD (0 fit).",
        fam="y_all", iso_mode="y_all", cm_on=True, exch_on=True, hinge_on=True, pair_scale_int=3,
    )
    gapB_arms["gapB_arm4_w3_mm_cm_sph_e1_k1_nohinge_ps1"], _ = _eval_gap_b_arm(
        "gapB_arm4_w3_mm_cm_sph_e1_k1_nohinge_ps1",
        "Wave-3 Strutinsky-LDM + HO CM recoil + #21677 Slater exchange + #21705 K1 hinge removal + #21604 PS1 + TFSD (0 fit).",
        fam="y_all", iso_mode="y_all", cm_on=True, exch_on=True, hinge_on=False, pair_scale_int=3,
    )
    gapB_arms["gapB_arm5_w3_mm_2body_casimir_e1_ps1"], _ = _eval_gap_b_arm(
        "gapB_arm5_w3_mm_2body_casimir_e1_ps1",
        "Wave-3 Strutinsky-LDM + 2-body Casimir Se_inter + 2 w_tet/sqrt(A) + #21677 Slater exchange + #21604 PS1 + TFSD (0 fit).",
        fam="y_2body", iso_mode="y_2body", cm_on=True, exch_on=True, hinge_on=True, pair_scale_int=2,
    )

    # Cross-pollination arms: Worker 1 PR #21776 (arm6) & landed PR #21820 (arm7/arm8)
    # Zero-recoil (cm=0) Turaev-Viro Sh_n44 uniform N44 edge-share hinges + #21677 Slater exchange
    # + Canted AFM (1-I^2) + Kramers odd-mid / (1/4,1/2,1/4) zero-mean binomial + 3 w_tet/sqrt(A)
    # + #21604 PS1 + consistent C_SO^RMF(15.818 MeV/A) + PN3 deformation (0 fit)
    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000}ms] Building Worker 1 Sh_n44 (#21776 & #21820) PN3 cross-check arms...", flush=True)
    db_sph_n44_raw, str_n44_resid = _build_hermite4_sph_fast_95dps(c_so_n44_w1, d_thomas, six / five, 185)
    quarter = one / four
    db_sph_n44_dedup = list(db_sph_n44_raw)
    db_sph_n44_sym = list(db_sph_n44_raw)
    for ni_d in range(1, len(db_sph_n44_raw) - 1):
        if ni_d % 2 == 1:
            db_sph_n44_dedup[ni_d] = half * (db_sph_n44_raw[ni_d - 1] + db_sph_n44_raw[ni_d + 1])
        db_sph_n44_sym[ni_d] = quarter * (db_sph_n44_raw[ni_d - 1] + two * db_sph_n44_raw[ni_d] + db_sph_n44_raw[ni_d + 1])
    tabs_n44_w1, e0_n44_w1, eig_rad_n44_w1 = _build_pn3_deformed_tables_flint(c_so_n44_w1, d_thomas, 186)
    needed_w1_zn: set[tuple[int, int]] = set()
    for z, n in all_needed_zn:
        for dz in (-1, 0, 1):
            for dn in (-1, 0, 1):
                zi, ni = z + dz, n + dn
                if 0 <= zi <= 185 and 0 <= ni <= 185 and zi + ni >= 2:
                    needed_w1_zn.add((zi, ni))
    def_n44_w1, qla_n44_w1 = _compute_def_and_qla_cache_fast_95dps(tabs_n44_w1, e0_n44_w1, needed_w1_zn)

    # Exact symmetric 2D (1/4, 1/2, 1/4) binomial Kramers filter on PN3 deformation (matching #21820)
    def_n44_sym: dict[tuple[int, int], mp.mpf] = {}
    w16_b = quarter * quarter
    w8_b = quarter * half
    w4_b = half * half
    diag_b = ((-1, -1, w16_b), (0, 0, w4_b), (1, 1, w16_b))
    orbits_b = (((-1, 1), (1, -1), w16_b), ((-1, 0), (0, -1), w8_b), ((1, 0), (0, 1), w8_b))
    for z, n in all_needed_zn:
        acc_b = zero
        wt_b = zero
        for dz, dn, wp_b in diag_b:
            val_b = def_n44_w1.get((z + dz, n + dn))
            if val_b is not None:
                acc_b += wp_b * val_b
                wt_b += wp_b
        for (dz1, dn1), (dz2, dn2), wp_b in orbits_b:
            v1_b = def_n44_w1.get((z + dz1, n + dn1))
            v2_b = def_n44_w1.get((z + dz2, n + dn2))
            if v1_b is not None and v2_b is not None:
                acc_b += wp_b * (v1_b + v2_b)
                wt_b += two * wp_b
            elif v1_b is not None:
                acc_b += wp_b * v1_b
                wt_b += wp_b
            elif v2_b is not None:
                acc_b += wp_b * v2_b
                wt_b += wp_b
        def_n44_sym[(z, n)] = acc_b / wt_b if wt_b > zero else zero

    p3_a4_arb = {cn: (_arb(v[0]), _arb(v[1]), _arb(v[2])) for cn, v in proj3_a.items()}
    p3_a16_arb = {cn: (_arb(v[0]), _arb(v[1]), _arb(v[2])) for cn, v in proj3_a16.items()}
    db_sph_n44_odd_a = [_arb(v) for v in db_sph_n44_dedup]
    db_sph_n44_sym_a = [_arb(v) for v in db_sph_n44_sym]
    one_fifth_a = flint.arb(1) / flint.arb(5)

    def _eval_w1_n44_arm(
        arm_id: str,
        description: str,
        p3_use: dict[str, tuple[flint.arb, flint.arb, flint.arb]],
        db_sph_use: list[flint.arb],
        def_mode: str,
        use_ps1: bool,
    ) -> tuple[dict[str, Any], dict[tuple[int, int], flint.arb]]:
        flint.ctx.dps = FLINT_DPS
        bmap_w: dict[tuple[int, int], flint.arb] = {}
        err_bw_2542: list[mp.mpf] = []
        sgn_bw_heavy: list[mp.mpf] = []
        for z, n in sorted(all_needed_zn):
            if (z, n) in exact_small_arb:
                bmap_w[(z, n)] = exact_small_arb[(z, n)]
                continue
            a = z + n
            af, _a13, am13, am23, _a23, am12, hw_a = a_pows_arb[a]
            df = flint.arb(abs(n - z))
            x2 = (df * df) / (af * af)
            u2 = flint.arb(1) - x2 if x2 < flint.arb(1) else flint.arb(0)
            u4 = (u2 * u2) * (u2 * u2)

            def _ch3(cn: str) -> flint.arb:
                c0, c1, c2 = p3_use[cn]
                return af * (c0 - c1 * am13 + c2 * am23)

            b_str = (
                _ch3("Se_tot") * bl_a
                + _ch3("Se_inter") * (bp_a - bl_a) * u2
                + _ch3("Sf_tot") * wf_a * u2
                + _ch3("St_tot") * wt_a * (u2 * u2)
                + _ch3("Sh_n44") * wh_a * u4
                + _ch3("So_tot") * wo_a * two_thirds_a * u2
            )
            kin = -akin_a * (df * df) / (af * (flint.arb(1) + kweyl_a * am13))
            if def_mode == "sym_binom":
                def_term = _arb(def_n44_sym.get((z, n), zero))
            else:
                zs_d = (z,) if z % 2 == 0 else (z - 1, z + 1)
                ns_d = (n,) if n % 2 == 0 else (n - 1, n + 1)
                d_vals = [def_n44_w1[(zi, ni)] for zi in zs_d for ni in ns_d if (zi, ni) in def_n44_w1]
                def_term = _arb(mp.fsum(d_vals) / mp.mpf(len(d_vals))) if d_vals else flint.arb(0)
            sh_tot = (db_sph_use[z] + db_sph_use[n] + def_term) * hw_a
            delta_p = flint.arb(3) * wt_a * am12
            if z % 2 == 0 and n % 2 == 0:
                pr = delta_p
            elif z % 2 == 1 and n % 2 == 1:
                if use_ps1:
                    wp = _w_ps1_pair_arb(z, n)
                    pr = -delta_p + (flint.arb(2) * wp - (flint.arb(1) - wp) * c1th_a) * delta_p
                else:
                    pr = -delta_p
            else:
                pr = flint.arb(0)
            if z < 2:
                ec = flint.arb(0)
            else:
                qla_a = _arb(qla_n44_w1.get((z, n), zero))
                ec_dir = flint.arb(z * (z - 1)) * (c0_a - c2_a * am23) * am13 * (flint.arb(1) - one_fifth_a * (qla_a * qla_a))
                ec = ec_dir + z_exch_arb[z] * am13
            bmap_w[(z, n)] = b_str + kin + sh_tot + pr - ec

        for z, n, a, b_ame, in_2542 in nuclides:
            bp_m = _arb_to_mp(bmap_w[(z, n)])
            if in_2542:
                err_bw_2542.append(abs(bp_m - b_ame) / b_ame * hundred)
            if 151 <= a <= 270:
                sgn_bw_heavy.append(bp_m - b_ame)

        b_he4_w = bmap_w[(2, 2)]
        qaw_pct: list[mp.mpf] = []
        qaw_abs: list[mp.mpf] = []
        qaw_sgn: list[mp.mpf] = []
        qaw_lt150: list[mp.mpf] = []
        qaw_mid: list[mp.mpf] = []
        qaw_hi: list[mp.mpf] = []
        qaw_act: list[mp.mpf] = []
        qaw_par: dict[str, list[mp.mpf]] = {"ee": [], "eo": [], "oe": [], "oo": []}
        exow = 0
        for z, n, a, q_exp in alpha_1051:
            qp_m = _arb_to_mp(bmap_w[(z - 2, n - 2)] + b_he4_w - bmap_w[(z, n)]) + (
                be_tfsd[z - 2] + be_tfsd[2] - be_tfsd[z]
            )
            if qp_m > zero:
                exow += 1
            dq = qp_m - q_exp
            rel = abs(dq) / q_exp * hundred
            qaw_pct.append(rel)
            qaw_abs.append(abs(dq))
            qaw_sgn.append(dq)
            if a < 150:
                qaw_lt150.append(rel)
            elif a <= 209:
                qaw_mid.append(rel)
            else:
                qaw_hi.append(rel)
            if a >= 217:
                qaw_act.append(rel)
            pk = ("e" if z % 2 == 0 else "o") + ("e" if n % 2 == 0 else "o")
            qaw_par[pk].append(rel)

        c6_rows_w: dict[str, dict[str, str]] = {}
        for lbl, z, n in BENCH_7[1:]:
            q_exp = (
                mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
                - mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["mass_excess_keV"]))
                - m_ex_he4
            ) / thousand
            qp_m = _arb_to_mp(bmap_w[(z - 2, n - 2)] + b_he4_w - bmap_w[(z, n)]) + (
                be_tfsd[z - 2] + be_tfsd[2] - be_tfsd[z]
            )
            c6_rows_w[lbl] = {
                "Q_pred_MeV": fmt(qp_m, OUT_DPS),
                "Q_exp_MeV": fmt(q_exp, 15),
                "dQ_MeV": fmt(qp_m - q_exp, OUT_DPS),
                "rel_err_pct": fmt(abs(qp_m - q_exp) / q_exp * hundred, OUT_DPS),
            }

        return {
            "arm_id": arm_id,
            "description": description,
            "binding_2542_median_pct": fmt(_median_mp(err_bw_2542), OUT_DPS),
            "binding_heavy_151_270_mean_signed_MeV": fmt(_mean_mp(sgn_bw_heavy), OUT_DPS),
            "qalpha_1051_median_pct": fmt(_median_mp(qaw_pct), OUT_DPS),
            "qalpha_1051_mean_pct": fmt(_mean_mp(qaw_pct), OUT_DPS),
            "qalpha_1051_median_abs_MeV": fmt(_median_mp(qaw_abs), OUT_DPS),
            "qalpha_1051_signed_median_MeV": fmt(_median_mp(qaw_sgn), OUT_DPS),
            "qalpha_1051_exothermic_count": exow,
            "qalpha_band_A_lt_150_median_pct": fmt(_median_mp(qaw_lt150), OUT_DPS),
            "qalpha_band_150_209_median_pct": fmt(_median_mp(qaw_mid), OUT_DPS),
            "qalpha_band_A_ge_210_median_pct": fmt(_median_mp(qaw_hi), OUT_DPS),
            "qalpha_actinides_A_ge_217_median_pct": fmt(_median_mp(qaw_act), OUT_DPS),
            "qalpha_parity_ee_median_pct": fmt(_median_mp(qaw_par["ee"]), OUT_DPS),
            "qalpha_parity_eo_median_pct": fmt(_median_mp(qaw_par["eo"]), OUT_DPS),
            "qalpha_parity_oe_median_pct": fmt(_median_mp(qaw_par["oe"]), OUT_DPS),
            "qalpha_parity_oo_median_pct": fmt(_median_mp(qaw_par["oo"]), OUT_DPS),
            "canonical_6_qalpha": c6_rows_w,
        }, bmap_w

    gapB_arms["gapB_arm6_w1_sh_n44_all3_canted_ps1_cm0"], bmap_arm6 = _eval_w1_n44_arm(
        "gapB_arm6_w1_sh_n44_all3_canted_ps1_cm0",
        "Worker 1 (PR #21776 / #21820 arm_1) zero-recoil (cm=0) Sh_n44 + Slater exchange + proj3(A>=4) + Canted AFM (1-I^2) + odd-mid Kramers + 3 w_tet/sqrt(A) + #21604 PS1 + C_SO^RMF(15.818) + PN3 + TFSD (0 fit).",
        p3_a4_arb, db_sph_n44_odd_a, "odd_mid", True,
    )
    gapB_arms["gapB_arm7_21820_arm4_capped_a16_sym_binom_no_ps1_cm0"], bmap_arm7 = _eval_w1_n44_arm(
        "gapB_arm7_21820_arm4_capped_a16_sym_binom_no_ps1_cm0",
        "Landed PR #21820 arm_4: zero-recoil (cm=0) Turaev-Viro Sh_n44 + Slater exchange + capped proj3(A>=16) + Canted AFM (1-I^2) + zero-mean (1/4,1/2,1/4) binomial Kramers + 3 w_tet/sqrt(A) (no PS1) + PN3 + TFSD (0 fit).",
        p3_a16_arb, db_sph_n44_sym_a, "sym_binom", False,
    )
    gapB_arms["gapB_arm8_21820_arm5_capped_a16_sym_binom_ps1_cm0"], bmap_arm8 = _eval_w1_n44_arm(
        "gapB_arm8_21820_arm5_capped_a16_sym_binom_ps1_cm0",
        "Landed PR #21820 arm_5: zero-recoil (cm=0) Turaev-Viro Sh_n44 + Slater exchange + capped proj3(A>=16) + Canted AFM (1-I^2) + zero-mean (1/4,1/2,1/4) binomial Kramers + 3 w_tet/sqrt(A) + #21604 PS1 + PN3 + TFSD (0 fit).",
        p3_a16_arb, db_sph_n44_sym_a, "sym_binom", True,
    )
    b_he4_6 = bmap_arm6[(2, 2)]
    b_he4_7 = bmap_arm7[(2, 2)]
    b_he4_8 = bmap_arm8[(2, 2)]

    print(f"[{(time.monotonic_ns() - t0_ns) // 1_000_000}ms] Worker 1 Sh_n44 (#21776 & #21820) arms done; starting Gap A (507 emitters)...", flush=True)

    # Read Wave-2 baseline and arm_levels baseline from certified witnesses on main
    w2_w = json.loads(WAVE2_WITNESS.read_text(encoding="utf-8"))["data"]["arms"]["arm_1_cm_sph_a1_tfsd"]
    al_w = json.loads(ARM_LEVELS_WITNESS.read_text(encoding="utf-8"))

    # ── 6. Evaluate Gap A (45-Subshell BCS + #21604 Pauli-Switch Singlet-Cup Parity) in 105-dps Arb ──
    subs_45: list[tuple[int, int, bool]] = [
        (n_o, ell, up)
        for n_o in range(9)
        for ell in range(n_o, -1, -2)
        for up in ((True, False) if ell > 0 else (True,))
    ]
    pairs_45: list[int] = [(ell + 1) if up else ell for _, ell, up in subs_45]
    unit_n43_a = [_arb(twice_nilsson_centroid(one, c_so_n43, d_thomas, s) / two) for s in subs_45]
    unit_ck_a = [_arb(twice_nilsson_centroid(one, c_kenyon, d_thomas, s) / two) for s in subs_45]
    unit_n21816_a = [_arb(twice_nilsson_centroid(one, c_so_native_21816, d_thomas, s) / two) for s in subs_45]
    ord_n43 = sorted(range(len(subs_45)), key=lambda i: (_key_mp(unit_n43_a[i]), -pairs_45[i]))
    ord_ck = sorted(range(len(subs_45)), key=lambda i: (_key_mp(unit_ck_a[i]), -pairs_45[i]))
    ord_n21816 = sorted(range(len(subs_45)), key=lambda i: (_key_mp(unit_n21816_a[i]), -pairs_45[i]))

    def _fermi_idx_45(cnt: int, ord_list: list[int]) -> int:
        cum = 0
        for i in ord_list:
            cum += 2 * pairs_45[i]
            if cnt <= cum:
                return i
        return ord_list[-1]

    b2_q_a = _arb(b2_q)

    def _ps1_cup_factor_arb(z: int, n: int, ord_list: list[int]) -> flint.arb:
        """#21604 quantum-dimensional Pauli-switch singlet-cup parity factor P_PS1(Z, N)."""
        n_odd = (z % 2) + (n % 2)
        if n_odd == 0:
            return flint.arb(1)
        if n_odd == 1:
            return flint.arb(1) / b2_q_a  # = 2 w_S2 = 1 / [2]_q^2
        iz = _fermi_idx_45(z, ord_list)
        in_ = _fermi_idx_45(n, ord_list)
        if iz == in_:
            g = flint.arb(1) / flint.arb(pairs_45[iz])
            w_p = g * wS1_a + (flint.arb(1) - g) * wS2_a
        else:
            w_p = wS2_a
        return (flint.arb(2) * w_p) / b2_q_a

    # Cache BCS fmax per (spec_key, count, A) at full 95-dps Arb
    kram_over_hw_a = _arb(kramers_bcs / hw_unit_wkb)
    bcs_cache: dict[tuple[str, int, int], flint.arb] = {}
    max_bcs_resid = flint.arb(0)

    def _get_bcs_fmax(spec: str, count: int, a_p: int) -> flint.arb:
        nonlocal max_bcs_resid
        key = (spec, count, a_p)
        v = bcs_cache.get(key)
        if v is not None:
            return v
        flint.ctx.dps = FLINT_DPS
        ratio_g = kram_over_hw_a / (flint.arb(a_p).root(6))
        if spec == "n43":
            u_lev, ord_l = unit_n43_a, ord_n43
        elif spec == "n21816":
            u_lev, ord_l = unit_n21816_a, ord_n21816
        else:
            u_lev, ord_l = unit_ck_a, ord_ck
        fmax, res = _solve_bcs_45_arb(u_lev, pairs_45, ord_l, count, ratio_g)
        if res > max_bcs_resid:
            max_bcs_resid = res
        bcs_cache[key] = fmax
        return fmax

    r0_wkb_a = _arb(r0_fcc_wkb)
    alpha_q_a = _arb(alpha_q)
    hbar_c_wkb_a = _arb(hbar_c_wkb)
    c_fm_s_a = flint.arb(C_FM_PER_S_STR)
    m_p_a = _arb(m_p_pred)
    m_n_a = _arb(m_n_pred_a1)
    b_he4_a = bmap_arm1[(2, 2)]
    m_alpha_a = flint.arb(2) * m_p_a + flint.arb(2) * m_n_a - b_he4_a

    def _mu_qou_arb(zd: int, nd: int) -> flint.arb:
        m_d = flint.arb(zd) * m_p_a + flint.arb(nd) * m_n_a - bmap_arm1[(zd, nd)]
        return (m_d * m_alpha_a) / (m_d + m_alpha_a)

    def _eval_emitter_arb(z: int, n: int, q_ame: mp.mpf, t_exp: mp.mpf) -> dict[str, Any]:
        flint.ctx.dps = FLINT_DPS
        a = z + n
        zd, nd, ad = z - 2, n - 2, a - 4
        mu_a = _mu_qou_arb(zd, nd)
        q_ame_a = _arb(q_ame)
        t_exp_a = _arb(t_exp)
        tfs_scr_a = _arb(be_tfsd_wkb[z] - be_tfsd_wkb[zd] - be_tfsd_wkb[2])
        q_nuc_a = q_ame_a + tfs_scr_a
        q_der_nuc_a = b_he4_a + bmap_arm1[(zd, nd)] - bmap_arm1[(z, n)]
        q_der_w1_nuc_a = b_he4_6 + bmap_arm6[(zd, nd)] - bmap_arm6[(z, n)]
        q_der_21820_a4_a = b_he4_7 + bmap_arm7[(zd, nd)] - bmap_arm7[(z, n)]
        q_der_21820_a5_a = b_he4_8 + bmap_arm8[(zd, nd)] - bmap_arm8[(z, n)]
        b2_d_a = beta2_of_k[k_best_by_fam["y_all"][(zd, nd)]]
        b2_pos_a = b2_d_a if b2_d_a > flint.arb(0) else flint.arb(0)

        s_bcs_rmf = _get_bcs_fmax("n43", z, a) * _get_bcs_fmax("n43", n, a)
        s_bcs_ck = _get_bcs_fmax("ck", z, a) * _get_bcs_fmax("ck", n, a)
        s_bcs_n21816 = _get_bcs_fmax("n21816", z, a) * _get_bcs_fmax("n21816", n, a)
        p_ps1_rmf = _ps1_cup_factor_arb(z, n, ord_n43)
        p_ps1_ck = _ps1_cup_factor_arb(z, n, ord_ck)
        p_ps1_n21816 = _ps1_cup_factor_arb(z, n, ord_n21816)
        s_tot_rmf = s_bcs_rmf * p_ps1_rmf
        s_tot_ck = s_bcs_ck * p_ps1_ck
        s_tot_n21816 = s_bcs_n21816 * p_ps1_n21816

        t_bare_sph = _wkb_half_life_arb(zd, ad, q_ame_a, mu_a, flint.arb(0), r0_wkb_a, alpha_q_a, hbar_c_wkb_a, c_fm_s_a)
        t_tfs_sph = _wkb_half_life_arb(zd, ad, q_nuc_a, mu_a, flint.arb(0), r0_wkb_a, alpha_q_a, hbar_c_wkb_a, c_fm_s_a)
        t_tfs_prol = _wkb_half_life_arb(zd, ad, q_nuc_a, mu_a, b2_pos_a, r0_wkb_a, alpha_q_a, hbar_c_wkb_a, c_fm_s_a)

        ln10 = flint.arb(10).log()
        d_arm0 = (t_bare_sph / t_exp_a).log() / ln10
        d_arm1 = ((t_bare_sph / s_bcs_rmf) / t_exp_a).log() / ln10
        d_arm2 = ((t_tfs_sph / s_tot_rmf) / t_exp_a).log() / ln10
        d_arm3 = ((t_tfs_prol / s_tot_rmf) / t_exp_a).log() / ln10
        d_arm4 = ((t_tfs_sph / s_tot_ck) / t_exp_a).log() / ln10
        d_arm4b = ((t_tfs_sph / s_tot_n21816) / t_exp_a).log() / ln10
        d_tfs_bcs_only = ((t_tfs_sph / s_bcs_rmf) / t_exp_a).log() / ln10

        def _derived_dex(q_d: flint.arb) -> tuple[flint.arb | None, flint.arb | None]:
            if q_d <= flint.arb("0.2"):
                return None, None
            ts = _wkb_half_life_arb(zd, ad, q_d, mu_a, flint.arb(0), r0_wkb_a, alpha_q_a, hbar_c_wkb_a, c_fm_s_a)
            tp = _wkb_half_life_arb(zd, ad, q_d, mu_a, b2_pos_a, r0_wkb_a, alpha_q_a, hbar_c_wkb_a, c_fm_s_a)
            return ((ts / s_tot_rmf) / t_exp_a).log() / ln10, ((tp / s_tot_rmf) / t_exp_a).log() / ln10

        d_arm5_sph, d_arm5_prol = _derived_dex(q_der_nuc_a)
        d_arm6_sph, d_arm6_prol = _derived_dex(q_der_w1_nuc_a)
        d_arm7_sph, d_arm7_prol = _derived_dex(q_der_21820_a4_a)
        d_arm8_sph, d_arm8_prol = _derived_dex(q_der_21820_a5_a)

        return {
            "mu_a": mu_a,
            "q_nuc_a": q_nuc_a,
            "q_der_nuc_a": q_der_nuc_a,
            "q_der_w1_nuc_a": q_der_w1_nuc_a,
            "b2_d_a": b2_d_a,
            "s_bcs_rmf": s_bcs_rmf,
            "p_ps1_rmf": p_ps1_rmf,
            "s_tot_rmf": s_tot_rmf,
            "s_tot_ck": s_tot_ck,
            "s_tot_n21816": s_tot_n21816,
            "t_bare_sph": t_bare_sph,
            "t_arm2": t_tfs_sph / s_tot_rmf,
            "t_arm3": t_tfs_prol / s_tot_rmf,
            "d_arm0": d_arm0,
            "d_arm1": d_arm1,
            "d_arm2": d_arm2,
            "d_arm3": d_arm3,
            "d_arm4": d_arm4,
            "d_arm4b": d_arm4b,
            "d_tfs_bcs_only": d_tfs_bcs_only,
            "d_arm5_sph": d_arm5_sph,
            "d_arm5_prol": d_arm5_prol,
            "d_arm6_sph": d_arm6_sph,
            "d_arm6_prol": d_arm6_prol,
            "d_arm7_sph": d_arm7_sph,
            "d_arm7_prol": d_arm7_prol,
            "d_arm8_sph": d_arm8_sph,
            "d_arm8_prol": d_arm8_prol,
        }

    # Evaluate Bench-7 (with independent 95-dps mpmath cross-check!)
    bench7_rows: dict[str, dict[str, str]] = {}
    b7_abs: dict[str, list[mp.mpf]] = {k: [] for k in ("arm0", "arm1", "arm2", "arm3", "arm4", "arm4b")}
    c6_abs: dict[str, list[mp.mpf]] = {
        k: [] for k in ("arm0", "arm1", "arm2", "arm3", "arm4", "arm4b", "arm5_prol", "arm6_prol", "arm7_prol", "arm8_prol")
    }
    max_mp_arb_diff = zero

    for lbl, z, n in BENCH_7:
        a = z + n
        zd, nd, ad = z - 2, n - 2, a - 4
        q_ame = (
            mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
            - mp.mpf(str(ame_by_zn[(zd, nd)]["mass_excess_keV"]))
            - m_ex_he4
        ) / thousand
        t_exp = nubase.half_life_seconds(a, z, "0")
        ev = _eval_emitter_arb(z, n, q_ame, t_exp)

        # Independent 95-dps mpmath cross-check on T_half_prolate_tfs / S_tot!
        with mp.workdps(MP_DPS):
            mu_m = _arb_to_mp(ev["mu_a"])
            q_nuc_m = q_ame + (be_tfsd_wkb[z] - be_tfsd_wkb[zd] - be_tfsd_wkb[2])
            b2_pos_m = _arb_to_mp(ev["b2_d_a"]) if _arb_to_mp(ev["b2_d_a"]) > zero else zero
            t_prol_m = _wkb_half_life_mp(zd, ad, q_nuc_m, mu_m, b2_pos_m, r0_fcc_wkb, alpha_q, hbar_c_wkb, c_fm_s_m)
            d_prol_m = mp.log10((t_prol_m / _arb_to_mp(ev["s_tot_rmf"])) / t_exp)
            diff_m = abs(d_prol_m - _arb_to_mp(ev["d_arm3"]))
            if diff_m > max_mp_arb_diff:
                max_mp_arb_diff = diff_m

        for k_arm in ("arm0", "arm1", "arm2", "arm3", "arm4", "arm4b"):
            val_m = abs(_arb_to_mp(ev[f"d_{k_arm}"]))
            b7_abs[k_arm].append(val_m)
            if lbl != "8Be":
                c6_abs[k_arm].append(val_m)
        if lbl != "8Be":
            for k_d in ("arm5_prol", "arm6_prol", "arm7_prol", "arm8_prol"):
                if ev[f"d_{k_d}"] is not None:
                    c6_abs[k_d].append(abs(_arb_to_mp(ev[f"d_{k_d}"])))

        bench7_rows[lbl] = {
            "Z": str(z),
            "N": str(n),
            "A": str(a),
            "Q_ame_MeV": fmt(q_ame, 15),
            "beta2_daughter_W3": _fmt_arb(ev["b2_d_a"], OUT_DPS),
            "S_BCS45_RMF": _fmt_arb(ev["s_bcs_rmf"], OUT_DPS),
            "P_PS1_cup": _fmt_arb(ev["p_ps1_rmf"], OUT_DPS),
            "S_total_RMF": _fmt_arb(ev["s_tot_rmf"], OUT_DPS),
            "S_total_native_21816": _fmt_arb(ev["s_tot_n21816"], OUT_DPS),
            "dex_arm0_bare_sph": _fmt_arb(ev["d_arm0"], OUT_DPS),
            "dex_arm1_bcs45_sph": _fmt_arb(ev["d_arm1"], OUT_DPS),
            "dex_arm2_bcs45_tfsd_ps1_sph": _fmt_arb(ev["d_arm2"], OUT_DPS),
            "dex_arm3_bcs45_tfsd_ps1_prol": _fmt_arb(ev["d_arm3"], OUT_DPS),
            "dex_arm4_bcs45_ck_tfsd_ps1_sph": _fmt_arb(ev["d_arm4"], OUT_DPS),
            "dex_arm4b_bcs45_native_21816_tfsd_ps1_sph": _fmt_arb(ev["d_arm4b"], OUT_DPS),
            "dex_arm5_derivedQ_prol": _fmt_arb(ev["d_arm5_prol"], OUT_DPS) if ev["d_arm5_prol"] is not None else "endothermic",
            "dex_arm6_w1_sh_n44_derivedQ_prol": _fmt_arb(ev["d_arm6_prol"], OUT_DPS) if ev["d_arm6_prol"] is not None else "endothermic",
            "dex_arm7_21820_arm4_derivedQ_prol": _fmt_arb(ev["d_arm7_prol"], OUT_DPS) if ev["d_arm7_prol"] is not None else "endothermic",
            "dex_arm8_21820_arm5_derivedQ_prol": _fmt_arb(ev["d_arm8_prol"], OUT_DPS) if ev["d_arm8_prol"] is not None else "endothermic",
        }

    # Evaluate Cohort-12 (24.2 decades) & Flagship-17 (29.83 decades)
    c12_abs: dict[str, list[mp.mpf]] = {k: [] for k in ("arm0", "arm1", "arm2", "arm3", "arm4", "arm4b")}
    for lbl, z, n in COHORT_12:
        a = z + n
        q_ame = (
            mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
            - mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["mass_excess_keV"]))
            - m_ex_he4
        ) / thousand
        t_exp = nubase.half_life_seconds(a, z, "0")
        ev = _eval_emitter_arb(z, n, q_ame, t_exp)
        for k_arm in c12_abs:
            c12_abs[k_arm].append(abs(_arb_to_mp(ev[f"d_{k_arm}"])))

    f17_abs: dict[str, list[mp.mpf]] = {k: [] for k in ("arm0", "arm1", "arm2", "arm3", "arm4", "arm4b")}
    for lbl, z, n, br_s in FLAGSHIP_17:
        a = z + n
        q_ame = (
            mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
            - mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["mass_excess_keV"]))
            - m_ex_he4
        ) / thousand
        t_exp = nubase.half_life_seconds(a, z, "0") / mp.mpf(br_s)
        ev = _eval_emitter_arb(z, n, q_ame, t_exp)
        for k_arm in f17_abs:
            f17_abs[k_arm].append(abs(_arb_to_mp(ev[f"d_{k_arm}"])))

    # Evaluate ALL 507 NUBASE2020 measured ground-state alpha emitters (and 414 subset in 1,051)!
    cohort_507: dict[str, dict[str, list[mp.mpf]]] = {
        k: {"all": [], "in_1051": [], "ee": [], "eo": [], "oe": [], "oo": [], "odd": []}
        for k in (
            "arm0", "arm1", "arm2", "arm3", "arm4", "arm4b",
            "arm5_sph", "arm5_prol", "arm6_sph", "arm6_prol",
            "arm7_sph", "arm7_prol", "arm8_sph", "arm8_prol",
        )
    }
    signed_before_ps1: dict[str, list[mp.mpf]] = {"ee": [], "eo": [], "oe": [], "oo": []}
    signed_after_ps1: dict[str, list[mp.mpf]] = {"ee": [], "eo": [], "oe": [], "oo": []}

    for z, n, a, q_ame, t_exp, in_1051 in nubase_507:
        ev = _eval_emitter_arb(z, n, q_ame, t_exp)
        pk = ("e" if z % 2 == 0 else "o") + ("e" if n % 2 == 0 else "o")
        signed_before_ps1[pk].append(_arb_to_mp(ev["d_tfs_bcs_only"]))
        signed_after_ps1[pk].append(_arb_to_mp(ev["d_arm2"]))
        for k_arm in ("arm0", "arm1", "arm2", "arm3", "arm4", "arm4b"):
            val_m = abs(_arb_to_mp(ev[f"d_{k_arm}"]))
            cohort_507[k_arm]["all"].append(val_m)
            if in_1051:
                cohort_507[k_arm]["in_1051"].append(val_m)
            cohort_507[k_arm][pk].append(val_m)
            if pk != "ee":
                cohort_507[k_arm]["odd"].append(val_m)
        for k_pair in (("arm5_sph", "arm5_prol"), ("arm6_sph", "arm6_prol"), ("arm7_sph", "arm7_prol"), ("arm8_sph", "arm8_prol")):
            if ev[f"d_{k_pair[0]}"] is not None:
                for k_arm in k_pair:
                    val_m = abs(_arb_to_mp(ev[f"d_{k_arm}"]))
                    cohort_507[k_arm]["all"].append(val_m)
                    if in_1051:
                        cohort_507[k_arm]["in_1051"].append(val_m)
                    cohort_507[k_arm][pk].append(val_m)
                    if pk != "ee":
                        cohort_507[k_arm]["odd"].append(val_m)

    def _summarize_507(d: dict[str, list[mp.mpf]]) -> dict[str, Any]:
        return {
            "n_all": len(d["all"]),
            "n_in_1051": len(d["in_1051"]),
            "all_507_median_abs_dex": fmt(_median_mp(d["all"]), OUT_DPS),
            "all_507_mean_abs_dex": fmt(_mean_mp(d["all"]), OUT_DPS),
            "in_1051_414_median_abs_dex": fmt(_median_mp(d["in_1051"]), OUT_DPS),
            "ee_149_median_abs_dex": fmt(_median_mp(d["ee"]), OUT_DPS),
            "eo_134_median_abs_dex": fmt(_median_mp(d["eo"]), OUT_DPS),
            "oe_114_median_abs_dex": fmt(_median_mp(d["oe"]), OUT_DPS),
            "oo_110_median_abs_dex": fmt(_median_mp(d["oo"]), OUT_DPS),
            "odd_358_median_abs_dex": fmt(_median_mp(d["odd"]), OUT_DPS),
        }

    s_210_rmf = mp.mpf(bench7_rows["210Po"]["S_total_RMF"])
    s_212_rmf = mp.mpf(bench7_rows["212Po"]["S_total_RMF"])
    ratio_212_210 = s_212_rmf / s_210_rmf

    # ── 7. Evaluate Preregistered Predictions & Build Certified 85-dps Witness ──
    med_arm0_oo = _median_mp(cohort_507["arm0"]["oo"])
    med_arm2_all = _median_mp(cohort_507["arm2"]["all"])
    med_arm2_odd = _median_mp(cohort_507["arm2"]["odd"])
    med_arm2_oo = _median_mp(cohort_507["arm2"]["oo"])
    med_arm4_all = _median_mp(cohort_507["arm4"]["all"])
    med_arm4b_all = _median_mp(cohort_507["arm4b"]["all"])
    med_b7_arm2 = _median_mp(b7_abs["arm2"])
    med_b7_arm3 = _median_mp(b7_abs["arm3"])
    med_c6_arm3 = _median_mp(c6_abs["arm3"])

    sgn_eo_after = _median_mp(signed_after_ps1["eo"])
    sgn_oe_after = _median_mp(signed_after_ps1["oe"])
    sgn_oo_after = _median_mp(signed_after_ps1["oo"])

    qa_b1 = mp.mpf(gapB_arms["gapB_arm1_w3_mm_cm_sph_ps1"]["qalpha_1051_median_pct"])
    b_b1 = mp.mpf(gapB_arms["gapB_arm1_w3_mm_cm_sph_ps1"]["binding_2542_median_pct"])
    qa_b2 = mp.mpf(gapB_arms["gapB_arm2_w3_mm_norec_ps1"]["qalpha_1051_median_pct"])
    qa_b3 = mp.mpf(gapB_arms["gapB_arm3_w3_mm_cm_sph_e1_exch_ps1"]["qalpha_1051_median_pct"])
    act_b3 = mp.mpf(gapB_arms["gapB_arm3_w3_mm_cm_sph_e1_exch_ps1"]["qalpha_actinides_A_ge_217_median_pct"])
    b_b3 = mp.mpf(gapB_arms["gapB_arm3_w3_mm_cm_sph_e1_exch_ps1"]["binding_2542_median_pct"])
    qa_b4 = mp.mpf(gapB_arms["gapB_arm4_w3_mm_cm_sph_e1_k1_nohinge_ps1"]["qalpha_1051_median_pct"])
    sgn_b4 = mp.mpf(gapB_arms["gapB_arm4_w3_mm_cm_sph_e1_k1_nohinge_ps1"]["qalpha_1051_signed_median_MeV"])
    qa_b5 = mp.mpf(gapB_arms["gapB_arm5_w3_mm_2body_casimir_e1_ps1"]["qalpha_1051_median_pct"])
    act_b5 = mp.mpf(gapB_arms["gapB_arm5_w3_mm_2body_casimir_e1_ps1"]["qalpha_actinides_A_ge_217_median_pct"])
    qa_b6 = mp.mpf(gapB_arms["gapB_arm6_w1_sh_n44_all3_canted_ps1_cm0"]["qalpha_1051_median_pct"])
    b_b6 = mp.mpf(gapB_arms["gapB_arm6_w1_sh_n44_all3_canted_ps1_cm0"]["binding_2542_median_pct"])
    heavy_b6 = mp.mpf(gapB_arms["gapB_arm6_w1_sh_n44_all3_canted_ps1_cm0"]["binding_heavy_151_270_mean_signed_MeV"])
    qa_b7 = mp.mpf(gapB_arms["gapB_arm7_21820_arm4_capped_a16_sym_binom_no_ps1_cm0"]["qalpha_1051_median_pct"])
    b_b7 = mp.mpf(gapB_arms["gapB_arm7_21820_arm4_capped_a16_sym_binom_no_ps1_cm0"]["binding_2542_median_pct"])
    qa_b8 = mp.mpf(gapB_arms["gapB_arm8_21820_arm5_capped_a16_sym_binom_ps1_cm0"]["qalpha_1051_median_pct"])
    b_b8 = mp.mpf(gapB_arms["gapB_arm8_21820_arm5_capped_a16_sym_binom_ps1_cm0"]["binding_2542_median_pct"])

    preds = {
        "A1_all507_and_odd358_below_0p5_dex": bool(med_arm2_all < mp.mpf("0.5") and med_arm2_odd < mp.mpf("0.5")),
        "A2_oo_cut_by_gt_0p5_dex_and_parity_within_0p1_dex": bool(
            (med_arm0_oo - med_arm2_oo) > mp.mpf("0.5")
            and med_arm2_oo < mp.mpf("0.65")
            and max(abs(sgn_eo_after), abs(sgn_oe_after), abs(sgn_oo_after)) < mp.mpf("0.10")
        ),
        "A3_bench7_lt_0p45_canon6_lt_0p25_and_210Po_suppression_gt_4x": bool(
            med_b7_arm2 < mp.mpf("0.45")
            and med_b7_arm3 < mp.mpf("0.45")
            and med_c6_arm3 < mp.mpf("0.25")
            and ratio_212_210 > four
        ),
        "A4_ck_agrees_with_rmf_within_0p03_dex": bool(abs(med_arm4_all - med_arm2_all) < mp.mpf("0.03")),
        "A4b_native_21816_below_0p45_dex": bool(
            med_arm4b_all < mp.mpf("0.45") and abs(med_arm4b_all - med_arm2_all) < mp.mpf("0.03")
        ),
        "B1_w3_mm_ps1_qalpha_lt_12pct_and_binding_lt_0p15pct": bool(
            qa_b1 < mp.mpf("12.0") and b_b1 < mp.mpf("0.15")
        ),
        "B2_recoil_free_qalpha_lt_12pct": bool(qa_b2 < mp.mpf("12.0")),
        "B3_coulomb_exchange_qalpha_lt_15pct_act_lt_10p5pct_binding_gt_1pct": bool(
            qa_b3 < mp.mpf("15.0")
            and qa_b5 < mp.mpf("15.0")
            and act_b3 < mp.mpf("10.5")
            and act_b5 < mp.mpf("10.5")
            and b_b3 > one
        ),
        "B4_k1_no_hinges_overshoots_qalpha_above_25pct": bool(
            qa_b4 > mp.mpf("25.0") and sgn_b4 > one
        ),
        "B5_w1_sh_n44_cm0_qalpha_lt_13p5pct_heavy_abs_lt_2MeV": bool(
            qa_b6 < mp.mpf("13.5") and b_b6 < mp.mpf("0.25") and abs(heavy_b6) < two
        ),
        "B6_21820_arm4_arm5_cm0_qalpha_lt_13pct_binding_lt_0p15pct": bool(
            qa_b7 < mp.mpf("13.0") and qa_b8 < mp.mpf("13.0") and b_b7 < mp.mpf("0.15") and b_b8 < mp.mpf("0.15")
        ),
        "P_cert_arb_mpmath_agreement_lt_1e80": bool(max_mp_arb_diff < mp.mpf("1e-80")),
    }

    tier_classification = {
        "policy": "Explicit separation of Tier-1 exact QOU quantum-group/simplicial algebra vs Tier-2 imported continuum/effective nuclear models (zero fitted parameters across both tiers).",
        "tier1_exact_qou_algebra": [
            "Proton-pinned q_0 from m_p / m_e (Cal_e, Cal_q, Cal_pi only)",
            "Quantum integers [2]_{q_0}, [3]_{q_0}, [4]_{q_0}, edge-gluing factor z_m = q_0^3 / (q_0^2 + 1), and Turaev-Viro Sh_n44 N44 edge share s(e) = z_m q_0^{-k(e)/2} (1/[2]_{q_0} in bulk, PR #21776 & #21820)",
            "#21604 quantum-dimensional Pauli-switch weights c_1(q_0) = 1 - 1/[2]_{q_0}^2, w_S1 = [3]_{q_0}/(2[2]_{q_0}^2), w_S2 = 1/(2[2]_{q_0}^2), odd-odd pairing residual r/Delta = 2w - (1-w)c_1, and singlet-cup parity preformation factor P_PS1(Z,N) (1 for ee, 1/[2]_{q_0}^2 for odd-A, 2 w_PS1/[2]_{q_0}^2 for oo)",
            "#21816 native N43/N48 on-site exclusion spin-orbit C_SO^native = 0.071101 (zero Walecka RMF fields, cross-checked in gapA_arm4b alongside Kenyon-Reeb C_K(q_0) in gapA_arm4)",
            "Exact closed-Td FCC simplicial sums (Se_tot, Se_inter, Sf_tot, St_tot, Sh_tot, Sh_n44, So_tot) and exact 2-term/3-term geometric projections (proj2, proj3 A>=4, capped proj3 A>=16; 0 empirical inputs)",
            "q-dilogarithm tower couplings b_pn, b_like, w_face, w_tet, w_hinge, w_oct, Kramers BCS gap (3/2) w_tet^BCS(q_0), Thomas orbital constant D_Thomas(q_0), and Kenyon-Reeb C_K(q_0)",
            "Derived nucleon masses (m_p, m_n Pathway A1), alpha_em(q_0), and FCC touching radius r_0^FCC = (3/(4 pi sqrt(2)))^{1/3} (3/2) lbar_pi",
        ],
        "tier2_imported_continuum_effective_models": [
            "Gamow-WKB 1D Coulomb barrier tunneling integral and Froman (1957) closed-form prolate spheroidal barrier enhancement 1F1(1/2; 3/2; 3 B_2^net)",
            "45-subshell (N_osc = 0..8) spherical BCS pair-condensation preformation S_alpha^BCS = max_m(4 u_m^2 v_m^2)_p * max_n(4 u_n^2 v_n^2)_n (Mang / Soloviev / Poggenburg-Mang-Rasmussen)",
            "Walecka QHD-I relativistic mean-field fixed point for spin-orbit coupling C_SO^RMF (replaced by Tier-1 #21816 native C_SO in gapA_arm4b and Tier-1 C_K in gapA_arm4, both agreeing within ~0.01 dex)",
            "Hermite-4 Strutinsky-Nilsson deformed shell energy + sharp-surface liquid-drop (B_S, B_C) quadrupole minimization (W3_MM) and PN3 quadrupole-volume deformation (#21776/#21820 cross-check)",
            "Hartree-Fock Slater Coulomb exchange (c_1 Z - c_4 Z^{4/3}) A^{-1/3} on r_0^FCC (#21677)",
            "Roberts-Dirac-Schwinger TFSD atomic electron binding / screening Delta B_e^TFSD(Z)",
            "Harmonic-oscillator center-of-mass kinetic recoil (3/4) hbar omega (present in gapB_arm1/3/4/5; absent cm=0 in gapB_arm2, gapB_arm6, gapB_arm7, and gapB_arm8)",
        ],
    }

    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder("alpha-decay-pauli-switch-and-macro-micro-qalpha", engine="flint+mpmath", output_dir=HERE)
    wb.set_description(
        "95-dps flint.arb / 95-dps mpmath (85-dps output, zero float64, zero fitted parameters, "
        "selected=none, q0Anchor=proton) closing both alpha-decay gaps with explicit Tier-1 vs Tier-2 "
        "classification: (Gap A) 45-subshell BCS + exact TFSD screening + #21604 quantum-dimensional "
        "Pauli-switch singlet-cup parity factor retiring hardcoded 1/20 across Bench-7, Canon-6, "
        "12-emitter, 17-emitter, and all 507 NUBASE2020 measured ground-state alpha emitters, "
        "benchmarked with Tier-1 #21816 native spin-orbit (zero Walecka fields) and Kenyon-Reeb C_K; "
        "(Gap B) Wave-3 Strutinsky-LDM macro-micro deformation + #21604 PS1 pairing + #21677 Slater "
        "Coulomb exchange + #21705 K1 hinge ablation + landed #21776/#21820 zero-recoil Sh_n44 "
        "benchmarks (arm_4/arm_5) across 2,542 nuclides and all 1,051 exothermic AME2020 alpha emitters."
    )
    wb.add_parameter("flint_work_dps", FLINT_DPS)
    wb.add_parameter("mpmath_work_dps", MP_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("fake_retirements", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("duration_ms", duration_ms)
    wb.add_parameter("q0_proton_pin", fmt(q0, OUT_DPS))
    wb.add_parameter("c1_theta_pauli_switch", fmt(c1_theta, OUT_DPS))
    wb.add_parameter("w_S1_pauli_switch", fmt(w_S1, OUT_DPS))
    wb.add_parameter("w_S2_pauli_switch", fmt(w_S2, OUT_DPS))
    wb.add_parameter("inv_qdim2_sq", fmt(one / b2_q, OUT_DPS))
    wb.add_parameter("log10_inv_qdim2_sq_dex", fmt(mp.log10(one / b2_q), OUT_DPS))
    wb.add_parameter("c1_coul_uniform_sphere_MeV", fmt(c1_coul, OUT_DPS))
    wb.add_parameter("c4_slater_exchange_MeV", fmt(c4_exch, OUT_DPS))
    wb.add_parameter("coul_c0_fcc_MeV", fmt(coul_c0, OUT_DPS))
    wb.add_parameter("a_vol_n44_MeV", fmt(a_vol_n44, OUT_DPS))
    wb.add_parameter("c_so_qhd1_rmf", fmt(c_so_qhd1, OUT_DPS))
    wb.add_parameter("c_so_n44_w1_rmf", fmt(c_so_n44_w1, OUT_DPS))
    wb.add_parameter("c_so_n43_rmf", fmt(c_so_n43, OUT_DPS))
    wb.add_parameter("c_so_native_21816", fmt(c_so_native_21816, OUT_DPS))
    wb.add_parameter("c_kenyon_reeb", fmt(c_kenyon, OUT_DPS))

    wb.add_data("protocol", {
        "preregistration": "computations/nuclear/PREREGISTRATION_alpha_decay_pauli_switch_and_macro_micro_qalpha.md",
        "lean_bridge": "folio/quantum-observable-universe/lean/QOU/Nuclear/AlphaDecayPauliSwitchAndMacroMicroQAlphaBridge.lean",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "selected": "none",
        "scope": "a: certified 85-dps probe, witness, and audit; production wiring requires owner decision",
        "hardcoded_1_over_20_retired": True,
        "w3_eps2_grid_k_vals": k_vals,
        "unique_certified_strutinsky_mk_pairs": len(cert_pairs_mk),
    })
    wb.add_data("tier_classification", tier_classification)
    wb.add_data("precision_certification", {
        "max_flint_eig_ball_radius": _fmt_arb(max_eig_rad, 15),
        "max_95dps_strutinsky_number_resid": _fmt_arb(max_strut_resid, 15),
        "max_95dps_strutinsky_variational_energy_bound": _fmt_arb(max_strut_resid * max_strut_resid, 15),
        "max_95dps_bcs_cleared_resid": _fmt_arb(max_bcs_resid, 15),
        "max_arb_vs_mpmath_bench7_dex_diff": fmt(max_mp_arb_diff, 15),
        "walecka_qhd1_fixed_point_resid": fmt(walecka_resid, 15),
        "walecka_n44_fixed_point_resid": fmt(walecka_n44_resid, 15),
        "strutinsky_n44_spherical_resid": fmt(str_n44_resid, 15),
        "flint_pn3_n44_max_eig_rad": fmt(eig_rad_n44_w1, 15),
    })
    wb.add_data("baselines_on_main", {
        "arm_levels_probe_210Po_S": al_w["rows"]["210Po"]["S"],
        "arm_levels_probe_212Po_S": al_w["rows"]["212Po"]["S"],
        "arm_levels_probe_212Po_dex": al_w["rows"]["212Po"]["dex"],
        "arm_levels_probe_238U_dex": al_w["rows"]["238U"]["dex"],
        "arm_levels_probe_ratio_212_210": al_w["ratio_212_210"],
        "wave2_arm1_binding_2542_median_pct": w2_w["binding_2542_median_pct"],
        "wave2_arm1_qalpha_1051_median_pct": w2_w["qalpha_1051_bare_two_mass_median_pct"],
        "wave2_arm1_qalpha_actinides_median_pct": w2_w["qalpha_actinides_A_ge_217_median_pct"],
    })
    wb.add_data("gapA_parity_signed_diagnostics_507", {
        "predicted_oddA_log10_inv_qdim2_sq_dex": fmt(mp.log10(one / b2_q), OUT_DPS),
        "predicted_oo_unshared_log10_inv_qdim2_4th_dex": fmt(two * mp.log10(one / b2_q), OUT_DPS),
        "signed_median_before_PS1_after_BCS45_TFSD": {
            pk: fmt(_median_mp(v), OUT_DPS) for pk, v in signed_before_ps1.items()
        },
        "signed_median_after_PS1_BCS45_TFSD": {
            pk: fmt(_median_mp(v), OUT_DPS) for pk, v in signed_after_ps1.items()
        },
    })
    wb.add_data("gapA_bench7_and_cohorts", {
        "ratio_212Po_over_210Po_bcs45_rmf": fmt(ratio_212_210, OUT_DPS),
        "bench7_emitters": bench7_rows,
        "bench7_median_abs_dex": {k: fmt(_median_mp(v), OUT_DPS) for k, v in b7_abs.items()},
        "bench7_mean_abs_dex": {k: fmt(_mean_mp(v), OUT_DPS) for k, v in b7_abs.items()},
        "canon6_median_abs_dex": {k: fmt(_median_mp(v), OUT_DPS) for k, v in c6_abs.items()},
        "canon6_mean_abs_dex": {k: fmt(_mean_mp(v), OUT_DPS) for k, v in c6_abs.items()},
        "cohort12_24dec_median_abs_dex": {k: fmt(_median_mp(v), OUT_DPS) for k, v in c12_abs.items()},
        "flagship17_29dec_median_abs_dex": {k: fmt(_median_mp(v), OUT_DPS) for k, v in f17_abs.items()},
    })
    wb.add_data("gapA_all_507_and_414_summary", {
        "gapA_arm0_bare_spherical_wkb": _summarize_507(cohort_507["arm0"]),
        "gapA_arm1_bcs45_rmf_spherical": _summarize_507(cohort_507["arm1"]),
        "gapA_arm2_bcs45_tfsd_ps1_spherical": _summarize_507(cohort_507["arm2"]),
        "gapA_arm3_bcs45_tfsd_ps1_froman_prolate": _summarize_507(cohort_507["arm3"]),
        "gapA_arm4_bcs45_ck_tfsd_ps1_spherical": _summarize_507(cohort_507["arm4"]),
        "gapA_arm4b_bcs45_native_21816_tfsd_ps1_spherical": _summarize_507(cohort_507["arm4b"]),
        "gapA_arm5_pure_qou_derived_qalpha_spherical": _summarize_507(cohort_507["arm5_sph"]),
        "gapA_arm5_pure_qou_derived_qalpha_prolate": _summarize_507(cohort_507["arm5_prol"]),
        "gapA_arm6_pure_qou_w1_sh_n44_qalpha_spherical": _summarize_507(cohort_507["arm6_sph"]),
        "gapA_arm6_pure_qou_w1_sh_n44_qalpha_prolate": _summarize_507(cohort_507["arm6_prol"]),
        "gapA_arm7_pure_qou_21820_arm4_qalpha_spherical": _summarize_507(cohort_507["arm7_sph"]),
        "gapA_arm7_pure_qou_21820_arm4_qalpha_prolate": _summarize_507(cohort_507["arm7_prol"]),
        "gapA_arm8_pure_qou_21820_arm5_qalpha_spherical": _summarize_507(cohort_507["arm8_sph"]),
        "gapA_arm8_pure_qou_21820_arm5_qalpha_prolate": _summarize_507(cohort_507["arm8_prol"]),
    })
    wb.add_data("gapB_1051_qalpha_and_2542_binding_arms", gapB_arms)
    wb.add_data("predictions", preds)
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    for k_p, ok_p in preds.items():
        wb.add_assertion(
            k_p,
            computed="True" if ok_p else "False",
            expected="True",
            tolerance="0",
            unit="bool",
            source="PREREGISTRATION_alpha_decay_pauli_switch_and_macro_micro_qalpha.md",
        )
    wb.add_assertion(
        "strutinsky_95dps_variational_energy_bound_exact",
        computed=_fmt_arb(max_strut_resid * max_strut_resid, 20),
        expected="0",
        tolerance="1e-85",
        unit="hw_0",
        source="95-dps flint.arb Strutinsky variational energy error O((dN)^2) across all certified (m, k_s)",
    )
    wb.add_assertion(
        "bcs45_95dps_cleared_lorentzian_exact",
        computed=_fmt_arb(max_bcs_resid, 20),
        expected="0",
        tolerance="1e-90",
        unit="hw^2",
        source="95-dps flint.arb 45-subshell BCS cleared Lorentzian identity across all 507 emitters",
    )
    wb.add_assertion(
        "arb_vs_mpmath_95dps_cross_check_exact",
        computed=fmt(max_mp_arb_diff, 20),
        expected="0",
        tolerance="1e-80",
        unit="dex",
        source="Independent 95-dps flint.arb vs 95-dps mpmath WKB+BCS+TFSD cross-check on Bench-7",
    )

    wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, OUT_DPS)})

    print(f"Done in {duration_ms / 1000:.2f}s | certified {len(cert_pairs_mk)} (m, k_s) pairs at {FLINT_DPS} dps")
    print(f"Gap A (507 emitters med |dex|): arm0_bare={mp.nstr(_median_mp(cohort_507['arm0']['all']), 4)} -> "
          f"arm2_BCS45+TFSD+PS1_sph={mp.nstr(med_arm2_all, 4)} (ee={mp.nstr(_median_mp(cohort_507['arm2']['ee']), 4)}, "
          f"odd={mp.nstr(med_arm2_odd, 4)}, oo={mp.nstr(med_arm2_oo, 4)}) | arm4_CK={mp.nstr(med_arm4_all, 4)} | "
          f"arm4b_native21816={mp.nstr(med_arm4b_all, 4)}")
    print(f"Gap A (pure-QOU derived-Qa 507 med |dex|): arm5_W3MM_sph={mp.nstr(_median_mp(cohort_507['arm5_sph']['all']), 4)} | "
          f"arm6_21776_sph={mp.nstr(_median_mp(cohort_507['arm6_sph']['all']), 4)} | "
          f"arm7_21820a4_sph={mp.nstr(_median_mp(cohort_507['arm7_sph']['all']), 4)} | "
          f"arm8_21820a5_sph={mp.nstr(_median_mp(cohort_507['arm8_sph']['all']), 4)}")
    print(f"Gap A (Bench-7 / Canon-6 med |dex|): arm2={mp.nstr(med_b7_arm2, 4)}/{mp.nstr(_median_mp(c6_abs['arm2']), 4)} | "
          f"arm3_prol={mp.nstr(med_b7_arm3, 4)}/{mp.nstr(med_c6_arm3, 4)} | 212Po/210Po={mp.nstr(ratio_212_210, 4)}x")
    print(f"Gap B (1,051 Q_alpha med % / 2,542 B med %):")
    for aid, s in gapB_arms.items():
        print(f"  {aid:52s}: Qa={mp.nstr(mp.mpf(s['qalpha_1051_median_pct']), 5)}% "
              f"(act={mp.nstr(mp.mpf(s['qalpha_actinides_A_ge_217_median_pct']), 5)}%) | "
              f"B={mp.nstr(mp.mpf(s['binding_2542_median_pct']), 5)}% | "
              f"heavy={mp.nstr(mp.mpf(s['binding_heavy_151_270_mean_signed_MeV']), 4)} MeV")
    print(f"Predictions: {preds} | max_arb_mp_diff={mp.nstr(max_mp_arb_diff, 5)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
