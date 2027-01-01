#!/usr/bin/env python3
"""85-dps Proton-Pinned Probe for Bean qou-npdq: C1-C3 Premise Audit, 6-Strand
Gamma-Gamma Lepton Pair Normalization, 2-Scale O_q(SU(2)) Haar KMS + Schwinger/Casimir,
and Borromean-Catalan Log-KMS Scale.

Companion Lean 4 module (`0 sorry`, `0 [Field]`, `0 field_simp`, `0` transcendental tokens,
standard axioms `[propext, Classical.choice, Quot.sound]`):
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/QBetaSixStrandHaarCatalanSynthesis.lean`

Audit report:
  - `docs/audits/2026-11-28-qbeta-mn-dnp-c1c3-haar-schwinger-audit.md`

Strict proton-pin & anti-fit discipline (`2026-11-28`, `NO FITTING EXCEPT CAL-1/2/3`):
  - `mpmath` at `WORK_DPS = 85` (`>= 80` dps, `OUT_DPS = 50` serialized),
  - `q0Anchor = "proton"` (`qou_substrate.constants.q_at(85)`),
  - zero `float64` entry points (`scripts/probe-float64-guard.py --strict` clean),
  - every algebraic functional and normalization pre-registered from existing corpus
    structures (`DecayConjectures`, `GammaGammaLeptonPair`, `OqSU2ModularNakayama`,
    `LeptonFramedGNSAndStrainOrder`, `NucleonSplitTwoScale`, `WedderburnMassFormula`,
    `CatalanConstantTermPeriodResidues`), reporting both agreements and clean misses honestly.
"""

from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import argparse
import itertools
import json
import os
import sys
from fractions import Fraction as Fr
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 85
OUT_DPS = 50


def q_int(n: int, q: mp.mpf) -> mp.mpf:
    if n == 0:
        return mp.mpf(0)
    return (q ** n - q ** (-n)) / (q - mp.mpf(1) / q)


def solve_cubic_mp(c3: mp.mpf, c2: mp.mpf, c1: mp.mpf, c0: mp.mpf, init: mp.mpf) -> mp.mpf:
    a_val = init
    for _ in range(40):
        f_val = c3 * (a_val ** 3) + c2 * (a_val ** 2) + c1 * a_val + c0
        fp_val = mp.mpf(3) * c3 * (a_val ** 2) + mp.mpf(2) * c2 * a_val + c1
        step = f_val / fp_val
        a_val -= step
        if abs(step) < mp.mpf("1e-82"):
            break
    return a_val


def verify_six_strand_four_comp_combinatorics() -> dict[str, object]:
    """Verify over all 720 permutations in S_6 that every 4-component permutation is even
    (cycle types (3,1,1,1) and (2,2,1,1)) and fixes identically 3 two-up/four-down basis states."""
    two_subsets = list(itertools.combinations(range(6), 2))
    assert len(two_subsets) == 15

    four_comp_total = 0
    all_even = True
    cycle_type_counts: dict[str, int] = {}
    fixed_counts_seen: set[int] = set()

    for perm in itertools.permutations(range(6)):
        visited = [False] * 6
        cycles = []
        for idx in range(6):
            if not visited[idx]:
                cur = idx
                clen = 0
                while not visited[cur]:
                    visited[cur] = True
                    cur = perm[cur]
                    clen += 1
                cycles.append(clen)
        num_comp = len(cycles)
        if num_comp == 4:
            four_comp_total += 1
            if (6 + num_comp) % 2 != 0:
                all_even = False
            ctype = str(sorted(cycles, reverse=True))
            cycle_type_counts[ctype] = cycle_type_counts.get(ctype, 0) + 1
            fixed = sum(
                1
                for sub in two_subsets
                if tuple(sorted((perm[sub[0]], perm[sub[1]]))) == sub
            )
            fixed_counts_seen.add(fixed)

    return {
        "four_component_perms_in_S6": four_comp_total,
        "all_automatically_even_in_A6": all_even,
        "cycle_type_breakdown": cycle_type_counts,
        "fixed_basis_states_in_15dim_WL": sorted(fixed_counts_seen),
        "universal_three_fixed_theorem_verified": all_even and (fixed_counts_seen == {3}),
    }


