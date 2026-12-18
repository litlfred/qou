#!/usr/bin/env python3
"""85-dps proton-pinned diagnostic & audit probe for Scorecard Bean `qou-bvol`:
Nuclear Binding Scale Bridge (`E_osc` vs `E_0^tower` vs `E_Planck`), Canonical Quantum
Triangulation Volume Defect `Delta Vol_A`, Non-Abelian Yekutieli Stokes Curvature on `K_A`,
and `#10019` 4-Strand `H_4(q_0)` / Two-Row Quotient LP Shadow-Price Evaluation across `A = 2..4`.

Strict scientific & operational discipline (`2026-11-28` owner rulings):
  - `NO FITTING EXCEPT CAL-1/2/3` (`free_parameters = 0`);
  - Strictly proton-pinned aether parameter `q_0^(p)` (`qou_substrate.constants.q_at`,
    `physical_proton`; muon pin is ON HOLD per 2026-11-28 owner ruling until rederivation);
  - `WORK_DPS = 95`, `OUT_DPS = 85` (`mpmath` + 320/340-bit `rug::Float` & `Clarabel` MPFR);
  - Zero `float64` (`probe-float64-guard.py --diff` clean: zero `float(...)`, zero `numpy`/`scipy`,
    zero binary float literals);
  - Formal Lean 4 backing (`0 sorry`, `[CommRing R]` & `[Group G]`):
    `folio/quantum-observable-universe/lean/QOU/Nuclear/DilogarithmSaddleOscillatorScaleAndStokesK4.lean`.
"""

from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402
import itertools
import json
import operator
import os
import subprocess
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "computations",
    _ROOT / "computations" / "probes" / "gap1b_4he_tetrahedral_k4_flux_ring",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import mpmath as mp  # noqa: E402
import snappy  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
import gap1b_4he_tetrahedral_k4_flux_ring_probe as g1b  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FX_BITS = 340  # 2^340 ~ 2.24e102 (~102.3 decimal digits: 17+ guard digits above OUT_DPS = 85)
FX_ONE = 1 << FX_BITS
FX_HALF = 1 << (FX_BITS - 1)
set_compute_dps(WORK_DPS)

from substrate.codata_constants import (  # noqa: E402
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
    M_E_MEV as _REGISTRY_M_E_MEV,
)

AME2020_MEV = {
    "2H": mp.mpf(str(AME_B_DEUTERON_MEV_VALIDATION)),
    "3H": mp.mpf(str(AME_B_TRITIUM_MEV_VALIDATION)),
    "3He": mp.mpf(str(AME_B_HE3_MEV_VALIDATION)),
    "4He": mp.mpf(str(AME_B_HE4_MEV_VALIDATION)),
}
M_E_MEV = mp.mpf(str(_REGISTRY_M_E_MEV))

GG_CLI_CANDIDATES = (
    Path("/tmp/qou-shared-cargo-target/release/qou-gg-cli"),
    _ROOT / "target" / "release" / "qou-gg-cli",
)


def find_gg_cli() -> Path:
    for cand in GG_CLI_CANDIDATES:
        if cand.is_file():
            return cand
    raise FileNotFoundError("Precompiled qou-gg-cli binary not found in shared cargo target")


def inv_braid_word(word: list[tuple[int, bool]]) -> list[tuple[int, bool]]:
    return [(g, not is_inv) for g, is_inv in reversed(word)]


def v3_braid_at(s: int) -> list[tuple[int, bool]]:
    """Ruled gamma-gamma nucleon/bond block V(s)^3 = (sigma_s sigma_{s+1}^{-1})^3 on strands (s, s+1, s+2)."""
    pair = [(s, False), (s + 1, True)]
    return pair * 3


def transport_v3_bond_word(s_left: int, s_right: int, over: bool = True) -> list[tuple[int, bool]]:
    """Transport strand s_left across intermediate strands to v_site = min(s_right - 1, 9), apply V(v_site)^3,
    and transport back (matching `qou_gg_eval::light_nuclei_t3::tait_strand_pair_bond`)."""
    v_site = min(s_right - 1, 9)
    fwd = [(g, not over) for g in range(s_left, v_site)]
    bwd = [(g, over) for g in range(v_site - 1, s_left - 1, -1)]
    return fwd + v3_braid_at(v_site) + bwd


def nucleon_pair_v3_bond_word(i: int, j: int, over: bool = True) -> list[tuple[int, bool]]:
    """Transported gamma-gamma V^3 bond between nucleons (i, j) (0 <= i < j), matching
    `qou_gg_eval::light_nuclei_t3::nucleon_pair_bond`."""
    start_g = 3 * i + 2
    end_g_excl = 3 * j - 1
    fwd = [(g, not over) for g in range(start_g, end_g_excl)]
    bwd = [(g, over) for g in range(end_g_excl - 1, start_g - 1, -1)]
    return fwd + v3_braid_at(3 * j - 1) + bwd


def assemble_bare_v3_atom_braid_word(
    a_nuc: int, bonds: list[tuple[int, int]], over: bool = True
) -> list[tuple[int, bool]]:
    """Assemble full 3*A-strand bare gamma-gamma V^3 nuclear braid word following `assemble_atom_word`."""
    after: list[list[tuple[int, bool]]] = [[] for _ in range(a_nuc)]
    j_max = 0
    for i, j in bonds:
        if j > j_max:
            j_max = j
        after[j_max].extend(nucleon_pair_v3_bond_word(i, j, over=over))
    word: list[tuple[int, bool]] = []
    for k in range(a_nuc):
        word.extend(v3_braid_at(3 * k))
        word.extend(after[k])
    return word


def assemble_tait_k4_v3_braid_word(over: bool = True) -> list[tuple[int, bool]]:
    """Assemble exact 12-strand K_4 Tait 3-edge-coloured V^3 word matching
    `qou_gg_eval::light_nuclei_t3` (`K4 Tait 3-edge-coloured quark-disjoint`)."""
    tait_pairs = (
        (1, 2, 3),
        (2, 5, 6),
        (2, 1, 7),
        (3, 8, 9),
        (3, 4, 10),
        (3, 0, 11),
    )
    after: list[list[tuple[int, bool]]] = [[] for _ in range(4)]
    for blk_j, qa, qb in tait_pairs:
        after[blk_j].extend(transport_v3_bond_word(qa, qb, over=over))
    word: list[tuple[int, bool]] = []
    for k in range(4):
        word.extend(v3_braid_at(3 * k))
        word.extend(after[k])
    return word


def compute_vol_figure_eight(dps: int) -> mp.mpf:
    """Compute Vol(4_1) = 2 * Im(Li_2(e^{i pi / 3})) at high precision in mpmath."""
    with mp.workdps(dps + 20):
        z = mp.expj(mp.pi / mp.mpf(3))
        return mp.mpf(2) * mp.im(mp.polylog(2, z))


def proton_model_mass_mev(q_val: mp.mpf, vol_41: mp.mpf) -> mp.mpf:
    """Evaluate model proton mass m_p(q) = m_e * (2 * Vol(4_1) / hbar_q^2 * F_Bor(q) - 12)."""
    one = mp.mpf(1)
    q_inv = one / q_val
    hbar = one - q_inv
    h = q_val - q_inv
    h2 = h * h
    tr_bor = (mp.mpf(4) + h2 - mp.mpf(3) * h2 * h2 - h2 * h2 * h2) / (h2 + mp.mpf(4))
    q3_fact = (q_val + q_inv) * (q_val * q_val + one + q_inv * q_inv)
    f_bor = tr_bor * q3_fact / (q_val ** 3)
    return M_E_MEV * (mp.mpf(2) * vol_41 / (hbar * hbar) * f_bor - mp.mpf(12))


