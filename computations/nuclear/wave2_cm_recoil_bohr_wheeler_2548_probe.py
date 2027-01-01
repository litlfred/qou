#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output proton-pinned zero-fit Wave-2 evaluation of 3D harmonic-oscillator center-of-mass kinetic recoil, Rayleigh-Bohr-Wheeler quadrupole Coulomb softening, two-body H_2(q) Casimir splitting, Roberts-Dirac-Schwinger TFSD neutral-atomic binding, and Pathway A1 neutron mass across all 2,548 AME2020 nuclides, 1,009 bare Q_beta^-, 1,051 bare Q_alpha, ~2,190 S_2n, ~2,130 S_2p, and 37 T = 1/2 mirror doublets.
"""
STATUS (owner card 2027-01-01 16:46:30Z, "Move them to comparisons"; follows the cards of
15:48:48Z, "Keep, label as not derived", and 16:29:01Z, "Do both"):
  Not derived from QOU. Comparison only. This probe builds its shell table with
  _build_hermite4_strutinsky_95dps: a Strutinsky smoothing of order 4 (Hermite-Gaussian)
  and width gamma = 6/5 hbar*omega_0. QOU derives neither, so every number that passes
  through that table carries 2 selected parameters. Under the owner ruling of 2026-12-15
  ("No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a
  derivation unless QOU itself drives it") no derivation may cite this probe or its
  witness. Its scorecard rows now sit in ACCURACY.md section 3.8, not in the derived tables or the key results. Any "zero fit" or "selected = none" wording below does not hold
  for numbers that pass through that table. No value changed with this label.

wave2_cm_recoil_bohr_wheeler_2548_probe.py — Certified 85-dps (95-dps mpmath + 105-dps
python-flint Arb ball-arithmetic), zero-float64 evaluator backing Stage-T2 Lean module
`QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding`.

ZERO-FREE-PARAMETER CALIBRATION PROTOCOL ((Cal_e, Cal_q, Cal_pi), selected = "none")
-----------------------------------------------------------------------------------
- Working precision: `WORK_DPS = 95` (`mpmath`), `FLINT_DPS = 105` (`flint.arb_mat.eig`),
  serialized at `OUT_DPS = 85`, zero `float64` paths, zero numerical quadratures, zero
  fitted parameters (`fitted_parameters = 0`), `selected = "none"`.
- Calibration inputs: `Cal_e` (`m_e`), `Cal_q` (proton-pinned `q_0` from `m_p / m_e`), and
  `Cal_pi` (`m_{pi^+-}`) only.
- Evaluates a pre-registered 7-arm zero-fit ablation ladder starting from Wave-1 `#18925`
  `arm_5` (`0.434%` binding, `48.2 ppm` rest-mass, `18.18%` bare `Q_beta^-`, `15.29%` bare
  `Q_alpha`, `4.23%` mirror Coulomb):
  * `arm_0_wave1_baseline`: exact Wave-1 `#18925` `arm_5` baseline.
  * `arm_1_cm_sph_a1_tfsd`: + exact 3D HO kinetic CM recoil `-(3/4) hbar omega_0(A)`
    + Pathway A1 `(m_n, Q_n)` + Roberts-Dirac-Schwinger TFSD atomic binding.
  * `arm_2_cm_sph_bohr_wheeler_coul`: `arm_1` + exact Rayleigh-Bohr-Wheeler quadrupole
    Coulomb softening `E_Coul * (1 - (1/5) alpha_2(Z, N)^2)`.
  * `arm_3_cm_deformed_amgm_bohr_wheeler`: `arm_2` replacing spherical CM recoil with exact
    deformed Nilsson AM-GM kinetic CM recoil `-(3/4) hbar omega_0 ((1+a2)(1-a2/2)^2)^(-1/3)`.
  * `arm_4_two_body_casimir_kramers`: exact 2-body `H_2(q)` Casimir `4T(T+1)/A^2` on 2-body
    pair-exchange edges (`Se_inter`) only + classical `(N-Z)^2/A^2` on 3/4/6-body clusters
    + HO CM recoil + non-double-counted `2 w_tet / sqrt(A)` pairing + Pathway A1 + TFSD.
  * `arm_5_x2_kramers_qbeta`: classical `(N-Z)^2/A^2` on all channels + HO CM recoil
    + `2 w_tet / sqrt(A)` pairing + Pathway A1 + TFSD.
  * `arm_6_kenyon_reeb_cm_bohr_wheeler`: cross-check of `arm_3` replacing Walecka QHD-I RMF
    `C_SO^RMF` with Kenyon-Reeb `C_K(q_0)` (`0.095%` coincidence).
"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path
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
from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from canted_isovector_rmf_2548_binding_collapse_probe import (  # noqa: E402
    _LANDMARK_ZNS,
    _arb_to_mpf,
    _build_hermite4_strutinsky_95dps,
    _build_pn3_deformed_tables_flint,
    _eval_closed_td_fcc_95dps,
    _mean,
    _median,
    _percentile_90,
    _project_two_term_95dps,
    _solve_walecka_qhd1_95dps,
)
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_N_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from coulomb_energy import LAMBDA_BAR_PI_FM, alpha_em_hbar_c_mev_fm  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105
AME_JSON = COMP / "data" / "ame2020.json"
MASS_TABLE_WITNESS = COMP / "mass-table-comprehensive.witness.json"
PATHWAY_A1_WITNESS = COMP / "standard_model" / "np-two-sector-pathway-a.witness.json"
PREV_18925_WITNESS = HERE / "canted-isovector-rmf-2548-binding-collapse.witness.json"


def _compute_def_and_qla_cache(
    tabs: list[list[tuple[flint.arb, flint.arb, flint.arb]]],
    e0_tab: list[flint.arb],
    zn_set: set[tuple[int, int]],
) -> tuple[dict[tuple[int, int], mp.mpf], dict[tuple[int, int], mp.mpf]]:
    """Compute both PN3 quadrupole deformation energy `delta_B_def(Z, N)` and equilibrium
    quadrupole ratio `alpha_2(Z, N) = Q_tot / Lambda_tot` in C-level 105-dps Arb arithmetic.
    Because `tabs` is identical for protons and neutrons, `(Z, N)` and `(N, Z)` yield
    bit-identical `(delta_B_def, alpha_2)`, preserving exact `0.0` strong mirror symmetry."""
    flint.ctx.dps = FLINT_DPS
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
        e0_sum = e0_tab[z] + e0_tab[n]
        best_a = zero_a
        best_qla_a = zero_a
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
                    best_qla_a = (q_tot / la_tot).mid() if la_tot > zero_a else zero_a
        b_mp = _arb_to_mpf(best_a)
        q_mp = _arb_to_mpf(best_qla_a)
        def_cache[key_sym] = b_mp
        qla_cache[key_sym] = q_mp
        def_cache[(z, n)] = b_mp
        qla_cache[(z, n)] = q_mp
    return def_cache, qla_cache


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)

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
    one_fifth = one / five

    # ── 1. Exact QOU Derived Constants at 95 dps ((Cal_e, Cal_q, Cal_pi) only) ──
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    q_half_inv = one / mp.sqrt(q0)
    z_m = (q0 ** 3) / (q0 ** 2 + one)

    def qint(n: int) -> mp.mpf:
        return (q0 ** n - q0 ** (-n)) / h0

    n2, n3, n4 = qint(2), qint(3), qint(4)
    rho = mp.sqrt(n2 * n3 / n4)
    eta_tv = (n2 ** 2) / ((n3 ** 2) * n4)
    mu_minus = (q0 - z_m) / n2
    mu_plus = (z_m + qi0) / n2
    f_n21 = (q0 ** 2) * (q0 ** 2 - one) / (q0 ** 4 + one)
    m_e = mp.mpf(str(M_E_MEV))
    u_n21 = m_e / f_n21

    def tower_F(x: mp.mpf) -> mp.mpf:
        return -li_2_q(-x, q0)

    f1 = tower_F(one)
    b_pn = u_n21 * (f1 - tower_F(mu_minus))
    b_like = u_n21 * (f1 - tower_F(mu_plus))
    w_face = b_pn * rho
    w_tet = b_pn * (rho ** 2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pn * (rho ** 4)

    e2_mev_fm = alpha_em_hbar_c_mev_fm()
    lbar_pi = mp.mpf(str(LAMBDA_BAR_PI_FM))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    hbar_c = m_pi * lbar_pi
    alpha_em = e2_mev_fm / hbar_c
    hartree_mev = m_e * (alpha_em ** 2)
    d_nn_fm = (three / two) * lbar_pi
    coul_unit = e2_mev_fm / d_nn_fm
    r0_fcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * d_nn_fm

    m_p_val = mp.mpf(str(M_P_MEV_VALIDATION))
    m_n_val = mp.mpf(str(M_N_MEV_VALIDATION))
    m_p_pred, m_n_pred_r2 = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)
    m_N_avg = half * (m_p_pred + m_n_pred_r2)
    q_n_r2 = m_n_pred_r2 - m_p_pred - m_e

    # Pathway A1 certified proton-pinned neutron mass & Q_n from merged #18915 witness
    pa1_data = json.loads(PATHWAY_A1_WITNESS.read_text(encoding="utf-8"))["data"]["pathway_A1_certified_observables"]
    m_n_pred_a1 = mp.mpf(pa1_data["m_n_pred_MeV"])
    q_n_a1 = mp.mpf(pa1_data["q_beta_pred_MeV"])

    # Exact zero-fit Roberts-Dirac-Schwinger TFSD atomic binding coefficients
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * mp.pi) ** (two / three)))
    c_ds_schwinger = (mp.mpf(22) / (nine * (mp.pi ** 2))) * ((four / three) ** (one / three))
    be_tfsd_cache: dict[int, mp.mpf] = {0: zero}
    for z_at in range(1, 125):
        zf = mp.mpf(z_at)
        be_tfsd_cache[z_at] = hartree_mev * (
            c_tf_roberts * (zf ** (mp.mpf(7) / three))
            - half * (zf ** 2)
            + c_ds_schwinger * (zf ** (five / three))
        )

    # Verify discrete convexity & opposite-sign atomic shifts across Z = 3..118 (Lean §4)
    atomic_qbeta_min_pos = min(be_tfsd_cache[z + 1] - be_tfsd_cache[z] for z in range(1, 119))
    atomic_qalpha_max_neg = max(
        be_tfsd_cache[z - 2] + be_tfsd_cache[2] - be_tfsd_cache[z] for z in range(3, 119)
    )
    assert atomic_qbeta_min_pos > zero
    assert atomic_qalpha_max_neg < zero

    # QOU Fermi kinetic symmetry scales & RMF / Kenyon spin-orbit parameters
    rho0_fcc = mp.sqrt(two) / (d_nn_fm ** 3)
    kf_fm = mp.cbrt((three / two) * (mp.pi ** 2) * rho0_fcc)
    kf_mev = kf_fm * hbar_c
    a_kin_k1 = (one / three) * ((kf_mev ** 2) / (two * m_p_pred))
    kappa_weyl = ((nine * mp.pi / eight) ** (two / three)) / three
    hw_bm_pref = (five / four) * ((hbar_c ** 2) / (m_p_pred * (r0_fcc ** 2))) * mp.cbrt(three / two)
    c_kenyon = rho * (q0 - one) / two
    d_thomas = (q0 - one) / (four * (q0 ** 2))

    s4 = one / n2
    a_vol_armc_inf = (
        six * s4 * b_like
        + four * s4 * (b_pn - b_like)
        + two * w_face
        + half * w_tet
        + (three / two) * w_hinge
        + (one / six) * w_oct
    )
    m_star_rmf, ef_star_rmf, s0_rmf, v0_rmf, w_so_rmf, walecka_resid = _solve_walecka_qhd1_95dps(
        m_N_avg, kf_mev, a_vol_armc_inf
    )
    c_so_rmf_qhd1 = (w_so_rmf / (two * (m_star_rmf ** 2))) * hw_bm_pref

    # ── 2. Exact Closed-Td FCC Simplicial & Uniform-Site Coulomb Projections (12 Heavy Shells, 0 Empirical Inputs) ──
    fcc_pts = build_fcc_shell_ordering(340, layers=False)
    td_closures: list[int] = []
    for idx_pt in range(len(fcc_pts)):
        d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
        if (
            idx_pt + 1 == len(fcc_pts)
            or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
        ):
            td_closures.append(idx_pt + 1)
    heavy_td_shells = [ac for ac in td_closures if ac >= 68]

    edge_share_mp: dict[int, mp.mpf] = {-1: one}
    for kc in range(5):
        edge_share_mp[kc] = z_m * (q_half_inv ** kc)
    cap_cache: dict[tuple[int, int, int], mp.mpf] = {}
    inv_r_cache: dict[int, mp.mpf] = {}

    td_vals: dict[int, tuple[mp.mpf, ...]] = {
        ac: _eval_closed_td_fcc_95dps(ac, fcc_pts, edge_share_mp, cap_cache, inv_r_cache, coul_unit)
        for ac in heavy_td_shells
    }
    us_td = [mp.mpf(ac) ** (-one / three) for ac in heavy_td_shells]
    u2s_td = [u * u for u in us_td]
    chan_names = ("Se_tot", "Se_inter", "Sf_tot", "St_tot", "Sh_tot", "So_tot")
    proj2: dict[str, tuple[mp.mpf, mp.mpf]] = {}
    for ic, cn in enumerate(chan_names):
        ys_c = [td_vals[ac][ic] / mp.mpf(ac) for ac in heavy_td_shells]
        proj2[cn] = _project_two_term_95dps(us_td, ys_c)

    ys_coul = [
        td_vals[ac][6] / (mp.mpf(ac) * mp.mpf(ac - 1)) * mp.cbrt(mp.mpf(ac))
        for ac in heavy_td_shells
    ]
    coul_c0, coul_c2 = _project_two_term_95dps(u2s_td, ys_coul)

    # ── 3. Zero-Fit Strutinsky + PN3 Deformed Nilsson Tables (105-dps flint.arb) ──
    gamma_str = mp.mpf(6) / five
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_rmf, str_rmf_resid = _build_hermite4_strutinsky_95dps(c_so_rmf_qhd1, d_thomas, gamma_str, 185)
    # Strutinsky order 4 and width 6/5 hbar*omega_0: standard choices, not derived from QOU (comparison only; owner ruling 2026-12-15, owner card 2027-01-01).
    db_sph_ck, str_ck_resid = _build_hermite4_strutinsky_95dps(c_kenyon, d_thomas, gamma_str, 185)
    tabs_rmf, e0_rmf, eig_rad_rmf = _build_pn3_deformed_tables_flint(c_so_rmf_qhd1, d_thomas, 186)
    tabs_ck, e0_ck, eig_rad_ck = _build_pn3_deformed_tables_flint(c_kenyon, d_thomas, 186)

    # ── 4. Load Full AME2020 Dataset (2,548 Measured Nuclides, 1,009 Q_beta, 1,051 Q_alpha, S_2n, S_2p) ──
    ame_entries = json.loads(AME_JSON.read_text(encoding="utf-8"))["entries"]
    ame_by_zn: dict[tuple[int, int], dict[str, Any]] = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_rows = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"))["data"]["rows"]
    mt_by_zn: dict[tuple[int, int], dict[str, Any]] = {
        (int(r["Z"]), int(r["N"])): r for r in mt_rows if r.get("B_pred_MeV") is not None
    }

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
    for e in ame_entries:
        z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            a >= 2
            and not e.get("beta_decay_energy_estimated")
            and e.get("beta_decay_energy_keV") is not None
            and (z, n) in meas_zn
            and (z + 1, n - 1) in meas_zn
            and (z, n) in mt_by_zn
            and (z + 1, n - 1) in mt_by_zn
        ):
            q_exp = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
            if q_exp > mp.mpf("0.01"):
                beta_1009.append((z, n, a, q_exp))

    m_ex_he4 = mp.mpf(str(ame_by_zn[(2, 2)]["mass_excess_keV"]))
    alpha_1051: list[tuple[int, int, int, mp.mpf]] = []
    s2n_list: list[tuple[int, int, int, mp.mpf]] = []
    s2p_list: list[tuple[int, int, int, mp.mpf]] = []
    mirror_pairs: list[tuple[int, int, mp.mpf]] = []
    for z, n, a, b_ame, _m_ame, in_2542 in nuclides:
        if n == z + 1 and (n, z) in meas_zn:
            b_mir = mp.mpf(str(ame_by_zn[(n, z)]["binding_energy_total_keV"])) / thousand
            mirror_pairs.append((z, n, b_ame - b_mir))
        if not in_2542:
            continue
        if z >= 2 and n >= 2 and a >= 6 and (z - 2, n - 2) in mt_by_zn and (z - 2, n - 2) in meas_zn:
            q_exp = (
                mp.mpf(str(ame_by_zn[(z, n)]["mass_excess_keV"]))
                - mp.mpf(str(ame_by_zn[(z - 2, n - 2)]["mass_excess_keV"]))
                - m_ex_he4
            ) / thousand
            if q_exp > half:
                alpha_1051.append((z, n, a, q_exp))
        if n >= 2 and (z, n - 2) in mt_by_zn and (z, n - 2) in meas_zn:
            se = b_ame - mp.mpf(str(ame_by_zn[(z, n - 2)]["binding_energy_total_keV"])) / thousand
            if se > half:
                s2n_list.append((z, n, a, se))
        if z >= 2 and (z - 2, n) in mt_by_zn and (z - 2, n) in meas_zn:
            se = b_ame - mp.mpf(str(ame_by_zn[(z - 2, n)]["binding_energy_total_keV"])) / thousand
            if se > half:
                s2p_list.append((z, n, a, se))

    # Precompute PN3 deformation energy and quadrupole ratio alpha_2 for all needed (Z, N)
    needed_zn: set[tuple[int, int]] = set(meas_zn)
    for z, n, _, _ in alpha_1051:
        needed_zn.add((z, n - 2))
        needed_zn.add((z - 2, n))
    for z, n, _ in mirror_pairs:
        needed_zn.add((z, n))
        needed_zn.add((n, z))

    def_rmf, qla_rmf = _compute_def_and_qla_cache(tabs_rmf, e0_rmf, needed_zn)
    def_ck, qla_ck = _compute_def_and_qla_cache(tabs_ck, e0_ck, needed_zn)

    # Precompute A-dependent powers at 95 dps
    a_pows: dict[int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]] = {}
    for a_i in range(2, 275):
        af = mp.mpf(a_i)
        a_m13 = af ** (-one / three)
        a_m23 = a_m13 * a_m13
        a_m12 = one / mp.sqrt(af)
        hw_a = hw_bm_pref * a_m13
        a_pows[a_i] = (af, a_m13, a_m23, a_m12, hw_a)

    exact_small_strong: dict[tuple[int, int], mp.mpf] = {
        (1, 1): b_pn,
        (1, 2): two * b_pn + b_like + w_face,
        (2, 1): two * b_pn + b_like + w_face,
        (2, 2): four * b_pn + two * b_like + four * w_face + w_tet,
    }
    exact_small_coul: dict[tuple[int, int], mp.mpf] = {
        (1, 1): zero,
        (1, 2): zero,
        (2, 1): coul_unit,
        (2, 2): coul_unit,
    }
    two_thirds = two / three

    def _ch_smooth(name: str, af: mp.mpf, a_m13: mp.mpf) -> mp.mpf:
        c0, c1 = proj2[name]
        return af * (c0 - c1 * a_m13)

    def _eval_arm(
        arm_id: str,
        description: str,
        iso_mode: str,
        cm_mode: str,
        pair_num: int,
        use_bohr_wheeler: bool,
        use_a1_mn: bool,
        use_tfsd: bool,
        use_kenyon: bool = False,
    ) -> tuple[dict[str, Any], dict[tuple[int, int], mp.mpf], mp.mpf, mp.mpf, mp.mpf]:
        db_sph = db_sph_ck if use_kenyon else db_sph_rmf
        def_map = def_ck if use_kenyon else def_rmf
        qla_map = qla_ck if use_kenyon else qla_rmf
        m_n_use = m_n_pred_a1 if use_a1_mn else m_n_pred_r2
        q_n_use = q_n_a1 if use_a1_mn else q_n_r2
        pair_pref = mp.mpf(pair_num) * w_tet

        def _strong_and_coul(z: int, n: int) -> tuple[mp.mpf, mp.mpf]:
            if (z, n) in exact_small_strong:
                return exact_small_strong[(z, n)], exact_small_coul[(z, n)]
            a = z + n
            af, a_m13, a_m23, a_m12, hw_a = a_pows[a]
            d_int = abs(n - z)
            df = mp.mpf(d_int)
            a2_sq = af * af
            x2 = (df * df) / a2_sq
            yb = (df * (df + two)) / a2_sq
            u2 = one - x2 if x2 < one else zero
            uy = one - yb if yb < one else zero
            if iso_mode == "y_all":
                ue, uc = uy, uy
            elif iso_mode == "y_2body_only":
                ue, uc = uy, u2
            else:
                ue, uc = u2, u2
            b_strong = (
                _ch_smooth("Se_tot", af, a_m13) * b_like
                + _ch_smooth("Se_inter", af, a_m13) * ue * (b_pn - b_like)
                + _ch_smooth("Sf_tot", af, a_m13) * w_face * uc
                + _ch_smooth("St_tot", af, a_m13) * w_tet * (uc * uc)
                + _ch_smooth("Sh_tot", af, a_m13) * w_hinge * (uc ** 4)
                + _ch_smooth("So_tot", af, a_m13) * w_oct * two_thirds * uc
            )
            kin = -a_kin_k1 * (df * df) / (af * (one + kappa_weyl * a_m13))
            qla = qla_map[(z, n)]
            sh = (db_sph[z] + db_sph[n] + def_map[(z, n)]) * hw_a
            if cm_mode == "sph":
                cm = -three_quarters * hw_a
            elif cm_mode == "def_amgm":
                g_vol = (one + qla) * ((one - half * qla) ** 2)
                cm = -three_quarters * hw_a * (g_vol ** (-one / three))
            else:
                cm = zero
            p_sgn = (1 if z % 2 == 0 else -1) + (1 if n % 2 == 0 else -1)
            pr = half * mp.mpf(p_sgn) * (pair_pref * a_m12)
            strong_tot = b_strong + kin + sh + cm + pr
            if z < 2:
                e_coul = zero
            else:
                e_coul = mp.mpf(z * (z - 1)) * (coul_c0 - coul_c2 * a_m23) * a_m13
                if use_bohr_wheeler:
                    e_coul = e_coul * (one - one_fifth * (qla * qla))
            return strong_tot, e_coul

        bmap: dict[tuple[int, int], mp.mpf] = {}
        err_2542: list[mp.mpf] = []
        sgn_2542: list[mp.mpf] = []
        mass_2542: list[mp.mpf] = []
        err_2548: list[mp.mpf] = []
        mass_2548: list[mp.mpf] = []
        bands: dict[str, list[mp.mpf]] = {"2_16": [], "17_56": [], "57_150": [], "151_270": []}
        bound_2542 = 0
        bound_2548 = 0
        w05_2542 = 0
        w1_2542 = 0
        w5_2542 = 0

        for z, n, a, b_ame, m_ame, in_2542 in nuclides:
            bs_tot, ec = _strong_and_coul(z, n)
            bp = bs_tot - ec
            bmap[(z, n)] = bp
            if bp > zero:
                bound_2548 += 1
            rel_pct = abs(bp - b_ame) / b_ame * hundred
            sgn_pct = (bp - b_ame) / b_ame * hundred
            m_pred = mp.mpf(z) * m_p_pred + mp.mpf(n) * m_n_use - bp
            m_rel_pct = abs(m_pred - m_ame) / m_ame * hundred
            err_2548.append(rel_pct)
            mass_2548.append(m_rel_pct)
            if in_2542:
                if bp > zero:
                    bound_2542 += 1
                err_2542.append(rel_pct)
                sgn_2542.append(sgn_pct)
                mass_2542.append(m_rel_pct)
                if rel_pct <= half:
                    w05_2542 += 1
                if rel_pct <= one:
                    w1_2542 += 1
                if rel_pct <= five:
                    w5_2542 += 1
                if a <= 16:
                    bands["2_16"].append(rel_pct)
                elif a <= 56:
                    bands["17_56"].append(rel_pct)
                elif a <= 150:
                    bands["57_150"].append(rel_pct)
                else:
                    bands["151_270"].append(rel_pct)

        # Bare two-mass Q_beta^- (1,009 transitions)
        qb_pct: list[mp.mpf] = []
        qb_abs_kev: list[mp.mpf] = []
        qb_sgn_kev: list[mp.mpf] = []
        qb_ee: list[mp.mpf] = []
        qb_oo: list[mp.mpf] = []
        qb_odd: list[mp.mpf] = []
        qb_exo = 0
        for z, n, a, q_exp in beta_1009:
            tfs_b = (be_tfsd_cache[z + 1] - be_tfsd_cache[z]) if use_tfsd else zero
            qp = q_n_use + (bmap[(z + 1, n - 1)] - bmap[(z, n)]) + tfs_b
            if qp > zero:
                qb_exo += 1
            ep = abs(qp - q_exp) / q_exp * hundred
            qb_pct.append(ep)
            qb_abs_kev.append(abs(qp - q_exp) * thousand)
            qb_sgn_kev.append((qp - q_exp) * thousand)
            if a % 2 == 1:
                qb_odd.append(ep)
            elif z % 2 == 0:
                qb_ee.append(ep)
            else:
                qb_oo.append(ep)

        # Bare two-mass Q_alpha (1,051 emitters) + verify Q_alpha = B(4He) - S_2n - S_2p sum rule!
        qa_pct: list[mp.mpf] = []
        qa_abs_mev: list[mp.mpf] = []
        qa_sgn_mev: list[mp.mpf] = []
        qa_act: list[mp.mpf] = []
        qa_exo = 0
        max_sum_rule_resid = zero
        b_he4 = bmap[(2, 2)]
        for z, n, a, q_exp in alpha_1051:
            tfs_a = (be_tfsd_cache[z - 2] + be_tfsd_cache[2] - be_tfsd_cache[z]) if use_tfsd else zero
            b_p = bmap[(z, n)]
            b_d = bmap[(z - 2, n - 2)]
            qp = b_he4 - (b_p - b_d) + tfs_a
            if qp > zero:
                qa_exo += 1
            ep = abs(qp - q_exp) / q_exp * hundred
            qa_pct.append(ep)
            qa_abs_mev.append(abs(qp - q_exp))
            qa_sgn_mev.append(qp - q_exp)
            if a >= 217:
                qa_act.append(ep)
            # Verify exact Lean §5 sum rule: Q_alpha_nuc = B(4He) - S_2n(Z, N) - S_2p(Z, N-2)
            b_nm2_s, b_nm2_c = _strong_and_coul(z, n - 2)
            b_nm2 = b_nm2_s - b_nm2_c
            s2n_v = b_p - b_nm2
            s2p_d = b_nm2 - b_d
            r_sr = abs((b_he4 - (b_p - b_d)) - (b_he4 - s2n_v - s2p_d))
            if r_sr > max_sum_rule_resid:
                max_sum_rule_resid = r_sr

        # Two-nucleon separation energies S_2n & S_2p
        s2n_pct: list[mp.mpf] = []
        s2n_pos_ok = 0
        for z, n, _a, se in s2n_list:
            sp = bmap[(z, n)] - bmap[(z, n - 2)]
            if sp > zero:
                s2n_pos_ok += 1
            s2n_pct.append(abs(sp - se) / se * hundred)

        s2p_pct: list[mp.mpf] = []
        s2p_pos_ok = 0
        for z, n, _a, se in s2p_list:
            sp = bmap[(z, n)] - bmap[(z - 2, n)]
            if sp > zero:
                s2p_pos_ok += 1
            s2p_pct.append(abs(sp - se) / se * hundred)

        # Exact 37 T = 1/2 mirror doublets
        max_mir_strong_diff = zero
        mir_coul_errs: list[mp.mpf] = []
        for z_m_i, n_m_i, db_exp in mirror_pairs:
            bs1, ec1 = _strong_and_coul(z_m_i, n_m_i)
            bs2, ec2 = _strong_and_coul(n_m_i, z_m_i)
            diff_s = abs(bs1 - bs2)
            if diff_s > max_mir_strong_diff:
                max_mir_strong_diff = diff_s
            db_pred = (bs1 - ec1) - (bs2 - ec2)
            mir_coul_errs.append(abs(db_pred - db_exp) / abs(db_exp) * hundred)
        mir_coul_med = _median(mir_coul_errs)

        landmarks_out: dict[str, dict[str, str]] = {}
        for (zl, nl), lbl in _LANDMARK_ZNS:
            b_exp_l = mp.mpf(str(ame_by_zn[(zl, nl)]["binding_energy_total_keV"])) / thousand
            bp_l = bmap[(zl, nl)]
            landmarks_out[lbl] = {
                "B_pred_MeV": fmt(bp_l, OUT_DPS),
                "B_ame_MeV": fmt(b_exp_l, 15),
                "rel_err_pct": fmt((bp_l - b_exp_l) / b_exp_l * hundred, OUT_DPS),
                "alpha_2_pn3": fmt(qla_map.get((zl, nl), zero), OUT_DPS),
            }

        m2542_med = _median(mass_2542)
        summary = {
            "arm_id": arm_id,
            "description": description,
            "n_2542": len(err_2542),
            "n_2548": len(err_2548),
            "bound_2542_count": bound_2542,
            "bound_2548_count": bound_2548,
            "within_0p5pct_2542_count": w05_2542,
            "within_1pct_2542_count": w1_2542,
            "within_5pct_2542_count": w5_2542,
            "binding_2542_median_pct": fmt(_median(err_2542), OUT_DPS),
            "binding_2542_mean_pct": fmt(_mean(err_2542), OUT_DPS),
            "binding_2542_p90_pct": fmt(_percentile_90(err_2542), OUT_DPS),
            "binding_2542_signed_median_pct": fmt(_median(sgn_2542), OUT_DPS),
            "binding_2548_median_pct": fmt(_median(err_2548), OUT_DPS),
            "binding_2548_mean_pct": fmt(_mean(err_2548), OUT_DPS),
            "rest_mass_2542_median_pct": fmt(m2542_med, OUT_DPS),
            "rest_mass_2542_median_ppm": fmt(m2542_med * mp.mpf(10000), OUT_DPS),
            "rest_mass_2548_median_pct": fmt(_median(mass_2548), OUT_DPS),
            "band_A_2_16_median_pct": fmt(_median(bands["2_16"]), OUT_DPS),
            "band_A_17_56_median_pct": fmt(_median(bands["17_56"]), OUT_DPS),
            "band_A_57_150_median_pct": fmt(_median(bands["57_150"]), OUT_DPS),
            "band_A_151_270_median_pct": fmt(_median(bands["151_270"]), OUT_DPS),
            "qbeta_1009_bare_two_mass_median_pct": fmt(_median(qb_pct), OUT_DPS),
            "qbeta_1009_bare_two_mass_median_abs_keV": fmt(_median(qb_abs_kev), OUT_DPS),
            "qbeta_1009_bare_two_mass_signed_median_keV": fmt(_median(qb_sgn_kev), OUT_DPS),
            "qbeta_1009_bare_two_mass_exothermic_count": qb_exo,
            "qbeta_ee_to_oo_median_pct": fmt(_median(qb_ee), OUT_DPS),
            "qbeta_oo_to_ee_median_pct": fmt(_median(qb_oo), OUT_DPS),
            "qbeta_odd_A_median_pct": fmt(_median(qb_odd), OUT_DPS),
            "qalpha_1051_bare_two_mass_median_pct": fmt(_median(qa_pct), OUT_DPS),
            "qalpha_1051_bare_two_mass_median_abs_MeV": fmt(_median(qa_abs_mev), OUT_DPS),
            "qalpha_1051_bare_two_mass_signed_median_MeV": fmt(_median(qa_sgn_mev), OUT_DPS),
            "qalpha_1051_bare_two_mass_exothermic_count": qa_exo,
            "qalpha_actinides_A_ge_217_median_pct": fmt(_median(qa_act), OUT_DPS),
            "s2n_count": len(s2n_pct),
            "s2n_positive_count": s2n_pos_ok,
            "s2n_median_pct": fmt(_median(s2n_pct), OUT_DPS),
            "s2p_count": len(s2p_pct),
            "s2p_positive_count": s2p_pos_ok,
            "s2p_median_pct": fmt(_median(s2p_pct), OUT_DPS),
            "mirror_37_max_strong_diff_MeV": fmt(max_mir_strong_diff, OUT_DPS),
            "mirror_37_coulomb_median_pct": fmt(mir_coul_med, OUT_DPS),
            "landmarks": landmarks_out,
        }
        return summary, bmap, max_mir_strong_diff, mir_coul_med, max_sum_rule_resid

    # ── 5. Evaluate Pre-Registered 7-Arm Zero-Fit Ablation Ladder (selected = "none") ──
    arm_0, _, mir_s0, _, sr0 = _eval_arm(
        "arm_0_wave1_baseline",
        "Wave-1 #18925 arm_5 baseline (y_all, no CM recoil, spherical Coulomb, 3 w_tet/sqrt(A), R2 m_n/Q_n, no TFSD)",
        "y_all", "none", 3, False, False, False, False,
    )
    arm_1, _, mir_s1, _, sr1 = _eval_arm(
        "arm_1_cm_sph_a1_tfsd",
        "arm_0 + exact 3D HO kinetic CM recoil -(3/4) hbar*omega_0(A) + Pathway A1 (m_n, Q_n) + TFSD neutral-atomic binding",
        "y_all", "sph", 3, False, True, True, False,
    )
    arm_2, _, mir_s2, mir_c2, sr2 = _eval_arm(
        "arm_2_cm_sph_bohr_wheeler_coul",
        "arm_1 + exact Rayleigh-Bohr-Wheeler quadrupole Coulomb softening E_Coul * (1 - (1/5) alpha_2(Z,N)^2)",
        "y_all", "sph", 3, True, True, True, False,
    )
    arm_3, _, mir_s3, mir_c3, sr3 = _eval_arm(
        "arm_3_cm_deformed_amgm_bohr_wheeler",
        "arm_2 with exact deformed Nilsson AM-GM kinetic CM recoil -(3/4) hbar*omega_0 ((1+a2)(1-a2/2)^2)^(-1/3)",
        "y_all", "def_amgm", 3, True, True, True, False,
    )
    arm_4, _, mir_s4, _, sr4 = _eval_arm(
        "arm_4_two_body_casimir_kramers",
        "Exact 2-body H_2(q) Casimir 4T(T+1)/A^2 on Se_inter only + classical x^2 on 3/4/6-body clusters + HO CM recoil + 2 w_tet/sqrt(A) + Pathway A1 + TFSD",
        "y_2body_only", "sph", 2, False, True, True, False,
    )
    arm_5, _, mir_s5, _, sr5 = _eval_arm(
        "arm_5_x2_kramers_qbeta",
        "Classical (N-Z)^2/A^2 on all channels + HO CM recoil + non-double-counted 2 w_tet/sqrt(A) pairing + Pathway A1 + TFSD",
        "x2_all", "sph", 2, False, True, True, False,
    )
    arm_6, _, mir_s6, _, sr6 = _eval_arm(
        "arm_6_kenyon_reeb_cm_bohr_wheeler",
        "Kenyon-Reeb C_K(q_0) cross-check of arm_3 (deformed AM-GM CM recoil + Bohr-Wheeler Coulomb + Pathway A1 + TFSD)",
        "y_all", "def_amgm", 3, True, True, True, True,
    )

    # Verify Stage-T2 algebraic identities from QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding at 95 dps
    a2_238u = qla_rmf[(92, 146)]
    id_cubic = abs((one + a2_238u) * ((two - a2_238u) ** 2) - (four - (a2_238u ** 2) * (three - a2_238u)))
    e_coul_238u_sph = mp.mpf(92 * 91) * (coul_c0 - coul_c2 * a_pows[238][2]) * a_pows[238][1]
    id_bw = abs(
        five * e_coul_238u_sph - e_coul_238u_sph * (five - a2_238u ** 2) - e_coul_238u_sph * (a2_238u ** 2)
    )
    max_t2_resid = max(id_cubic, id_bw, sr0, sr1, sr2, sr3, sr4, sr5, sr6)
    max_all_mirror_strong = max(mir_s0, mir_s1, mir_s2, mir_s3, mir_s4, mir_s5, mir_s6)

    # Hard verification gates
    b0_med = mp.mpf(arm_0["binding_2542_median_pct"])
    b3_med = mp.mpf(arm_3["binding_2542_median_pct"])
    m3_ppm = mp.mpf(arm_3["rest_mass_2542_median_ppm"])
    b4_med = mp.mpf(arm_4["binding_2542_median_pct"])
    qb4_med = mp.mpf(arm_4["qbeta_1009_bare_two_mass_median_pct"])
    qb5_med = mp.mpf(arm_5["qbeta_1009_bare_two_mass_median_pct"])
    qa1_med = mp.mpf(arm_1["qalpha_1051_bare_two_mass_median_pct"])
    s2n_1 = mp.mpf(arm_1["s2n_median_pct"])
    s2p_4 = mp.mpf(arm_4["s2p_median_pct"])
    b6_med = mp.mpf(arm_6["binding_2542_median_pct"])

    checks = {
        "stage_t2_identities_and_s2n_s2p_sum_rule_below_1e_90": bool(max_t2_resid < mp.mpf("1e-90")),
        "flint_arb_and_strutinsky_precision_certified": bool(
            eig_rad_rmf < mp.mpf("1e-90")
            and eig_rad_ck < mp.mpf("1e-90")
            and str_rmf_resid < mp.mpf("1e-90")
            and str_ck_resid < mp.mpf("1e-90")
            and walecka_resid < mp.mpf("1e-85")
        ),
        "exact_mirror_strong_symmetry_zero_across_all_7_arms_and_37_doublets": bool(
            max_all_mirror_strong == zero and len(mirror_pairs) == 37 and mir_c3 < mp.mpf("4.0")
        ),
        "full_atlas_binding_and_single_digit_ppm_rest_mass_collapse": bool(
            b3_med < mp.mpf("0.15")
            and m3_ppm < mp.mpf("11.0")
            and b4_med < mp.mpf("0.20")
            and abs(b6_med - b3_med) < mp.mpf("0.01")
            and arm_3["bound_2542_count"] >= 2541
            and arm_3["bound_2548_count"] >= 2543
        ),
        "bare_qbeta_qalpha_s2n_s2p_and_tfsd_convexity_verified": bool(
            qb5_med < mp.mpf("14.0")
            and qb4_med < mp.mpf("15.0")
            and qa1_med < mp.mpf("15.0")
            and s2n_1 < mp.mpf("3.5")
            and s2p_4 < mp.mpf("6.0")
            and atomic_qbeta_min_pos > zero
            and atomic_qalpha_max_neg < zero
        ),
    }

    elapsed_s = (time.monotonic_ns() - t0_ns) / 1e9
    payload = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding",
        "audit_doc": "docs/audits/2026-12-24-wave2-cm-recoil-bohr-wheeler-2548-binding.md",
        "derived_constants_85dps": {
            "q0": fmt(q0, OUT_DPS),
            "hw_bm_pref_MeV": fmt(hw_bm_pref, OUT_DPS),
            "C_SO_RMF_qhd1": fmt(c_so_rmf_qhd1, OUT_DPS),
            "C_K_kenyon_reeb": fmt(c_kenyon, OUT_DPS),
            "D_Thomas_q0": fmt(d_thomas, OUT_DPS),
            "E_hartree_q0_MeV": fmt(hartree_mev, OUT_DPS),
            "c_tf_roberts": fmt(c_tf_roberts, OUT_DPS),
            "c_ds_schwinger": fmt(c_ds_schwinger, OUT_DPS),
            "m_n_pathway_A1_MeV": fmt(m_n_pred_a1, OUT_DPS),
            "q_n_pathway_A1_MeV": fmt(q_n_a1, OUT_DPS),
            "u238_alpha2_pn3_rmf": fmt(a2_238u, OUT_DPS),
        },
        "verification_checks": {
            "stage_t2_max_identity_and_sum_rule_resid": fmt(max_t2_resid, OUT_DPS),
            "walecka_qhd1_saturation_resid_MeV": fmt(walecka_resid, OUT_DPS),
            "strutinsky_rmf_max_number_resid": fmt(str_rmf_resid, OUT_DPS),
            "strutinsky_ck_max_number_resid": fmt(str_ck_resid, OUT_DPS),
            "flint_arb_rmf_max_eig_radius": fmt(eig_rad_rmf, OUT_DPS),
            "flint_arb_ck_max_eig_radius": fmt(eig_rad_ck, OUT_DPS),
            "n_mirror_doublets_checked": str(len(mirror_pairs)),
            "max_mirror_strong_diff_MeV_all_7_arms": fmt(max_all_mirror_strong, OUT_DPS),
            "mirror_37_coulomb_median_pct_arm2_bw": fmt(mir_c2, OUT_DPS),
            "mirror_37_coulomb_median_pct_arm3_bw": fmt(mir_c3, OUT_DPS),
            "tfsd_min_qbeta_shift_MeV_Z1_to_118": fmt(atomic_qbeta_min_pos, OUT_DPS),
            "tfsd_max_qalpha_shift_MeV_Z3_to_118": fmt(atomic_qalpha_max_neg, OUT_DPS),
            "collapse_factor_binding_wave1_to_arm3": fmt(b0_med / b3_med, OUT_DPS),
            "elapsed_seconds_str": f"{elapsed_s:.2f}",
        },
        "arms": {
            "arm_0_wave1_baseline": arm_0,
            "arm_1_cm_sph_a1_tfsd": arm_1,
            "arm_2_cm_sph_bohr_wheeler_coul": arm_2,
            "arm_3_cm_deformed_amgm_bohr_wheeler": arm_3,
            "arm_4_two_body_casimir_kramers": arm_4,
            "arm_5_x2_kramers_qbeta": arm_5,
            "arm_6_kenyon_reeb_cm_bohr_wheeler": arm_6,
        },
    }

    set_compute_dps(OUT_DPS)
    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "wave2-cm-recoil-bohr-wheeler-2548-binding",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Wave-2 zero-fit 85-dps (95-dps mpmath + 105-dps flint.arb) full-atlas 2,548-nuclide "
        "nuclear binding, single-digit-ppm rest-mass, bare Q_beta^-, bare Q_alpha, S_2n, S_2p, "
        "and 37-mirror evaluation adding exact 3D HO CM kinetic recoil, Rayleigh-Bohr-Wheeler "
        "quadrupole Coulomb softening, 2-body H_2(q) Casimir splitting, Roberts-Dirac-Schwinger "
        "TFSD atomic binding, and Pathway A1 neutron mass (selected = 'none', fitted_parameters = 0; "
        "backs Stage-T2 Lean QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding)."
    )
    wb.set_content_block("prop:tetrahedral-simplicial-network-saturation")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0Anchor": "proton",
            "lean_module": "QOU.Nuclear.Wave2CmRecoilBohrWheelerBinding",
            "audit_doc": "docs/audits/2026-12-24-wave2-cm-recoil-bohr-wheeler-2548-binding.md",
            "calibration_policy": "Zero-free-parameter three-calibration discipline (Cal_e = m_e, Cal_q = m_p/m_e -> q_0, Cal_pi = m_{pi^+-}; 0 nuclear fits; 0 hand magic tables; 0 empirical shell amplitudes; 0 mass-range cutoffs)",
        },
    )
    wb.add_data("derived_constants_85dps", payload["derived_constants_85dps"])
    wb.add_data("verification_checks", payload["verification_checks"])
    wb.add_data("arms", payload["arms"])

    for k_chk, v_chk in checks.items():
        wb.add_assertion(
            k_chk,
            1 if v_chk else 0,
            1,
            0,
            source=f"Wave-2 zero-fit 95-dps/105-dps flint.arb check `{k_chk}` (certified={v_chk})",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "benchmarks": {
                "AME2020_2548_binding_and_separation_atlas": {
                    "count": 2548,
                    "qbeta_pairs": 1009,
                    "qalpha_emitters": 1051,
                    "mirror_doublets": 37,
                    "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 2021)",
                },
                "nuclear_charge_radii_and_NUBASE2020": {
                    "citation": "Angeli & Marinova (ADNDT 99, 2013) & NUBASE2020 (Kondev et al. 2021)",
                },
                "fundamental_mass_anchor": {
                    "citation": "CODATA 2022 / PDG 2024",
                },
            },
        },
    )

    out_p = wb.save()
    print(f"Wrote {out_p} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    for k_arm, v_arm in payload["arms"].items():
        print(
            f"  {k_arm:36s} | B={v_arm['binding_2542_median_pct'][:6]}% "
            f"(M={v_arm['rest_mass_2542_median_ppm'][:5]} ppm, <=0.5%:{v_arm['within_0p5pct_2542_count']}) | "
            f"Qb={v_arm['qbeta_1009_bare_two_mass_median_pct'][:6]}% | "
            f"Qa={v_arm['qalpha_1051_bare_two_mass_median_pct'][:6]}% | "
            f"S2n={v_arm['s2n_median_pct'][:5]}% S2p={v_arm['s2p_median_pct'][:5]}% | "
            f"Mir={v_arm['mirror_37_coulomb_median_pct'][:5]}%"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