def apply_crossing_fr(vec: dict[int, Fr], n: int, i: int, s: int, q: Fr) -> dict[int, Fr]:
    h = q - Fr(1) / q
    qinv = Fr(1) / q
    out: dict[int, Fr] = {}
    sh = n - 2 - i
    for b, c in vec.items():
        if not c:
            continue
        x = (b >> (sh + 1)) & 1
        y = (b >> sh) & 1
        base = b & ~(3 << sh)
        sw = base | (y << (sh + 1)) | (x << sh)
        if x == y:
            val = c * (q if s > 0 else qinv)
            if val:
                out[b] = out.get(b, Fr(0)) + val
        elif (x, y) == (0, 1):
            out[sw] = out.get(sw, Fr(0)) + c
            if s < 0:
                out[b] = out.get(b, Fr(0)) - h * c
        else:
            out[sw] = out.get(sw, Fr(0)) + c
            if s > 0:
                out[b] = out.get(b, Fr(0)) + h * c
    return out


def framed_inv_fr(word: list[tuple[int, int]], n: int, q: Fr) -> Fr:
    wr = sum(s for _, s in word)
    tot = Fr(0)
    for b in range(2 ** n):
        v = {b: Fr(1)}
        for i, s in reversed(word):
            v = apply_crossing_fr(v, n, i, s, q)
        diag = v.get(b, Fr(0))
        if diag:
            ones = bin(b).count("1")
            tot += (q ** (n - 2 * ones)) * diag
    return (q ** (-2 * wr)) * tot


def apply_crossing_mp(vec: dict[int, mp.mpf], n: int, i: int, s: int, q: mp.mpf) -> dict[int, mp.mpf]:
    h = q - mp.mpf(1) / q
    qinv = mp.mpf(1) / q
    out: dict[int, mp.mpf] = {}
    sh = n - 2 - i
    for b, c in vec.items():
        x = (b >> (sh + 1)) & 1
        y = (b >> sh) & 1
        base = b & ~(3 << sh)
        sw = base | (y << (sh + 1)) | (x << sh)
        if x == y:
            val = c * (q if s > 0 else qinv)
            if val:
                out[b] = out.get(b, mp.mpf(0)) + val
        elif (x, y) == (0, 1):
            out[sw] = out.get(sw, mp.mpf(0)) + c
            if s < 0:
                out[b] = out.get(b, mp.mpf(0)) - h * c
        else:
            out[sw] = out.get(sw, mp.mpf(0)) + c
            if s > 0:
                out[b] = out.get(b, mp.mpf(0)) + h * c
    return out


def plain_sector_trace_mp(word: list[tuple[int, int]], n: int, downs_req: int, q: mp.mpf) -> mp.mpf:
    tot = mp.mpf(0)
    for b in range(2 ** n):
        if bin(b).count("1") != downs_req:
            continue
        v = {b: mp.mpf(1)}
        for i, s in reversed(word):
            v = apply_crossing_mp(v, n, i, s, q)
        if b in v:
            tot += v[b]
    return tot