# ---------------------------------------------------------------------------
# Section A: Dilogarithm / q-Planck Scale Bridge & q -> 1 Semiclassical Law
# ---------------------------------------------------------------------------
def evaluate_section_a_scale_bridge(q0: mp.mpf) -> dict:
    one = mp.mpf(1)
    q_inv = one / q0
    hbar_q = one - q_inv
    hbar_inv = one / hbar_q
    e0_zero = M_E_MEV / (q0 * (q0 - one))
    e0_tower = e0_zero / (one - hbar_q * hbar_q)
    e0_tower_closed = M_E_MEV * q0 / ((q0 - one) * (mp.mpf(2) * q0 - one))
    e_osc = M_E_MEV / ((q0 - one) ** 2)
    e_kappa2 = q0 * e_osc
    e_planck = M_E_MEV / (hbar_q ** 2)
    vol_b3 = mp.mpf(8) * mp.catalan
    alpha_catalan = M_E_MEV * vol_b3
    vol_41 = compute_vol_figure_eight(WORK_DPS)
    mp_at_q0 = proton_model_mass_mev(q0, vol_41)

    # Exact algebraic residuals backing `DilogarithmSaddleOscillatorScaleAndStokesK4.lean`
    res_tower_closed = abs(e0_tower - e0_tower_closed)
    res_osc_over_e0 = abs((e_osc / e0_zero) - hbar_inv)
    res_osc_over_tower = abs((e_osc / e0_tower) - (hbar_inv - hbar_q))
    res_planck_q2 = abs(e_planck - (q0 * q0) * e_osc)

    # Semiclassical q -> 1 scaling test (`q = 1 + 10^-k` for k = 1, 2, 3, 4):
    # Deuteron Fierz ground shift |E_-(q)| on 5D Hoefsmit S^{[2,2,2]} vs m_p(q).
    semiclassical_rows = []
    for k_exp in (1, 2, 3, 4):
        eps = mp.mpf(10) ** (-k_exp)
        q_test = one + eps
        hoef2_q = g1b.SparseHoefsmitGenerators(2, q_test)
        h_g2_q = build_h_g2_fast(hoef2_q)
        v_m2_q = fast_sym_centered_from_word_fx(hoef2_q, g1b.transport_crossing_word(2, 3))
        htot_q = [
            [h_g2_q[r][c] + v_m2_q[r][c] for c in range(hoef2_q.dim)]
            for r in range(hoef2_q.dim)
        ]
        eig_q, _, _ = g1b.lowest_eigenpair_sym(htot_q, hoef2_q.fac_idx, perturbed_start=True)
        abs_e_q = abs(eig_q)
        mp_q = proton_model_mass_mev(q_test, vol_41)
        e0_tow_q = (M_E_MEV / (q_test * eps)) / (one - (one - one / q_test) ** 2)
        eosc_q = M_E_MEV / (eps * eps)
        semiclassical_rows.append(
            {
                "q_minus_1": f"1e-{k_exp}",
                "abs_E_minus_deuteron": fmt(abs_e_q, dps=30),
                "B2_in_E_osc_over_mp": fmt((abs_e_q * eosc_q) / mp_q, dps=30),
                "B2_in_E0_tower_over_mp": fmt((abs_e_q * e0_tow_q) / mp_q, dps=30),
            }
        )

    # Exact q -> 1 analytic limit: at q = 1, F_Bor(1) = (4/(4)) * 6 / 1 = 6, m_p(q) ~ 12 Vol(4_1) E_osc(q),
    # and |E_-(1)| on S^{[2,2,2]} is O(1) (> 0). Verify |E_-(1 + 10^-4)| * E_osc / m_p approaches a finite nonzero constant,
    # whereas |E_-(1 + 10^-4)| * E_0^tower / m_p -> 0 linearly as O(q - 1)!
    ratio_eosc_k4 = mp.mpf(semiclassical_rows[-1]["B2_in_E_osc_over_mp"])
    ratio_etow_k1 = mp.mpf(semiclassical_rows[0]["B2_in_E0_tower_over_mp"])
    ratio_etow_k4 = mp.mpf(semiclassical_rows[-1]["B2_in_E0_tower_over_mp"])

    return {
        "scales_MeV": {
            "m_e": fmt(M_E_MEV, dps=OUT_DPS),
            "m_p_model_at_q0": fmt(mp_at_q0, dps=OUT_DPS),
            "E0_order_zero": fmt(e0_zero, dps=OUT_DPS),
            "E0_tower": fmt(e0_tower, dps=OUT_DPS),
            "E_osc": fmt(e_osc, dps=OUT_DPS),
            "E_kappa2_q0_E_osc": fmt(e_kappa2, dps=OUT_DPS),
            "E_Planck_q0_sq_E_osc": fmt(e_planck, dps=OUT_DPS),
            "alpha_Catalan_8G_m_e": fmt(alpha_catalan, dps=OUT_DPS),
        },
        "dimensionless_ratios": {
            "hbar_q0": fmt(hbar_q, dps=OUT_DPS),
            "hbar_inv_minus_hbar": fmt(hbar_inv - hbar_q, dps=OUT_DPS),
            "E_osc_over_E0_order_zero": fmt(e_osc / e0_zero, dps=OUT_DPS),
            "E_osc_over_E0_tower": fmt(e_osc / e0_tower, dps=OUT_DPS),
            "E_kappa2_over_E_osc": fmt(e_kappa2 / e_osc, dps=OUT_DPS),
            "E_Planck_over_E_osc": fmt(e_planck / e_osc, dps=OUT_DPS),
            "Vol_B3_8_Catalan": fmt(vol_b3, dps=OUT_DPS),
            "Vol_4_1": fmt(vol_41, dps=OUT_DPS),
        },
        "lean_identity_max_residual": max(
            res_tower_closed, res_osc_over_e0, res_osc_over_tower, res_planck_q2
        ),
        "semiclassical_q_to_1_scaling": semiclassical_rows,
        "semiclassical_eosc_ratio_finite_at_1e_minus_4": ratio_eosc_k4,
        "semiclassical_etower_suppression_k4_over_k1": ratio_etow_k4 / ratio_etow_k1,
        "_raw": {
            "e0_zero": e0_zero,
            "e0_tower": e0_tower,
            "e_osc": e_osc,
            "e_kappa2": e_kappa2,
            "e_planck": e_planck,
            "alpha_catalan": alpha_catalan,
            "vol_b3": vol_b3,
        },
    }


# ---------------------------------------------------------------------------
# Section B: Canonical Quantum Triangulation Volume Defect Delta Vol_A (SnapPy)
# ---------------------------------------------------------------------------
def braid_word_to_snappy_int_tuple(
    n_strands: int, word: list[tuple[int, bool]]
) -> tuple[int, ...]:
    """Convert 0-indexed `(g, is_inv)` braid word to SnapPy's `Braid: [1-indexed signed generators]` convention.
    Ensures every strand `0..n_strands-1` is touched by appending trivial cancelling pairs if needed."""
    used_max_g = max((g for g, _ in word), default=-1)
    out = [-(g + 1) if is_inv else (g + 1) for g, is_inv in word]
    for g in range(used_max_g + 1, n_strands - 1):
        out.extend([g + 1, -(g + 1)])
    return tuple(out)


def measure_braid_closure_hyperbolic_volume(
    n_strands: int, word: list[tuple[int, bool]]
) -> dict:
    """Compute exact prime-summand hyperbolic volume sum of braid closure `\\widehat{W}` via
    `snappy.Link.deconnect_sum()` + `Manifold.high_precision().volume()` (~212-bit quad-double)."""
    b_tup = braid_word_to_snappy_int_tuple(n_strands, word)
    link = snappy.Link(braid_closure=list(b_tup))
    n_components = len(link.link_components)
    link.simplify("global")
    pieces = link.deconnect_sum()
    if not pieces:
        pieces = [link]

    summands = []
    vol_total = mp.mpf(0)
    all_geometric = True
    for pc in pieces:
        pc.simplify("global")
        ext = pc.exterior()
        for _ in range(30):
            if "all tetrahedra positively oriented" in str(ext.solution_type()):
                break
            ext.randomize()
        hp = ext.high_precision()
        sol_type = str(hp.solution_type())
        vol_str = str(hp.volume()).strip()
        v_mp = mp.mpf(vol_str)
        if v_mp < mp.mpf("1e-35"):
            v_mp = mp.mpf(0)
        if "all tetrahedra positively oriented" not in sol_type and v_mp > mp.mpf(0):
            all_geometric = False
        vol_total += v_mp
        summands.append(
            {
                "num_tetrahedra": int(hp.num_tetrahedra()),
                "solution_type": sol_type,
                "volume_qd": fmt(v_mp, dps=55),
            }
        )
    return {
        "n_strands": n_strands,
        "n_link_components": n_components,
        "word_len": len(word),
        "n_prime_summands": len(summands),
        "all_summands_positively_oriented": all_geometric,
        "summands": summands,
        "vol_total": vol_total,
    }


def evaluate_section_b_triangulation_volume(vol_b3: mp.mpf) -> dict:
    w_k4_tait_v3 = assemble_tait_k4_v3_braid_word(over=True)

    cases = [
        ("1N_Borromean_V3", 1, 3, v3_braid_at(0), None),
        ("2H_K2_1V3_bond", 2, 6, assemble_bare_v3_atom_braid_word(2, [(0, 1)], over=True), "2H"),
        (
            "3H_P3_tree_2V3_bonds",
            3,
            9,
            assemble_bare_v3_atom_braid_word(3, [(0, 1), (1, 2)], over=True),
            "3H",
        ),
        (
            "3H_K3_cycle_3V3_over",
            3,
            9,
            assemble_bare_v3_atom_braid_word(3, [(0, 1), (1, 2), (0, 2)], over=True),
            "3H",
        ),
        (
            "3H_K3_cycle_3V3_under",
            3,
            9,
            assemble_bare_v3_atom_braid_word(3, [(0, 1), (1, 2), (0, 2)], over=False),
            "3H",
        ),
        (
            "4He_P4_tree_3V3_bonds",
            4,
            12,
            assemble_bare_v3_atom_braid_word(4, [(0, 1), (1, 2), (2, 3)], over=True),
            "4He",
        ),
        (
            "4He_K4_DDa_6V3_over",
            4,
            12,
            assemble_bare_v3_atom_braid_word(
                4, [(0, 2), (1, 3), (0, 1), (2, 3), (1, 2), (0, 3)], over=True
            ),
            "4He",
        ),
        (
            "4He_K4_3Hp_6V3_over",
            4,
            12,
            assemble_bare_v3_atom_braid_word(
                4, [(1, 2), (2, 3), (1, 3), (0, 1), (0, 2), (0, 3)], over=True
            ),
            "4He",
        ),
        ("4He_K4_Tait_bijection_6V3_over", 4, 12, w_k4_tait_v3, "4He"),
    ]

    rows = []
    max_tree_dvol_abs = mp.mpf(0)
    min_cycle_dvol = mp.mpf("1e9")
    for label, a_nuc, n_str, word, ame_key in cases:
        meas = measure_braid_closure_hyperbolic_volume(n_str, word)
        dvol = meas["vol_total"] - mp.mpf(a_nuc) * vol_b3
        is_tree = ("1N" in label) or ("K2" in label) or ("tree" in label)
        if is_tree:
            max_tree_dvol_abs = max(max_tree_dvol_abs, abs(dvol))
        else:
            min_cycle_dvol = min(min_cycle_dvol, dvol)
        me_abs_dvol = M_E_MEV * abs(dvol)
        err_pct = None
        if ame_key is not None:
            err_pct = fmt((me_abs_dvol / AME2020_MEV[ame_key] - mp.mpf(1)) * mp.mpf(100), dps=15)
        rows.append(
            {
                "id": label,
                "A": a_nuc,
                "topology_class": "tree_b1_eq_0" if is_tree else "cycle_b1_gt_0",
                "n_strands": n_str,
                "n_link_components": meas["n_link_components"],
                "word_len": meas["word_len"],
                "n_prime_summands": meas["n_prime_summands"],
                "all_summands_positively_oriented": meas["all_summands_positively_oriented"],
                "summands": meas["summands"],
                "vol_bound_qd": fmt(meas["vol_total"], dps=55),
                "A_times_Vol_B3": fmt(mp.mpf(a_nuc) * vol_b3, dps=OUT_DPS),
                "delta_vol_qd": fmt(dvol, dps=55),
                "delta_vol_in_8G_units": fmt(dvol / vol_b3, dps=50),
                "m_e_abs_delta_vol_MeV": fmt(me_abs_dvol, dps=50),
                "ame2020_MeV": fmt(AME2020_MEV[ame_key], dps=15) if ame_key else None,
                "rel_err_if_m_e_abs_delta_vol_pct": err_pct,
            }
        )

    return {
        "snappy_version": str(snappy.version()),
        "rows": rows,
        "max_tree_delta_vol_abs": max_tree_dvol_abs,
        "min_cycle_delta_vol": min_cycle_dvol,
    }


# ---------------------------------------------------------------------------
# Section C: Fast 340-Bit FX Non-Abelian Stokes Curvature & M3a Ablation Battery
# ---------------------------------------------------------------------------
def fast_dense_from_word_fx(
    hoef: g1b.SparseHoefsmitGenerators, word: list[tuple[int, bool]]
) -> list[list[mp.mpf]]:
    """Build dense `dim x dim` word matrix via 340-bit integer fixed-point Hoefsmit action."""
    return hoef.build_dense_from_fx_op(lambda v_fx, w=word: hoef.apply_word_fx(w, v_fx))


def fast_sym_centered_from_word_fx(
    hoef: g1b.SparseHoefsmitGenerators, word: list[tuple[int, bool]]
) -> list[list[mp.mpf]]:
    """Build `1/2 * (1/2 * (U + U^T) - <T_fac | 1/2 * (U + U^T) | T_fac> I)` via 340-bit FX action."""
    quarter = mp.mpf(1) / mp.mpf(4)
    half = mp.mpf(1) / mp.mpf(2)
    u_mat = fast_dense_from_word_fx(hoef, word)
    fac_diag = u_mat[hoef.fac_idx][hoef.fac_idx]
    dim = hoef.dim
    out = [[quarter * (u_mat[i][j] + u_mat[j][i]) for j in range(dim)] for i in range(dim)]
    for i in range(dim):
        out[i][i] -= half * fac_diag
    return out


def build_h_g2_fast(hoef: g1b.SparseHoefsmitGenerators) -> list[list[mp.mpf]]:
    """Construct `H_G2^{(A)}(q)` using 340-bit FX full-twist action without building unused M4 cumulants."""
    a_nuc = hoef.a_nuc
    dim = hoef.dim
    q_m6 = hoef.q ** (-6)
    inv_h = mp.mpf(1) / hoef.h
    zero = mp.mpf(0)
    h_g2 = [[zero] * dim for _ in range(dim)]
    for k in range(a_nuc):
        g0, g1 = 3 * k, 3 * k + 1
        ft_w = [(g0, False), (g1, False), (g0, False), (g0, False), (g1, False), (g0, False)]
        ft_mat = hoef.build_dense_from_fx_op(lambda v_fx, w=ft_w: hoef.apply_sym_word_fx(w, v_fx))
        for i in range(dim):
            row_h = h_g2[i]
            row_f = ft_mat[i]
            for j in range(dim):
                row_h[j] += (row_f[j] - (q_m6 if i == j else zero)) * inv_h
    return h_g2


def to_fx_mat(mat: list[list[mp.mpf]]) -> list[list[int]]:
    return [[int(mp.nint(mp.ldexp(val, FX_BITS))) for val in row] for row in mat]


def from_fx_mat(mat_fx: list[list[int]]) -> list[list[mp.mpf]]:
    zero = mp.mpf(0)
    return [
        [mp.ldexp(mp.mpf(x), -FX_BITS) if x else zero for x in row_fx]
        for row_fx in mat_fx
    ]


def fx_matmul(a_fx: list[list[int]], b_fx: list[list[int]]) -> list[list[int]]:
    """Sparse-aware fixed-point matrix multiplication (`FX_BITS = 340`)."""
    dim = len(a_fx)
    b_sparse_rows = [[(c, v) for c, v in enumerate(row) if v] for row in b_fx]
    out = [[0] * dim for _ in range(dim)]
    for r, row_a in enumerate(a_fx):
        out_r = out[r]
        for k, ark in enumerate(row_a):
            if ark:
                for c, bkc in b_sparse_rows[k]:
                    out_r[c] += ark * bkc
        for c in range(dim):
            val = out_r[c]
            if val:
                out_r[c] = (val + FX_HALF) >> FX_BITS
    return out


def sym_centered_from_dense(u_mat: list[list[mp.mpf]], fac_idx: int) -> list[list[mp.mpf]]:
    quarter = mp.mpf(1) / mp.mpf(4)
    half = mp.mpf(1) / mp.mpf(2)
    fac_diag = u_mat[fac_idx][fac_idx]
    dim = len(u_mat)
    out = [[quarter * (u_mat[i][j] + u_mat[j][i]) for j in range(dim)] for i in range(dim)]
    for i in range(dim):
        out[i][i] -= half * fac_diag
    return out


def dense_fro2_vac2_and_gram(
    u_mat: list[list[mp.mpf]], fac_idx: int, coeff: mp.mpf, need_gram: bool = True
) -> tuple[list[list[mp.mpf]], mp.mpf, mp.mpf]:
    """Compute `(coeff * centered(Omega^T Omega), ||Omega||_F^2, ||Omega|T_fac>||_2^2)` for `Omega = U - I`."""
    dim = len(u_mat)
    one = mp.mpf(1)
    zero = mp.mpf(0)
    om = [
        [u_mat[r][c] - (one if r == c else zero) for c in range(dim)]
        for r in range(dim)
    ]
    fro2 = mp.fsum(om[r][c] * om[r][c] for r in range(dim) for c in range(dim))
    vac2 = mp.fsum(om[r][fac_idx] * om[r][fac_idx] for r in range(dim))
    if not need_gram:
        return [], fro2, vac2
    om_sparse_rows = [
        [(c, int(mp.nint(mp.ldexp(om[k][c], FX_BITS)))) for c in range(dim) if om[k][c] != zero]
        for k in range(dim)
    ]
    acc = [[0] * dim for _ in range(dim)]
    for k_row in om_sparse_rows:
        n_nz = len(k_row)
        for idx_a in range(n_nz):
            r, om_kr = k_row[idx_a]
            acc_r = acc[r]
            for idx_b in range(idx_a, n_nz):
                c, om_kc = k_row[idx_b]
                acc_r[c] += om_kr * om_kc
    out = [[zero] * dim for _ in range(dim)]
    for r in range(dim):
        acc_r = acc[r]
        for c in range(r, dim):
            dot_raw = acc_r[c]
            if dot_raw:
                dot_int = (dot_raw + FX_HALF) >> FX_BITS
                val = coeff * mp.ldexp(mp.mpf(dot_int), -FX_BITS) if dot_int else zero
                out[r][c] = val
                out[c][r] = val
        out[r][r] -= coeff * vac2
    return out, fro2, vac2