def strand_components_and_lk(word: list[tuple[int, int]], n: int) -> tuple[int, list[int]]:
    pos = list(range(n))
    crossings = []
    for i, s in word:
        a, b = pos[i], pos[i + 1]
        crossings.append((a, b, s))
        pos[i], pos[i + 1] = b, a
    end = {pos[p]: p for p in range(n)}
    comp: dict[int, int] = {}
    seen: set[int] = set()
    for s0 in range(n):
        if s0 in seen:
            continue
        cid = len(set(comp.values()))
        s = s0
        while s not in seen:
            seen.add(s)
            comp[s] = cid
            s = end[s]
    k = len(set(comp.values()))
    lk2 = [[0] * k for _ in range(k)]
    for a, b, sg in crossings:
        ca, cb = comp[a], comp[b]
        if ca != cb:
            lk2[ca][cb] += sg
            lk2[cb][ca] += sg
    lks = sorted(abs(lk2[a][c]) // 2 for a in range(k) for c in range(a + 1, k))
    return k, lks


def eval_reciprocal_catalan_staged_cut(n_max: int) -> tuple[mp.mpf, mp.mpf]:
    """Evaluate R_{B_3, N}^{lo} = 3 * sum_{n=0}^N 1 / ((n+1) C_n (2n+1)^2)
    and its certified rational StagedCut width 4 / (4^{N+1} (2N + 3))."""
    cb = 1
    acc = mp.mpf(0)
    for n in range(n_max + 1):
        acc += mp.mpf(3) / (mp.mpf(cb) * (mp.mpf(2 * n + 1) ** 2))
        cb = (cb * 2 * (2 * n + 1)) // (n + 1)
    width = mp.mpf(4) / ((mp.mpf(4) ** (n_max + 1)) * mp.mpf(2 * n_max + 3))
    return acc, width


def run_probe() -> dict[str, object]:
    set_compute_dps(WORK_DPS + 5)

    q0 = q_at(WORK_DPS + 5)
    qinv = mp.mpf(1) / q0
    hbar_q = mp.mpf(1) - qinv
    h_a = q0 - qinv
    d2 = q0 + qinv
    ln_q0 = mp.log(q0)

    me_entry = codata("electron mass energy equivalent in MeV")
    mp_entry = codata("proton mass energy equivalent in MeV")
    mn_entry = codata("neutron mass energy equivalent in MeV")
    pe_entry = codata("proton-electron mass ratio")
    alpha_entry = codata("inverse fine-structure constant")

    me = mp.mpf(me_entry.value_str)
    mp_exp = mp.mpf(mp_entry.value_str)
    mn_exp = mp.mpf(mn_entry.value_str)
    m_pe = mp.mpf(pe_entry.value_str)
    alpha_inv_exp = mp.mpf(alpha_entry.value_str)

    dnp_exp = mn_exp - mp_exp
    qbeta_exp = dnp_exp - me

    # 1. Baseline C1-C3 cell & unbounded-k Frobenius trace verification
    e0_bare = me / (q0 * (q0 - mp.mpf(1)))
    tower_fac = mp.mpf(1) / (mp.mpf(1) - hbar_q ** 2)
    e0_tower = e0_bare * tower_fac
    poly_p = (
        q0 ** 12
        - mp.mpf(3) * q0 ** 10
        + mp.mpf(3) * q0 ** 8
        - mp.mpf(5) * q0 ** 6
        + mp.mpf(3) * q0 ** 4
        - mp.mpf(3) * q0 ** 2
        + mp.mpf(1)
    )
    tr_w_v3 = -poly_p / (q0 ** 6)
    eps_p_v3 = q0 * tr_w_v3 / (d2 ** 3)
    eps_n_v3 = qinv * tr_w_v3 / (d2 ** 3)
    eps_flav_v3 = eps_n_v3 - eps_p_v3
    qbeta_c1c3 = abs(eps_flav_v3) * e0_tower
    dnp_c1c3 = qbeta_c1c3 + me
    mn_c1c3 = mp_exp + dnp_c1c3

    # Verify k=1, 2 infeasible and k=3 feasible on (2,1) block:
    chi21_v1 = -(mp.mpf(1) + h_a ** 2)
    chi21_v2 = (mp.mpf(1) + h_a ** 2) ** 2 - mp.mpf(2)
    chi21_v3 = mp.mpf(2) - mp.mpf(3) * (h_a ** 4) - (h_a ** 6)

    # 2. 6-strand gamma-gamma lepton pair (e^- + nu_bar + 0_1)
    comb_data = verify_six_strand_four_comp_combinatorics()
    qs_fr = (Fr(2), Fr(3))
    ref_5 = {q: framed_inv_fr([(0, 1), (1, 1), (0, 1)], 5, q) for q in qs_fr}
    closed_form_min_wl = mp.mpf(3) * (qinv ** 4) - mp.mpf(4) * (h_a ** 2)

    min_words_6 = []
    max_closed_form_diff = mp.mpf(0)
    for vs in itertools.product(range(4), repeat=3):
        w = []
        for idx in vs:
            w.extend([(idx, 1), (idx + 1, -1)])
        k_comp, lks = strand_components_and_lk(w, 6)
        if k_comp == 4 and lks == [0, 0, 0, 0, 0, 1]:
            if all(framed_inv_fr(w, 6, q) == ref_5[q] for q in qs_fr):
                tr_val = plain_sector_trace_mp(w, 6, 4, q0)
                diff = abs(tr_val - closed_form_min_wl)
                if diff > max_closed_form_diff:
                    max_closed_form_diff = diff
                min_words_6.append(list(vs))

    lepton_norms = {}
    for label, mult, q1_lim in (
        ("N1_global_d2_pow6", (qinv ** 2) / (d2 ** 6), "3/64"),
        ("N2_unknot_peeled_d2_pow5", (qinv ** 2) / (d2 ** 5), "3/32"),
        ("N3_sector_dim_15", mp.mpf(1) / mp.mpf(15), "1/5"),
        ("N4_cartan_sector_dim_15", (qinv ** 2) / mp.mpf(15), "1/5"),
    ):
        fl_val = closed_form_min_wl * mult
        shared_q_mev = abs(eps_flav_v3) * fl_val * e0_tower
        onesided_e0f_mev = (eps_n_v3 - eps_p_v3 * fl_val) * e0_tower
        lepton_norms[label] = {
            "q1_limit": q1_lim,
            "f_L_q0": fmt(fl_val, OUT_DPS),
            "f_L_lt_1": bool(fl_val < 1),
            "shared_placement_Q_MeV": fmt(shared_q_mev, OUT_DPS),
            "onesided_E0F_MeV": fmt(onesided_e0f_mev, OUT_DPS),
            "onesided_as_Delta_m_np_err_pct": fmt((onesided_e0f_mev / dnp_exp - 1) * 100, 10),
            "onesided_implied_Q_beta_MeV": fmt(onesided_e0f_mev - me, OUT_DPS),
            "onesided_implied_Q_beta_err_pct": fmt(
                ((onesided_e0f_mev - me) / qbeta_exp - 1) * 100, 10
            ),
        }

    # 3. Exact Form-B & Form-C alpha_EM + Schwinger radiative + 2-scale Casimir/Haar KMS
    t_tree_em = q0 * q_int(9, q0) * q_int(10, q0) + mp.mpf(2) / (mp.mpf(3) * mp.pi)
    big_h_em = q_int(2, q0) / (mp.mpf(8) * mp.pi)
    alpha_form_b = solve_cubic_mp(
        -big_h_em * (h_a ** 2), big_h_em, t_tree_em, -mp.mpf(1), mp.mpf(1) / t_tree_em
    )
    delta_b3 = mp.zeta(3) - mp.polylog(3, qinv ** 2)
    c2_bloch = big_h_em * delta_b3 / (mp.mpf(8) * mp.pi)
    alpha_form_c = solve_cubic_mp(
        c2_bloch - big_h_em * (h_a ** 2), big_h_em, t_tree_em, -mp.mpf(1), alpha_form_b
    )
    # Live alpha is Form C (owner tap "Move them all to Form C", 2026-12-27); Form B is kept
    # only as the comparison arm in form_B_alpha_inv.
    schwinger_anom_c = mp.mpf(1) + alpha_form_c / (mp.mpf(2) * mp.pi)

    # Woronowicz O_q(SU(2)) 3-quark spinor Left-GNS KMS ratio & Right-GNS symmetry
    q2_2 = mp.mpf(1) + q0 ** 2
    q2_3 = mp.mpf(1) + q0 ** 2 + q0 ** 4
    q2_4 = mp.mpf(1) + q0 ** 2 + q0 ** 4 + q0 ** 6
    haar_left_uud = (
        (q0 ** 2) * q2_3 * q2_4 - (q0 ** 2 + 1) * q2_2 * q2_4 + q2_2 * q2_3
    ) / (q2_2 * q2_3 * q2_4)
    haar_left_udd = (
        (q0 ** 2) * (q2_2 * q2_4 - q2_2 * q2_3)
    ) / (q2_2 * q2_3 * q2_4)
    kms_ratio_err = abs(haar_left_uud / haar_left_udd - q0 ** 2)
    trace_ratio_err = abs(eps_p_v3 / eps_n_v3 - q0 ** 2)

    # 4. Borromean-Catalan Reciprocal-Catalan StagedCut & Log-KMS / 2-Scale Table
    rec_lo_133, rec_width_133 = eval_reciprocal_catalan_staged_cut(133)
    vol_b3_exact = mp.mpf(8) * mp.catalan
    rec_exact = vol_b3_exact - mp.pi * mp.log(mp.mpf(2) + mp.sqrt(mp.mpf(3)))
    rec_bracket_ok = bool(rec_lo_133 <= rec_exact <= rec_lo_133 + rec_width_133)

    alpha_bind = me * vol_b3_exact
    bc_log_kms = alpha_bind * (mp.mpf(2) * ln_q0)
    bc_alg_ha = alpha_bind * h_a
    bc_log_kms_schwinger = bc_log_kms * schwinger_anom_c

    f_hankel = mp.mpf("0.520011")
    q_np = -mp.mpf(1) / mp.mpf(3)
    tau_e = (q0 ** 3) * (q0 ** 4 + 1) / ((q0 ** 2 + 1) ** 2)
    u_derived = mp.mpf(1) / (-mp.log(tau_e))
    u_e0 = mp.mpf(1) / (q0 * (q0 - 1))
    u_bor = vol_b3_exact

    dc_h2 = (q0 ** 4 + qinv ** 4) - (q0 ** 2 + qinv ** 2)
    dc = dc_h2 / (h_a ** 2)
    d_beta = mp.log(q0 ** 2 + qinv ** 2)

    two_scale_table = []
    for u_name, u_val in (
        ("derived_electron_unit", u_derived),
        ("mass_formula_E0", u_e0),
        ("borromean_catalan_8G", u_bor),
    ):
        flav_mev = (mp.mpf(2) * ln_q0 * u_val) * me
        for op_name, op_val in (("beta_gap", d_beta), ("Casimir_C", dc), ("Casimir_h2C", dc_h2)):
            gap_me = u_val * op_val
            d_rad = mp.sqrt(q0 / mp.mpf(2)) / mp.sqrt(gap_me / m_pe)
            em_mev = (f_hankel * alpha_form_c * q_np * m_pe / d_rad) * me
            tot_mev = flav_mev + em_mev
            two_scale_table.append(
                {
                    "unit": u_name,
                    "gap_op": op_name,
                    "D_radius": fmt(d_rad, 16),
                    "flavour_MeV": fmt(flav_mev, 16),
                    "EM_FormC_MeV": fmt(em_mev, 16),
                    "flavour_over_abs_EM": fmt(flav_mev / abs(em_mev), 12),
                    "total_MeV": fmt(tot_mev, 16),
                    "vs_Delta_m_np_err_pct": fmt((tot_mev / dnp_exp - 1) * 100, 8),
                    "vs_Q_beta_err_pct": fmt((tot_mev / qbeta_exp - 1) * 100, 8),
                }
            )

    checks = {
        "c2_unbounded_k_chi21_signs_verified": bool(
            chi21_v1 < 0 and chi21_v2 < 0 and chi21_v3 > 0
        ),
        "six_strand_S6_universal_three_fixed_verified": bool(
            comb_data["universal_three_fixed_theorem_verified"]
        ),
        "all_9_min_lepton_words_match_3qinv4_minus_4h2": bool(
            len(min_words_6) == 9 and max_closed_form_diff < mp.mpf("1e-80")
        ),
        "all_canonical_6strand_lepton_factors_below_1": all(
            row["f_L_lt_1"] for row in lepton_norms.values()
        ),
        "oqsu2_haar_kms_and_v3_trace_ratio_equal_q0_sq": bool(
            kms_ratio_err < mp.mpf("1e-80") and trace_ratio_err < mp.mpf("1e-80")
        ),
        "form_b_alpha_em_matches_scorecard_to_11_digits": bool(
            abs((mp.mpf(1) / alpha_form_b) - mp.mpf("137.03599912695")) < mp.mpf("1e-10")
        ),
        "borromean_reciprocal_catalan_staged_cut_N133_verified": bool(
            rec_bracket_ok and rec_width_133 < mp.mpf("1e-80")
        ),
    }
    assert all(checks.values()), f"Probe check failed: {checks}"

    return {
        "q0_proton_50dps": fmt(q0, OUT_DPS),
        "checks": checks,
        "c1_c3_premise_audit_and_baseline": {
            "C1_status": "Open identification: two-term Lagrangian reduces to eps_n - eps_p on shared nucleon closure, but 9-strand beta interaction is not yet reduced to standalone nucleon difference",
            "C2_status": "k <= 10 cap DISCHARGED across all k >= 1 (frobeniusSelected_all_pos_unique); reading-3 SDP premise itself remains provisional",
            "C3_status": "Posited E_0 scale remains open; log-free-energy KMS vs linear trace-difference dichotomy quantified below",
            "chi21_V1": fmt(chi21_v1, OUT_DPS),
            "chi21_V2": fmt(chi21_v2, OUT_DPS),
            "chi21_V3": fmt(chi21_v3, OUT_DPS),
            "Q_beta_C1C3_MeV": fmt(qbeta_c1c3, OUT_DPS),
            "Q_beta_exp_MeV": fmt(qbeta_exp, 15),
            "Q_beta_C1C3_err_pct": fmt((qbeta_c1c3 / qbeta_exp - 1) * 100, 10),
            "m_n_C1C3_MeV": fmt(mn_c1c3, OUT_DPS),
            "m_n_exp_MeV": fmt(mn_exp, 15),
            "m_n_C1C3_err_ppm": fmt((mn_c1c3 / mn_exp - 1) * mp.mpf("1e6"), 10),
            "Delta_m_np_C1C3_MeV": fmt(dnp_c1c3, OUT_DPS),
            "Delta_m_np_exp_MeV": fmt(dnp_exp, 15),
            "Delta_m_np_C1C3_err_pct": fmt((dnp_c1c3 / dnp_exp - 1) * 100, 10),
        },
        "six_strand_lepton_pair_rigidification": {
            "combinatorics": comb_data,
            "cost_minimal_vertex_count": 3,
            "cost_minimal_words": min_words_6,
            "closed_form_tr_WL_3qinv4_minus_4h2": fmt(closed_form_min_wl, OUT_DPS),
            "max_abs_diff_across_9_words": fmt(max_closed_form_diff, 12),
            "normalizations": lepton_norms,
        },
        "oqsu2_haar_kms_and_schwinger_em": {
            "form_B_alpha_inv": fmt(mp.mpf(1) / alpha_form_b, OUT_DPS),
            "form_C_alpha_inv": fmt(mp.mpf(1) / alpha_form_c, OUT_DPS),
            "codata_alpha_inv": fmt(alpha_inv_exp, 15),
            "schwinger_1_plus_alpha_over_2pi": fmt(schwinger_anom_c, OUT_DPS),
            "haar_left_uud_over_udd": fmt(haar_left_uud / haar_left_udd, OUT_DPS),
            "q0_squared": fmt(q0 ** 2, OUT_DPS),
            "two_scale_table": two_scale_table,
        },
        "borromean_catalan_scale_synthesis": {
            "Vol_B3_8G": fmt(vol_b3_exact, OUT_DPS),
            "reciprocal_catalan_R_B3_lo_N133": fmt(rec_lo_133, OUT_DPS),
            "reciprocal_catalan_staged_cut_width_N133": fmt(rec_width_133, 12),
            "alpha_bind_MeV": fmt(alpha_bind, OUT_DPS),
            "BC1_alpha_bind_2lnq0_MeV": fmt(bc_log_kms, OUT_DPS),
            "BC1_vs_Q_beta_err_pct": fmt((bc_log_kms / qbeta_exp - 1) * 100, 10),
            "BC1_vs_Q_beta_err_keV": fmt((bc_log_kms - qbeta_exp) * 1000, 10),
            "BC1_plus_me_vs_Delta_m_np_err_pct": fmt(
                ((bc_log_kms + me) / dnp_exp - 1) * 100, 10
            ),
            "BC1_schwinger_dressed_MeV": fmt(bc_log_kms_schwinger, OUT_DPS),
            "BC1_schwinger_vs_Q_beta_err_pct": fmt(
                (bc_log_kms_schwinger / qbeta_exp - 1) * 100, 10
            ),
            "BC1_schwinger_vs_Q_beta_err_keV": fmt(
                (bc_log_kms_schwinger - qbeta_exp) * 1000, 10
            ),
            "BC3_alpha_bind_hA_MeV": fmt(bc_alg_ha, OUT_DPS),
            "BC3_vs_Q_beta_err_pct": fmt((bc_alg_ha / qbeta_exp - 1) * 100, 10),
            "BC3_vs_Q_beta_err_keV": fmt((bc_alg_ha - qbeta_exp) * 1000, 10),
            "BC1_read_directly_as_Delta_m_np_err_pct": fmt(
                (bc_log_kms / dnp_exp - 1) * 100, 10
            ),
            "observable_assignment_caveat": (
                "Under KMS free energy F = -Lambda ln Z, Z_p / Z_n = q_0^2 gives F(n) - F(p) = "
                "+2 Lambda ln q_0 > 0 (neutron heavier, right sign), and spectator factor "
                "tr_W(V^3)/[2]_q^3 (~3/8) cancels identically. However, F(n) - F(p) is a two-nucleon "
                "energy difference (physically Delta m_np = 1.29333 MeV, -39.58% short at Lambda = alpha_bind) "
                "unless the emitted electron rest energy m_e is already subtracted in the beta transition "
                "functional; reading 0.78140 MeV (-0.119%) or Schwinger-dressed 0.78231 MeV (-0.0033%, -26 eV!) "
                "as Q_beta requires deriving why the transition log-functional omits m_e."
            ),
        },
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write-witness",
        action="store_true",
        help="Write proton-pinned .witness.json next to this script.",
    )
    args = parser.parse_args()

    payload = run_probe()
    if args.write_witness:
        witness = {
            "schema": "probe-witness/v1",
            "probe": "qbeta_mn_dnp_haar_schwinger_probe",
            "beans": ["qou-npdq", "qou-s028"],
            "lean": "QOU/Nuclear/QBetaSixStrandHaarCatalanSynthesis.lean",
            "audit": "docs/audits/2026-11-28-qbeta-mn-dnp-c1c3-haar-schwinger-audit.md",
            "scriptFile": os.path.basename(__file__),
            **payload,
        }
        WitnessBuilder.stamp_staleness_metadata(
            witness, script_path=str(_HERE), engine="mpmath", q0_anchor="proton"
        )
        out_path = _HERE.with_name("qbeta_mn_dnp_haar_schwinger_probe.witness.json")
        atomic_write_json(out_path, witness, indent=2, ensure_ascii=True)

    print(json.dumps(payload, indent=2, default=_mpf_strict_json_default))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