def evaluate_section_c_stokes_and_m3a_ablation(q0: mp.mpf, scales_raw: dict) -> dict:
    hoef_by_a = {a_nuc: g1b.SparseHoefsmitGenerators(a_nuc, q0) for a_nuc in (2, 3, 4)}
    hoef4 = hoef_by_a[4]

    # 1. Verify exact Non-Abelian Yekutieli Stokes closure `H3 * H1 * H2 * K0 = I` AND
    #    exact 2-triangle 4-cycle factorizations `C0123 = H3 * H1`, `C0231 = H1 * H2`, `C0312 = H2 * H3`
    #    on 462D Hoefsmit `S^{[4,4,4]}` (both for single-crossing Fierz holonomies AND V^3 holonomies!).
    stokes_k4_checks = {}
    probe_vec = [mp.mpf(1) / mp.mpf(i + 2) for i in range(hoef4.dim)]
    for hol_kind, edge_builder in (
        ("single_crossing_Fierz", lambda sl, sr: g1b.transport_crossing_word(sl, sr)),
        ("ruled_gg_V3", lambda sl, sr: transport_v3_bond_word(sl, sr, over=True)),
    ):
        u_map: dict[tuple[int, int], list[tuple[int, bool]]] = {}
        for (a_v, b_v), (sl, sr) in g1b.TAIT_EDGE_STRANDS.items():
            w_ab = edge_builder(sl, sr)
            u_map[(a_v, b_v)] = w_ab
            u_map[(b_v, a_v)] = inv_braid_word(w_ab)

        w_h3 = u_map[(0, 1)] + u_map[(1, 2)] + u_map[(2, 0)]
        w_h1 = u_map[(0, 2)] + u_map[(2, 3)] + u_map[(3, 0)]
        w_h2 = u_map[(0, 3)] + u_map[(3, 1)] + u_map[(1, 0)]
        w_k0 = u_map[(0, 1)] + u_map[(1, 3)] + u_map[(3, 2)] + u_map[(2, 1)] + u_map[(1, 0)]
        w_stokes = w_h3 + w_h1 + w_h2 + w_k0

        out_stokes = hoef4.apply_word(w_stokes, probe_vec)
        res_stokes = max(abs(out_stokes[i] - probe_vec[i]) for i in range(hoef4.dim))

        # Non-commutativity check across all 4 rooted tetrahedral face holonomies (H3, H1, H2, K0):
        # Note that under `TAIT_EDGE_STRANDS`, H3 (`(2,3),(5,6),(1,7)`) and H1 (`(1,7),(8,9),(0,11)`)
        # have nested intervals and commute for pure-cord `single_crossing_Fierz`, whereas H3 and H2/K0
        # share interleaving chords `(1,7)` vs `(4,10)` (`1 < 4 < 7 < 10`) and fail to commute (`O(1)`),
        # while `ruled_gg_V3` already fails to commute on `[H3, H1]` via 3-strand overlap at strand 8!
        v_h3h1 = hoef4.apply_word(w_h3 + w_h1, probe_vec)
        v_h1h3 = hoef4.apply_word(w_h1 + w_h3, probe_vec)
        noncomm_h3_h1 = max(abs(v_h3h1[i] - v_h1h3[i]) for i in range(hoef4.dim))
        face_words = (w_h3, w_h1, w_h2, w_k0)
        max_pair_noncomm = mp.mpf(0)
        for idx_a in range(len(face_words)):
            for idx_b in range(idx_a + 1, len(face_words)):
                va_b = hoef4.apply_word(face_words[idx_a] + face_words[idx_b], probe_vec)
                vb_a = hoef4.apply_word(face_words[idx_b] + face_words[idx_a], probe_vec)
                max_pair_noncomm = max(
                    max_pair_noncomm,
                    max(abs(va_b[i] - vb_a[i]) for i in range(hoef4.dim)),
                )

        # 4-cycle factorization checks:
        w_c0123 = u_map[(0, 1)] + u_map[(1, 2)] + u_map[(2, 3)] + u_map[(3, 0)]
        w_c0231 = u_map[(0, 2)] + u_map[(2, 3)] + u_map[(3, 1)] + u_map[(1, 0)]
        w_c0312 = u_map[(0, 3)] + u_map[(3, 1)] + u_map[(1, 2)] + u_map[(2, 0)]
        v_c0123 = hoef4.apply_word(w_c0123, probe_vec)
        v_c0231 = hoef4.apply_word(w_c0231, probe_vec)
        v_c0312 = hoef4.apply_word(w_c0312, probe_vec)
        v_h1h2 = hoef4.apply_word(w_h1 + w_h2, probe_vec)
        v_h2h3 = hoef4.apply_word(w_h2 + w_h3, probe_vec)
        res_4cyc = max(
            max(abs(v_c0123[i] - v_h3h1[i]) for i in range(hoef4.dim)),
            max(abs(v_c0231[i] - v_h1h2[i]) for i in range(hoef4.dim)),
            max(abs(v_c0312[i] - v_h2h3[i]) for i in range(hoef4.dim)),
        )
        stokes_k4_checks[hol_kind] = {
            "stokes_closure_linf_residual": fmt(res_stokes, dps=25),
            "four_cycle_factorization_linf_residual": fmt(res_4cyc, dps=25),
            "face_commutator_H3_H1_linf_norm": fmt(noncomm_h3_h1, dps=25),
            "max_face_pair_commutator_linf_norm": fmt(max_pair_noncomm, dps=25),
            "_res_max": max(res_stokes, res_4cyc),
            "_noncomm": max_pair_noncomm,
        }

    e0_tow = scales_raw["e0_tower"]
    e_osc = scales_raw["e_osc"]
    e_kap2 = scales_raw["e_kappa2"]
    e_plk = scales_raw["e_planck"]
    neg_half = -mp.mpf(1) / mp.mpf(2)

    edge_maps_by_a: dict[int, dict[tuple[int, int], tuple[int, int]]] = {
        2: {(0, 1): (2, 3)},
        3: {(0, 1): (2, 3), (1, 2): (5, 6), (0, 2): (1, 7)},
        4: dict(g1b.TAIT_EDGE_STRANDS),
    }

    per_a_curvature_norms = {}
    models_out: dict[str, dict] = {}
    model_names = (
        "M2_2body_only",
        "M3a_triangles_only_pos",
        "M3a_tri_plus_4cyc_pos",
        "M3a_tri_plus_4cyc_neg",
        "Stokes_oriented_H_pos",
        "Stokes_oriented_H_neg",
        "Stokes_quad_raw_unsubtracted",
        "Stokes_quad_edge_subtracted",
        "GG_V3_2body_pos",
        "GG_V3_2body_neg",
        "GG_V3_plaquette_pos",
        "GG_V3_plaquette_neg",
    )
    for m_nm in model_names:
        models_out[m_nm] = {"per_A": {}}

    max_eig_res = mp.mpf(0)
    for a_nuc in (2, 3, 4):
        print(f"  [sec_c] building operators for A={a_nuc}...", file=sys.stderr, flush=True)
        hoef = hoef_by_a[a_nuc]
        dim = hoef.dim
        fac = hoef.fac_idx
        zero = mp.mpf(0)
        h_g2 = build_h_g2_fast(hoef)
        ed_map = edge_maps_by_a[a_nuc]

        # Build M2 (Tait-matched 2-body Fierz), edge holonomies U_{ab} (Fierz) and U^{(V3)}_{ab} (ruled V^3):
        v_m2 = [[zero] * dim for _ in range(dim)]
        u_fierz_fx: dict[tuple[int, int], list[list[int]]] = {}
        u_v3_fx: dict[tuple[int, int], list[list[int]]] = {}
        edge_quad_sum = [[zero] * dim for _ in range(dim)]
        v3_2body_raw = [[zero] * dim for _ in range(dim)]
        edge_fro2_sum = zero
        edge_vac2_sum = zero

        for (ea, eb), (sl, sr) in sorted(ed_map.items()):
            wf = g1b.transport_crossing_word(sl, sr)
            wf_inv = inv_braid_word(wf)
            m_uf = fast_dense_from_word_fx(hoef, wf)
            m_uf_inv = fast_dense_from_word_fx(hoef, wf_inv)
            u_fierz_fx[(ea, eb)] = to_fx_mat(m_uf)
            u_fierz_fx[(eb, ea)] = to_fx_mat(m_uf_inv)
            g1b.add_scaled_inplace(v_m2, sym_centered_from_dense(m_uf, fac), mp.mpf(1))
            eq_mat, ef2, ev2 = dense_fro2_vac2_and_gram(m_uf, fac, neg_half, need_gram=True)
            edge_fro2_sum += ef2
            edge_vac2_sum += ev2
            g1b.add_scaled_inplace(edge_quad_sum, eq_mat, mp.mpf(1))

            wv = transport_v3_bond_word(sl, sr, over=True)
            wv_inv = inv_braid_word(wv)
            m_uv = fast_dense_from_word_fx(hoef, wv)
            m_uv_inv = fast_dense_from_word_fx(hoef, wv_inv)
            u_v3_fx[(ea, eb)] = to_fx_mat(m_uv)
            u_v3_fx[(eb, ea)] = to_fx_mat(m_uv_inv)
            g1b.add_scaled_inplace(v3_2body_raw, sym_centered_from_dense(m_uv, fac), mp.mpf(1))

        print(f"    [sec_c] A={a_nuc} edges built; building triangles/4-cycles...", file=sys.stderr, flush=True)
        # Triangular & 4-cycle operators:
        plaq_3_only = [[zero] * dim for _ in range(dim)]
        plaq_4_only = [[zero] * dim for _ in range(dim)]
        stokes_ori_sum = [[zero] * dim for _ in range(dim)]
        stokes_quad_sum = [[zero] * dim for _ in range(dim)]
        v3_plaq_raw = [[zero] * dim for _ in range(dim)]
        tri_fro2_sum = zero
        tri_vac2_sum = zero
        v3_tri_fro2_sum = zero
        v3_tri_vac2_sum = zero

        for ai, bi, ci in itertools.combinations(range(a_nuc), 3):
            w_tri_gap1b = (
                g1b.transport_crossing_word(3 * ai + 2, 3 * bi)
                + g1b.transport_crossing_word(3 * bi + 2, 3 * ci)
                + g1b.transport_crossing_word(3 * ai, 3 * ci + 2)
            )
            g1b.add_scaled_inplace(plaq_3_only, fast_sym_centered_from_word_fx(hoef, w_tri_gap1b), mp.mpf(1))

            habc_fx = fx_matmul(fx_matmul(u_fierz_fx[(ai, bi)], u_fierz_fx[(bi, ci)]), u_fierz_fx[(ci, ai)])
            m_habc = from_fx_mat(habc_fx)
            g1b.add_scaled_inplace(stokes_ori_sum, sym_centered_from_dense(m_habc, fac), mp.mpf(1))
            tq_mat, tf2, tv2 = dense_fro2_vac2_and_gram(m_habc, fac, neg_half, need_gram=True)
            tri_fro2_sum += tf2
            tri_vac2_sum += tv2
            g1b.add_scaled_inplace(stokes_quad_sum, tq_mat, mp.mpf(1))

            habc_v3_fx = fx_matmul(fx_matmul(u_v3_fx[(ai, bi)], u_v3_fx[(bi, ci)]), u_v3_fx[(ci, ai)])
            m_habc_v3 = from_fx_mat(habc_v3_fx)
            g1b.add_scaled_inplace(v3_plaq_raw, sym_centered_from_dense(m_habc_v3, fac), mp.mpf(1))
            _, vtf2, vtv2 = dense_fro2_vac2_and_gram(m_habc_v3, fac, neg_half, need_gram=False)
            v3_tri_fro2_sum += vtf2
            v3_tri_vac2_sum += vtv2

        if a_nuc == 4:
            for v0, v1, v2, v3 in g1b.K4_UNORIENTED_4CYCLES:
                w_ring4 = (
                    g1b.transport_crossing_word(3 * v0 + 2, 3 * v1)
                    + g1b.transport_crossing_word(3 * v1 + 2, 3 * v2)
                    + g1b.transport_crossing_word(3 * v2 + 2, 3 * v3)
                    + g1b.transport_crossing_word(3 * v3 + 2, 3 * v0)
                )
                g1b.add_scaled_inplace(plaq_4_only, fast_sym_centered_from_word_fx(hoef, w_ring4), mp.mpf(1))

                cyc_v3_fx = fx_matmul(
                    fx_matmul(u_v3_fx[(v0, v1)], u_v3_fx[(v1, v2)]),
                    fx_matmul(u_v3_fx[(v2, v3)], u_v3_fx[(v3, v0)]),
                )
                g1b.add_scaled_inplace(v3_plaq_raw, sym_centered_from_dense(from_fx_mat(cyc_v3_fx), fac), mp.mpf(1))
        print(f"    [sec_c] A={a_nuc} operators ready; solving 12 eigenmodels...", file=sys.stderr, flush=True)

        per_a_curvature_norms[f"A={a_nuc}"] = {
            "specht_dim": dim,
            "edge_omega1_fro2_sum": fmt(edge_fro2_sum, dps=40),
            "edge_omega1_vac2_sum": fmt(edge_vac2_sum, dps=40),
            "triangle_omega2_fro2_sum": fmt(tri_fro2_sum, dps=40),
            "triangle_omega2_vac2_sum": fmt(tri_vac2_sum, dps=40),
            "v3_triangle_omega2_fro2_sum": fmt(v3_tri_fro2_sum, dps=40),
            "v3_triangle_omega2_vac2_sum": fmt(v3_tri_vac2_sum, dps=40),
        }

        mult_edge = mp.mpf(a_nuc - 2)
        v_candidates = {
            "M2_2body_only": v_m2,
            "M3a_triangles_only_pos": [
                [v_m2[r][c] + plaq_3_only[r][c] for c in range(dim)] for r in range(dim)
            ],
            "M3a_tri_plus_4cyc_pos": [
                [v_m2[r][c] + plaq_3_only[r][c] + plaq_4_only[r][c] for c in range(dim)]
                for r in range(dim)
            ],
            "M3a_tri_plus_4cyc_neg": [
                [v_m2[r][c] - plaq_3_only[r][c] - plaq_4_only[r][c] for c in range(dim)]
                for r in range(dim)
            ],
            "Stokes_oriented_H_pos": [
                [v_m2[r][c] + stokes_ori_sum[r][c] for c in range(dim)] for r in range(dim)
            ],
            "Stokes_oriented_H_neg": [
                [v_m2[r][c] - stokes_ori_sum[r][c] for c in range(dim)] for r in range(dim)
            ],
            "Stokes_quad_raw_unsubtracted": [
                [v_m2[r][c] + stokes_quad_sum[r][c] for c in range(dim)] for r in range(dim)
            ],
            "Stokes_quad_edge_subtracted": [
                [
                    v_m2[r][c] + stokes_quad_sum[r][c] - mult_edge * edge_quad_sum[r][c]
                    for c in range(dim)
                ]
                for r in range(dim)
            ],
            "GG_V3_2body_pos": v3_2body_raw,
            "GG_V3_2body_neg": [[-v3_2body_raw[r][c] for c in range(dim)] for r in range(dim)],
            "GG_V3_plaquette_pos": [
                [v3_2body_raw[r][c] + v3_plaq_raw[r][c] for c in range(dim)]
                for r in range(dim)
            ],
            "GG_V3_plaquette_neg": [
                [-v3_2body_raw[r][c] - v3_plaq_raw[r][c] for c in range(dim)]
                for r in range(dim)
            ],
        }

        ame_ref = AME2020_MEV["2H"] if a_nuc == 2 else (AME2020_MEV["3H"] if a_nuc == 3 else AME2020_MEV["4He"])
        for m_nm, v_mat in v_candidates.items():
            if a_nuc == 4:
                print(f"      [sec_c] A=4 solving {m_nm}...", file=sys.stderr, flush=True)
            htot = [[h_g2[r][c] + v_mat[r][c] for c in range(dim)] for r in range(dim)]
            eig, _, eig_res = g1b.lowest_eigenpair_sym(htot, fac, perturbed_start=True)
            max_eig_res = max(max_eig_res, eig_res)
            abs_e = abs(eig) if eig < zero else zero
            b_eosc = abs_e * e_osc
            b_etow = abs_e * e0_tow
            b_ekap = abs_e * e_kap2
            b_eplk = abs_e * e_plk
            models_out[m_nm]["per_A"][f"A={a_nuc}"] = {
                "ground_eig": fmt(eig, dps=OUT_DPS),
                "abs_E_minus": fmt(abs_e, dps=OUT_DPS),
                "eig_residual": fmt(eig_res, dps=20),
                "B_E_osc_MeV": fmt(b_eosc, dps=OUT_DPS),
                "B_E0_tower_MeV": fmt(b_etow, dps=OUT_DPS),
                "B_E_kappa2_MeV": fmt(b_ekap, dps=OUT_DPS),
                "B_E_Planck_MeV": fmt(b_eplk, dps=OUT_DPS),
                "err_vs_AME_in_E_osc_pct": fmt((b_eosc / ame_ref - mp.mpf(1)) * mp.mpf(100), dps=15),
                "err_vs_AME_in_E0_tower_pct": fmt((b_etow / ame_ref - mp.mpf(1)) * mp.mpf(100), dps=15),
                "err_vs_AME_in_E_kappa2_pct": fmt((b_ekap / ame_ref - mp.mpf(1)) * mp.mpf(100), dps=15),
                "err_vs_AME_in_E_Planck_pct": fmt((b_eplk / ame_ref - mp.mpf(1)) * mp.mpf(100), dps=15),
            }

    return {
        "k4_nonabelian_stokes_checks": {
            k: {
                "stokes_closure_linf_residual": v["stokes_closure_linf_residual"],
                "four_cycle_factorization_linf_residual": v["four_cycle_factorization_linf_residual"],
                "face_commutator_H3_H1_linf_norm": v["face_commutator_H3_H1_linf_norm"],
                "max_face_pair_commutator_linf_norm": v["max_face_pair_commutator_linf_norm"],
            }
            for k, v in stokes_k4_checks.items()
        },
        "max_stokes_and_4cycle_residual": max(
            v["_res_max"] for v in stokes_k4_checks.values()
        ),
        "min_k4_face_noncommutativity": min(
            v["_noncomm"] for v in stokes_k4_checks.values()
        ),
        "per_A_curvature_norms": per_a_curvature_norms,
        "models": models_out,
        "max_eigenpair_residual": max_eig_res,
    }


# ---------------------------------------------------------------------------
# Section D: Two-Row Specht Evaluation + Clarabel 320-Bit Quotient LP Shadow Prices
# ---------------------------------------------------------------------------
def enumerate_two_row_syts(n: int, r: int) -> list[tuple[int, ...]]:
    """Enumerate two-row SYTs of shape `(n - r, r)` as row-indicator tuples in `{0, 1}^n`."""
    out: list[tuple[int, ...]] = []
    cur: list[int] = []

    def rec(pos: int, c0: int, c1: int) -> None:
        if pos == n:
            out.append(tuple(cur))
            return
        if c0 < n - r:
            cur.append(0)
            rec(pos + 1, c0 + 1, c1)
            cur.pop()
        if c1 < r and c1 < c0:
            cur.append(1)
            rec(pos + 1, c0, c1 + 1)
            cur.pop()

    rec(0, 0, 0)
    return out


class TwoRowSpechtEvaluator:
    """Exact 380-bit fixed-point Young orthogonal-seminormal evaluator for all two-row irreps
    `(n - r, r)` of `H_n(q_0)` (`0 <= 2r <= n`), returning the per-irrep Wedderburn trace
    contributions `c_r(W) = y_{(n-r, r)}(q_0) * chi_{(n-r, r)}(W)` whose sum is `tr_M(W)`."""

    SPECHT_FX_BITS = 380
    SPECHT_FX_ONE = 1 << 380
    SPECHT_FX_HALF = 1 << 379

    def __init__(self, n: int, q0: mp.mpf) -> None:
        self.n = n
        self.q = q0
        self.one = mp.mpf(1)
        self.q_inv = self.one / q0
        self.neg_q_inv = -self.q_inv
        self.h = q0 - self.q_inv
        self.q2_int = q0 + self.q_inv
        fb = self.SPECHT_FX_BITS

        def to_fx(val: mp.mpf) -> int:
            return int(mp.nint(mp.ldexp(val, fb)))

        f_pos = [mp.mpf(0)] * (n + 1)
        f_neg = [mp.mpf(0)] * (n + 1)
        off_mag = [mp.mpf(0)] * (n + 1)
        for d in range(2, n + 1):
            q_pos_2d = q0 ** (2 * d)
            q_neg_2d = q0 ** (-2 * d)
            f_pos[d] = self.h / (self.one - q_neg_2d)
            f_neg[d] = self.h / (self.one - q_pos_2d)
            qd = (q0 ** d - self.q_inv ** d) / self.h
            off_mag[d] = mp.sqrt(self.one - self.one / (qd * qd))

        self.blocks = []
        denom_y = self.q2_int ** n
        for r in range(n // 2 + 1):
            syts = enumerate_two_row_syts(n, r)
            dim = len(syts)
            idx_map = {s: idx for idx, s in enumerate(syts)}
            m_int = n - 2 * r + 1
            q_m = (q0 ** m_int - self.q_inv ** m_int) / self.h
            y_lam = q_m / denom_y

            contents = []
            for s in syts:
                c0 = 0
                c1 = 0
                ct = []
                for row_id in s:
                    if row_id == 0:
                        ct.append(c0)
                        c0 += 1
                    else:
                        ct.append(c1 - 1)
                        c1 += 1
                contents.append(ct)

            gens_pos_fx = []
            gens_inv_fx = []
            for g in range(n - 1):
                diag_pos = []
                diag_inv = []
                pairs_pos = []
                pairs_inv = []
                visited = [False] * dim
                for i in range(dim):
                    if visited[i]:
                        continue
                    d = contents[i][g + 1] - contents[i][g]
                    if d == 1:
                        visited[i] = True
                        diag_pos.append((i, to_fx(q0)))
                        diag_inv.append((i, to_fx(q0 - self.h)))
                    elif d == -1:
                        visited[i] = True
                        diag_pos.append((i, to_fx(self.neg_q_inv)))
                        diag_inv.append((i, to_fx(self.neg_q_inv - self.h)))
                    else:
                        swapped = list(syts[i])
                        swapped[g], swapped[g + 1] = swapped[g + 1], swapped[g]
                        j = idx_map[tuple(swapped)]
                        visited[i] = True
                        visited[j] = True
                        ad = abs(d)
                        c_ii, c_jj = (f_pos[ad], f_neg[ad]) if d > 0 else (f_neg[ad], f_pos[ad])
                        cij_fx = to_fx(off_mag[ad])
                        pairs_pos.append((i, j, to_fx(c_ii), to_fx(c_jj), cij_fx))
                        pairs_inv.append((i, j, to_fx(c_ii - self.h), to_fx(c_jj - self.h), cij_fx))
                gens_pos_fx.append((diag_pos, pairs_pos))
                gens_inv_fx.append((diag_inv, pairs_inv))
            self.blocks.append(((n - r, r), dim, y_lam, gens_pos_fx, gens_inv_fx))

    def channel_contributions(self, word: list[tuple[int, bool]]) -> tuple[mp.mpf, list[dict]]:
        """Return `(tr_M(W), [{"shape": [n-r, r], "dim": dim, "y_lambda": y, "chi": chi, "c_r": y*chi}, ...])`."""
        fb = self.SPECHT_FX_BITS
        fh = self.SPECHT_FX_HALF
        fone = self.SPECHT_FX_ONE
        tr_total = mp.mpf(0)
        channels = []
        for shape, dim, y_lam, gens_pos_fx, gens_inv_fx in self.blocks:
            mat_rows = [[fone if r == c else 0 for c in range(dim)] for r in range(dim)]
            for g, is_inv in word:
                diag_list, pair_list = gens_inv_fx[g] if is_inv else gens_pos_fx[g]
                for idx, c_fx in diag_list:
                    row_idx = mat_rows[idx]
                    mat_rows[idx] = [(c_fx * x + fh) >> fb for x in row_idx]
                for i, j, cii_fx, cjj_fx, cij_fx in pair_list:
                    ri = mat_rows[i]
                    rj = mat_rows[j]
                    mat_rows[i] = [(cii_fx * xi + cij_fx * xj + fh) >> fb for xi, xj in zip(ri, rj)]
                    mat_rows[j] = [(cij_fx * xi + cjj_fx * xj + fh) >> fb for xi, xj in zip(ri, rj)]
            tr_fx = sum(mat_rows[k][k] for k in range(dim))
            chi_val = mp.ldexp(mp.mpf(tr_fx), -fb)
            c_r = y_lam * chi_val
            tr_total += c_r
            channels.append(
                {
                    "shape": list(shape),
                    "dim": dim,
                    "y_lambda": y_lam,
                    "chi": chi_val,
                    "c_r": c_r,
                }
            )
        return tr_total, channels


def evaluate_section_d_gg_census_and_quotient_lp(
    q0: mp.mpf, scales_raw: dict
) -> dict:
    gg_cli = find_gg_cli()
    e0_tow = scales_raw["e0_tower"]
    e_osc = scales_raw["e_osc"]

    # 1. Invoke `qou-gg-cli` for exact 340-bit MPFR `light-nuclei` and `#10019` `flavoured` H_4 census:
    proc_ln = subprocess.run(
        [
            str(gg_cli),
            "--prec-bits",
            "340",
            "--dps",
            str(OUT_DPS),
            "--section",
            "light-nuclei",
        ],
        check=True,
        capture_output=True,
        text=True,
    )
    ln_payload = json.loads(proc_ln.stdout)
    ln_rows = ln_payload["light_nuclei_t3_rows"]

    proc_h4 = subprocess.run(
        [
            str(gg_cli),
            "--prec-bits",
            "340",
            "--dps",
            str(OUT_DPS),
            "--section",
            "flavoured",
            "--flavoured-max-vertices",
            "6",
        ],
        check=True,
        capture_output=True,
        text=True,
    )
    h4_payload = json.loads(proc_h4.stdout)["h4_flavoured_census"]

    # Cross-check q0 agreement between Python `q_at(95)` and Rust `Q0Params::proton_pinned(340)`:
    q0_rust = mp.mpf(ln_payload["q0_summary"]["q0"])
    q0_cross_err = abs(q0 - q0_rust)

    # 2. Build Quotient Wedderburn LPs across A = 2, 3, 4 (`n = 6, 9, 12`) free and K_A-bonded bare V^3 words,
    #    solve via `qou-gg-cli --lp-batch --prec-bits 340 --dps 85`, and cross-verify against Lean theorem
    #    `quotient_wedderburn_lp_shadow_price_duality` (`y_0^{*,quot} = min_r |c_r(W)|`)!
    w_k4_tait_v3 = assemble_tait_k4_v3_braid_word(over=True)

    lp_word_specs = [
        ("A2_free_vv", 2, assemble_bare_v3_atom_braid_word(2, [], over=True), None),
        ("A2_2H_K2_vv", 2, assemble_bare_v3_atom_braid_word(2, [(0, 1)], over=True), "A2_free_vv"),
        ("A3_free_vvv", 3, assemble_bare_v3_atom_braid_word(3, [], over=True), None),
        (
            "A3_3H_K3_over_vvv",
            3,
            assemble_bare_v3_atom_braid_word(3, [(0, 1), (1, 2), (0, 2)], over=True),
            "A3_free_vvv",
        ),
        ("A4_free_vvvv", 4, assemble_bare_v3_atom_braid_word(4, [], over=True), None),
        (
            "A4_4He_K4_DDa_over_vvvv",
            4,
            assemble_bare_v3_atom_braid_word(
                4, [(0, 2), (1, 3), (0, 1), (2, 3), (1, 2), (0, 3)], over=True
            ),
            "A4_free_vvvv",
        ),
        ("A4_4He_K4_Tait_over_vvvv", 4, w_k4_tait_v3, "A4_free_vvvv"),
    ]

    eval_by_n = {n_s: TwoRowSpechtEvaluator(n_s, q0) for n_s in (6, 9, 12)}
    lp_items = []
    analytic_by_id = {}
    for spec_id, a_nuc, w_braid, free_ref_id in lp_word_specs:
        n_s = 3 * a_nuc
        tr_m, chans = eval_by_n[n_s].channel_contributions(w_braid)
        d_ch = len(chans)
        t_abs = [abs(ch["c_r"]) for ch in chans]
        min_idx = min(range(d_ch), key=lambda idx: t_abs[idx])
        t_strs = [fmt(val, dps=OUT_DPS) for val in t_abs]
        g_diag_strs = [
            [fmt(t_abs[r], dps=OUT_DPS) if r == c else "0" for c in range(d_ch)]
            for r in range(d_ch)
        ]
        n_target_str = fmt(abs(tr_m), dps=OUT_DPS)
        lp_items.append(
            {
                "id": spec_id,
                "n_target": n_target_str,
                "t": t_strs,
                "G": g_diag_strs,
                "m_bound": "1000000",
            }
        )
        analytic_by_id[spec_id] = {
            "A": a_nuc,
            "n_strands": n_s,
            "free_ref_id": free_ref_id,
            "tr_m": tr_m,
            "channels": chans,
            "min_idx": min_idx,
            "min_shape": chans[min_idx]["shape"],
            "y0_analytic_min": t_abs[min_idx],
            "obj_analytic": abs(tr_m) * t_abs[min_idx],
        }

    req_json = json.dumps(
        {"prec_bits": 340, "out_dps": OUT_DPS, "items": lp_items}, default=_mpf_strict_json_default)
    proc_lp = subprocess.run(
        [str(gg_cli), "--lp-batch", "--prec-bits", "340", "--dps", str(OUT_DPS)],
        input=req_json,
        check=True,
        capture_output=True,
        text=True,
    )
    lp_resp = json.loads(proc_lp.stdout)

    # Cross-check tr_M against Rust `light-nuclei` rows (`< 10^-80`):
    rust_tr_lookup = {}
    for row in ln_rows:
        if row["nucleon_cell"] == "bare_gg_V3":
            rust_tr_lookup[(row["a"], row["route"], row["transport_variant"])] = (
                mp.mpf(row["tr_free"]),
                mp.mpf(row["tr_bound"]),
            )
    max_tr_cross_err = max(
        abs(analytic_by_id["A2_free_vv"]["tr_m"] - rust_tr_lookup[(2, "K2 single bond (0,1)", "-")][0]),
        abs(analytic_by_id["A2_2H_K2_vv"]["tr_m"] - rust_tr_lookup[(2, "K2 single bond (0,1)", "-")][1]),
        abs(
            analytic_by_id["A3_3H_K3_over_vvv"]["tr_m"]
            - rust_tr_lookup[(3, "K3 all-pairs [(0,1),(1,2),(0,2)]", "over")][1]
        ),
        abs(
            analytic_by_id["A4_4He_K4_DDa_over_vvvv"]["tr_m"]
            - rust_tr_lookup[(4, "K4 D+D pairing a", "over")][1]
        ),
        abs(
            analytic_by_id["A4_4He_K4_Tait_over_vvvv"]["tr_m"]
            - rust_tr_lookup[(4, "K4 Tait 3-edge-coloured quark-disjoint", "over")][1]
        ),
    )

    lp_certified_rows = []
    y0_by_id: dict[str, mp.mpf] = {}
    max_y0_lp_err = mp.mpf(0)
    max_kkt_res = mp.mpf(0)
    all_lp_feasible = True

    for res_item in lp_resp["results"]:
        sid = res_item["id"]
        ana = analytic_by_id[sid]
        if not res_item["feasible"]:
            all_lp_feasible = False
        y0_clarabel = mp.mpf(res_item["y0_star_str"])
        primal_obj = mp.mpf(res_item["primal_obj_str"])
        kkt_p = mp.mpf(res_item["kkt_primal_residual_str"])
        kkt_d = mp.mpf(res_item["kkt_dual_residual_str"])
        y0_err = abs(y0_clarabel - ana["y0_analytic_min"])
        obj_err = abs(primal_obj - ana["obj_analytic"])
        max_y0_lp_err = max(max_y0_lp_err, y0_err, obj_err)
        max_kkt_res = max(max_kkt_res, kkt_p, kkt_d)
        y0_by_id[sid] = y0_clarabel

        row_dict = {
            "id": sid,
            "A": ana["A"],
            "n_strands": ana["n_strands"],
            "n_two_row_channels": len(ana["channels"]),
            "feasible": bool(res_item["feasible"]),
            "status": res_item["status"],
            "tr_M": fmt(ana["tr_m"], dps=OUT_DPS),
            "dominant_min_channel_shape": ana["min_shape"],
            "y0_star_quotient_clarabel": res_item["y0_star_str"],
            "y0_star_analytic_min": fmt(ana["y0_analytic_min"], dps=OUT_DPS),
            "abs_diff_y0_vs_lean_theorem": fmt(y0_err, dps=20),
            "primal_obj_clarabel": res_item["primal_obj_str"],
            "duality_gap_clarabel": res_item["duality_gap_str"],
            "kkt_primal_residual": res_item["kkt_primal_residual_str"],
            "kkt_dual_residual": res_item["kkt_dual_residual_str"],
            # Declares which partition weight the `y_lambda` column holds
            # (y_lambda_conflation_audit check D): the weight this file builds
            # in `TwoRowSpechtEvaluator`, y_(n-r,r) = [n-2r+1]_q / [2]_q^n.
            "weight_family": "markov_two_row_qint_over_q2int_pow_n",
            "weight_formula": "y_(n-r,r)(q0) = [n-2r+1]_q / [2]_q^n, [m]_q = (q^m - q^-m)/(q - q^-1), [2]_q = q + q^-1",
            "two_row_channels": [
                {
                    "shape": ch["shape"],
                    "dim": ch["dim"],
                    "y_lambda": fmt(ch["y_lambda"], dps=45),
                    "chi": fmt(ch["chi"], dps=45),
                    "c_r": fmt(ch["c_r"], dps=45),
                }
                for ch in ana["channels"]
            ],
        }
        if ana["free_ref_id"] is not None:
            tr_free_ref = analytic_by_id[ana["free_ref_id"]]["tr_m"]
            y0_free_ref = y0_by_id[ana["free_ref_id"]]
            r_tr = ana["tr_m"] / tr_free_ref
            r_y0 = y0_clarabel / y0_free_ref
            row_dict["trace_ratio_bound_over_free"] = fmt(r_tr, dps=OUT_DPS)
            row_dict["shadow_price_ratio_y0_bound_over_free"] = fmt(r_y0, dps=OUT_DPS)
            row_dict["B_trace_E0_tower_MeV"] = fmt(-e0_tow * mp.ln(r_tr), dps=OUT_DPS)
            row_dict["B_trace_E_osc_MeV"] = fmt(-e_osc * mp.ln(r_tr), dps=OUT_DPS)
            row_dict["B_shadow_y0_E0_tower_MeV"] = fmt(-e0_tow * mp.ln(r_y0), dps=OUT_DPS)
            row_dict["B_shadow_y0_E_osc_MeV"] = fmt(-e_osc * mp.ln(r_y0), dps=OUT_DPS)
        lp_certified_rows.append(row_dict)

    # Extract concise summary of Rust `light-nuclei` rows & `#10019` 4-strand flavoured H_4 census:
    b_max_h4_mev = mp.mpf(h4_payload["b_tower_max_mev"])
    b_min_h4_mev = mp.mpf(h4_payload["b_tower_min_mev"])

    return {
        "q0_python_vs_rust_mpfr_diff": q0_cross_err,
        "tr_M_python_vs_rust_mpfr_max_diff": max_tr_cross_err,
        "all_lp_solves_feasible": all_lp_feasible,
        "max_y0_clarabel_vs_lean_min_diff": max_y0_lp_err,
        "max_clarabel_kkt_residual": max_kkt_res,
        "quotient_wedderburn_lp_rows": lp_certified_rows,
        "light_nuclei_t3_bare_and_typed_summary": [
            {
                "nuclide": r["nuclide"],
                "A": r["a"],
                "nucleon_cell": r["nucleon_cell"],
                "route": r["route"],
                "transport_variant": r["transport_variant"],
                "n_bonds": r["n_bonds"],
                "ratio": r["ratio"],
                "reading3_m1_to_3a": r["reading3_m1_to_3a"],
                "reading3_m3_to_3a": r["reading3_m3_to_3a"],
                "b_tower_mev": r["b_tower_mev"],
                "err_vs_ame_tower_pct": r["err_vs_ame_tower_pct"],
            }
            for r in ln_rows
        ],
        "h4_flavoured_4strand_census_summary": {
            "max_vertices": h4_payload["max_vertices"],
            "n_candidates_h4": h4_payload["n_candidates_h4"],
            "n_passing_nucleon_words": h4_payload["n_passing_nucleon_words"],
            "n_ordered_pairs_h8": h4_payload["n_ordered_pairs_h8"],
            "n_total_h8_evaluations": h4_payload["n_total_h8_evaluations"],
            "n_passing_h8_atoms": h4_payload["n_passing_h8_atoms"],
            "n_passing_v3_cubed_atoms": h4_payload["n_passing_v3_cubed_atoms"],
            "n_bound": h4_payload["n_bound"],
            "n_unbound": h4_payload["n_unbound"],
            "b_tower_min_mev": h4_payload["b_tower_min_mev"],
            "b_tower_max_mev": h4_payload["b_tower_max_mev"],
            "deuteron_8strand_max_B_in_E_osc_MeV": fmt(
                b_max_h4_mev * (e_osc / e0_tow), dps=OUT_DPS
            ),
            "deuteron_8strand_min_B_in_E_osc_MeV": fmt(
                b_min_h4_mev * (e_osc / e0_tow), dps=OUT_DPS
            ),
        },
        "_b_max_h4_mev": b_max_h4_mev,
    }


def main() -> int:
    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        wb = WitnessBuilder(
            "nuclear-binding-triangulation-stokes-probe",
            engine="mpmath+snappy+qou-clarabel-mpfr",
            output_dir=Path(__file__).resolve().parent,
        )
        wb.set_audit_only(
            "docs/audits/2026-11-28-nuclear-binding-bvol-triangulation-stokes.md"
        )
        wb.set_description(
            "85-dps proton-pinned diagnostic & falsification battery for Scorecard Bean `qou-bvol` "
            "(`NO FITTING EXCEPT CAL-1/2/3`, `free_parameters = 0`): (A) exact dilogarithm / "
            "`q`-Planck vs Compton tower scale bridge (`E_osc / E_0^tower = hbar_q^-1 - hbar_q` "
            "and `q -> 1` `B_A/m_p` finiteness law); (B) SnapPy high-precision canonical quantum "
            "triangulation volume defect `Delta Vol_A = Vol(L_bound) - A * 8 G_Catalan` across "
            "`A = 1..4` trees and `K_3, K_4` cycles; (C) 462D Hoefsmit `S^{[A,A,A]}` non-abelian "
            "Yekutieli Stokes closure `H3 * H1 * H2 * K0 = I`, 2-triangle 4-cycle factorization, "
            "triangles-only vs triangles+4-cycles `M3a` ablation, edge-square-subtracted quadratic "
            "curvature, and ruled `gamma gamma` `V^3` Hoefsmit controls; and (D) 340-bit MPFR "
            "`Clarabel` two-row Quotient Wedderburn LP shadow prices `y_0^{*,quot}` and `#10019` "
            "4-strand flavoured `H_4(q_0)` census bounds."
        )

        print("[stage A] dilogarithm scale bridge...", file=sys.stderr, flush=True)
        sec_a = evaluate_section_a_scale_bridge(q0)
        print("[stage B] quantum triangulation volume defect...", file=sys.stderr, flush=True)
        sec_b = evaluate_section_b_triangulation_volume(sec_a["_raw"]["vol_b3"])
        print("[stage C] non-abelian Stokes & M3a ablation...", file=sys.stderr, flush=True)
        sec_c = evaluate_section_c_stokes_and_m3a_ablation(q0, sec_a["_raw"])
        print("[stage D] Quotient Wedderburn LP & H_4 census...", file=sys.stderr, flush=True)
        sec_d = evaluate_section_d_gg_census_and_quotient_lp(q0, sec_a["_raw"])
        print("[stage E] saving witness...", file=sys.stderr, flush=True)

        wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
        wb.add_parameter("q0_anchor", "proton (physical_proton; muon pin on hold per 2026-11-28 ruling)")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter(
            "lean_module",
            "folio/quantum-observable-universe/lean/QOU/Nuclear/DilogarithmSaddleOscillatorScaleAndStokesK4.lean",
        )

        wb.add_data(
            "ame2020_comparison_boundary_MeV",
            {k: fmt(v, dps=15) for k, v in AME2020_MEV.items()},
        )
        wb.add_data(
            "section_a_dilogarithm_scale_bridge",
            {k: v for k, v in sec_a.items() if not k.startswith("_")},
        )
        wb.add_data(
            "section_b_quantum_triangulation_volume_defect",
            {
                "snappy_version": sec_b["snappy_version"],
                "max_tree_delta_vol_abs": fmt(sec_b["max_tree_delta_vol_abs"], dps=30),
                "min_cycle_delta_vol": fmt(sec_b["min_cycle_delta_vol"], dps=30),
                "rows": sec_b["rows"],
            },
        )
        wb.add_data(
            "section_c_nonabelian_stokes_and_m3a_ablation",
            {
                "k4_nonabelian_stokes_checks": sec_c["k4_nonabelian_stokes_checks"],
                "per_A_curvature_norms": sec_c["per_A_curvature_norms"],
                "models": sec_c["models"],
            },
        )
        wb.add_data(
            "section_d_quotient_lp_and_h4_flavoured_census",
            {k: v for k, v in sec_d.items() if not k.startswith("_")},
        )

        # Assertions (every value passed as string to guarantee zero float64 touch):
        wb.add_assertion(
            "dilogarithm_oscillator_tower_planck_bridge_exact",
            fmt(sec_a["lean_identity_max_residual"], dps=20),
            "0",
            "1e-85",
            source="DilogarithmSaddleOscillatorScaleAndStokesK4.energyScale_osc_tower_planck_bridge",
        )
        wb.add_assertion(
            "semiclassical_q_to_1_E0_tower_over_mp_vanishes_linearly",
            fmt(sec_a["semiclassical_etower_suppression_k4_over_k1"], dps=20),
            "0.001",
            "0.0003",
            source="(q - 1)^-2 is unique power maintaining lim_{q->1} B(q)/m_p(q) in (0, inf)",
        )
        wb.add_assertion(
            "quantum_triangulation_tree_volume_defect_vanishes_identically",
            fmt(sec_b["max_tree_delta_vol_abs"], dps=20),
            "0",
            "1e-18",
            source="JSJ/connected-sum splitting of tree-bonded V^3 links (`1N`, `2H`, `P_3`, `P_4`; SnapPea ManifoldHP quad-double precision)",
        )
        wb.add_assertion(
            "quantum_triangulation_cycle_volume_defect_strictly_positive",
            "1" if sec_b["min_cycle_delta_vol"] > mp.mpf(40) else "0",
            "1",
            "0",
            source="Closed-cycle hyperbolic volume jump Delta Vol(K_3) = +41.391, Delta Vol(K_4^Tait) = +134.479",
        )
        wb.add_assertion(
            "k4_yekutieli_nonabelian_stokes_closure_and_4cycle_factorization_462D",
            fmt(sec_c["max_stokes_and_4cycle_residual"], dps=20),
            "0",
            "1e-78",
            source="DilogarithmSaddleOscillatorScaleAndStokesK4.k4_yekutieli_nonabelian_stokes_closure & 462D Hoefsmit S^{[4,4,4]}",
        )
        wb.add_assertion(
            "k4_face_holonomies_genuinely_noncommuting_on_S444",
            "1" if sec_c["min_k4_face_noncommutativity"] > mp.mpf("1e-4") else "0",
            "1",
            "0",
            source="max_{a!=b} || (H_a H_b - H_b H_a) v ||_inf > 1e-4 across K_4 face holonomies (H3, H1, H2, K0) on 462D S^{[4,4,4]}",
        )
        wb.add_assertion(
            "hoefsmit_lanczos_eigenpair_residuals_below_1e_minus_72",
            fmt(sec_c["max_eigenpair_residual"], dps=20),
            "0",
            "1e-72",
            source="85-dps Hoefsmit S^{[A,A,A]} Rayleigh/Lanczos eigenpair certification",
        )
        wb.add_assertion(
            "clarabel_340bit_quotient_lp_shadow_price_matches_lean_min_channel_theorem",
            fmt(
                max(
                    sec_d["q0_python_vs_rust_mpfr_diff"],
                    sec_d["tr_M_python_vs_rust_mpfr_max_diff"],
                    sec_d["max_y0_clarabel_vs_lean_min_diff"],
                    sec_d["max_clarabel_kkt_residual"],
                ),
                dps=20,
            ),
            "0",
            "1e-65",
            source="DilogarithmSaddleOscillatorScaleAndStokesK4.quotient_wedderburn_lp_shadow_price_duality & qou-clarabel 340-bit MPFR",
        )
        wb.add_assertion(
            "h4_flavoured_8strand_deuteron_bare_trace_bounded_below_7_keV",
            "1" if sec_d["_b_max_h4_mev"] < mp.mpf("0.007") else "0",
            "1",
            "0",
            source="PR #10019 4-strand flavoured H_4(q_0) 288-pair deuteron census (`max B_tower = 6.686 keV`)",
        )

        wb.add_caveat(
            "1. SCALE BRIDGE: `E_osc(q) / E_0^tower(q) = hbar_q^-1 - hbar_q = 9.9935977401` is an exact "
            "algebraic identity, and `(q - 1)^-2` is uniquely selected among `(q - 1)^-s` exponents by "
            "semiclassical `q -> 1` finiteness of `B_A(q) / m_p(q)`, but the `q_0^k` (`k in {0, 1, 2}`) "
            "metric factor separating `E_osc` (`42.248 MeV`), `E_{kappa_2} = q_0 E_osc` (`46.894 MeV`), "
            "and `E_Planck = q_0^2 E_osc` (`52.051 MeV`) remains unclosed without a first-principles "
            "wavefunction-normalization derivation. "
            "2. QUANTUM TRIANGULATION VOLUME DEFECT: `Delta Vol_A = Vol(L_bound) - A * 8 G_Catalan` "
            "vanishes identically (`|Delta Vol| <= 5.34e-28` at SnapPea ManifoldHP precision) on all "
            "tree-bonded `V^3` nuclei (`2H`, `P_3`, `P_4`) by JSJ/connected-sum splitting and jumps "
            "to `+41.391` (`K_3`) and `+96.994..+134.479` (`K_4`, `189` positively oriented tetrahedra "
            "on Tait `K_4`) on closed bond cycles, falsifying bare `m_e |Delta Vol_A|` as a "
            "zero-parameter `A = 2..4` binding replacement. "
            "3. NON-ABELIAN STOKES & M3a STATUS: While `H3 * H1 * H2 * K0 = I` and 2-triangle 4-cycle "
            "factorizations `C_{abcd} = H_f H_{f'}` hold identically on 462D `S^{[4,4,4]}` (`< 10^-95`), "
            "dropping explicit 4-cycles from `M3a` reduces `4He` in `E_osc` from `29.3291 MeV` (`+3.65%`) "
            "to `22.9953 MeV` (`-18.73%`), linear oriented `H_triangle` retains `+/-` sign ambiguity "
            "(`23.5089` vs `15.0964 MeV`), `(A - 2)` edge-subtracted quadratic curvature `-1/2 Omega_2^T Omega_2` "
            "gives `7.2167 MeV` (`A=3`) and `49.1897 MeV` (`A=4`), and replacing single-crossing Fierz `V2` "
            "with ruled `gamma gamma` `V^3` suppresses binding to the keV regime across Hoefsmit `S^{[A,A,A]}` "
            "(`0.205 keV` `2H`, `27.84 keV` `4He` even in `E_osc`), Convention-D `tr_M`, two-row Quotient LP "
            "shadow prices `y_0^{*,quot}` (where writhe-0 `V^3` pins the minimum channel at `A = 3, 4` to "
            "`(3A, 0)` with `y_0^*(bound)/y_0^*(free) = 1`, i.e., `0 MeV` identically), and `#10019` 4-strand "
            "`H_4(q_0)` (`max 6.686 keV` in `E_0^tower`). Therefore `ACCURACY.md` Table 3.2a `M3a` MUST "
            "remain `Selected` (`NO FITTING`)."
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
        print(f"witness -> {out_path}")
        for m_nm, m_body in sec_c["models"].items():
            b2 = m_body["per_A"]["A=2"]["B_E_osc_MeV"][:10]
            b3 = m_body["per_A"]["A=3"]["B_E_osc_MeV"][:10]
            b4 = m_body["per_A"]["A=4"]["B_E_osc_MeV"][:10]
            print(f"  {m_nm:<30} E_osc: 2H={b2}  A3={b3}  4He={b4} MeV")
        return 0


if __name__ == "__main__":
    raise SystemExit(main())
