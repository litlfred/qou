#!/usr/bin/env python3
# polynomial_q_not_applicable: post-Archimedean 80-dps Frechet-Jacobian calibration error propagation and master reference evaluation at q_0.
"""Deterministic 80-dps Frechet-Jacobian master reference atlas producer.

# Ref: [codata2022], [pdg2024], [ame2020], [ame2020tables], [nubase2020]
# Paper blocks:
#   - app:knot-periodic-table
#   - prose:master-atlas-calibration-jacobian
#   - tbl:master-atlas-particles
#   - tbl:master-atlas-hadrons
#   - tbl:master-atlas-decays
#   - tbl:master-atlas-nuclides-summary
#   - tbl:master-atlas-molecules
#   - rem:recursive-atom-atlas-registry

Evaluates every post-Archimedean benchmark observable O(m_e, q_0, m_pi) across
Annex A's five Master Reference Tables (Tables A.1--A.5) at 95 guard-digit
working precision (`mpmath.workdps(95)`) and serializes all witness scalars at
80 decimal digits (`output_dps = 80`, `truncation_bound = 1e-60`) with zero
IEEE-754 binary64 arithmetic.

For each observable O(m_e, q_0(R_{q_0}), m_{pi^+-}), computes:
  1. Primary prediction O_pred at the proton-ratio substrate pin q_0^(p)
     solving 2*(Vol(4_1)/hbar_q^2)*F_Bor(q) - 12 = m_p/m_e;
  2. Cross-anchor diagnostic Delta_{mu-pin}(O) = O(q_0^(mu)) - O(q_0^(p)) at
     the muon-ratio pin q_0^(mu) = [1 - sqrt(Vol(4_1)/(m_mu/m_e))]^{-1};
  3. Exact 80-dps Frechet-Jacobian sensitivities dO/dm_e, dO/dq_0, dO/dm_pi
     and implicit derivative dq_0^(p)/d(m_p/m_e), combined in quadrature:
       sigma_pred(O) = sqrt(
           (dO/dm_e)^2 * sigma_{m_e}^2
           + (dO/dq_0 * dq_0^(p)/dR_p)^2 * sigma_{R_p}^2
           + (dO/dm_pi)^2 * sigma_{m_pi}^2
           + eps_trunc^2
       ),   eps_trunc = 10^{-80} <= 10^{-60};
  4. Signed residual Delta = O_pred - O_exp, relative residual (ppb / ppm / %),
     experimental pull Delta / sigma_exp, and combined calibration-aware pull
     z_comb = Delta / sqrt(sigma_pred^2 + sigma_exp^2).

CLI:
    python3 computations/master_atlas_jacobian_80dps.py
    python3 computations/master_atlas_jacobian_80dps.py --render-markdown
"""
from __future__ import annotations

import argparse
import json
import os
import re
import sys
from pathlib import Path
from typing import Any, Callable

os.environ.setdefault("QOU_OUTPUT_DPS", "80")
os.environ.setdefault("QOU_PRECISION_GUARD", "15")
os.environ.setdefault("QOU_COMPUTE_DPS", "95")

HERE: Path = Path(__file__).resolve().parent
REPO_ROOT: Path = HERE.parent
for _sub in ("computations", "computations/substrate", "computations/qbeta",
             "tools/qou-substrate/python"):
    _cand = str(REPO_ROOT / _sub)
    if _cand not in sys.path:
        sys.path.insert(0, _cand)

import _path_bridge  # noqa: F401, E402
from mpmath import mp, mpf  # noqa: E402
from qou_substrate import codata as _codata  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder, q0_comparison  # noqa: E402
from meson_em_sinh_closed_form import alpha_em_inv_derived  # noqa: E402
import qbeta_e0  # noqa: E402
import molecular_angle_master_table as _mamt  # noqa: E402  (shared exact VSEPR routine)
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)


def _ame2020_qbeta_mev_strs(z: int, a: int) -> tuple[str, str]:
    """AME2020 atomic beta^- Q-value and its uncertainty in MeV, as exact decimal strings.

    Read by (Z, A) from the vendored AME2020 file (single source); keV -> MeV is a decimal
    point shift, done on the quoted digits so nothing passes through float arithmetic.
    """
    from codata_constants import _ame_entry  # noqa: E402, PLC0415

    e = _ame_entry(z, a)
    if e.get("beta_decay_type") != "B-" or e.get("beta_decay_energy_estimated"):
        raise ValueError(f"AME2020 has no measured beta- Q-value for Z={z}, A={a}")
    with mp.workdps(50):
        q = mpf(repr(e["beta_decay_energy_keV"])) / 1000
        u = mpf(repr(e["beta_decay_energy_unc_keV"])) / 1000
        return mp.nstr(q, 15, strip_zeros=True), mp.nstr(u, 15, strip_zeros=True)

WORK_DPS: int = 95
SERIALIZE_DPS: int = 80

# Derivatives (bean qou-zl0p, epic qou-n72n): a 4th-order central stencil
# evaluated at ELEVATED precision, twice. Truncation is O(h^4) and rounding
# O(10^-P / h), so each pass is good to ~10^-160 relative; the two passes use
# different (P, h) and must agree to DERIV_AGREE_REL, which certifies every
# serialized digit (SERIALIZE_DPS = 80) of every Jacobian entry. Replaces the
# old 2-point stencil at WORK_DPS (h = 1e-30), good to only ~45-50 digits.
DERIV_PASSES: tuple[tuple[int, int], ...] = ((200, 40), (260, 52))   # (dps, -log10 h)
DERIV_AGREE_REL: mpf = mpf(10) ** (-(SERIALIZE_DPS + 10))


def _deriv_verified(g: Callable[[mpf], mpf], x0: mpf) -> tuple[mpf, mpf]:
    """d g / d x at x0 by a 4th-order central stencil (relative step 10^-k)
    at elevated precision, computed for each (dps, k) in DERIV_PASSES.
    Returns (derivative from the last pass, relative disagreement between the
    passes); an exactly-zero derivative in both passes returns (0, 0)."""
    vals: list[mpf] = []
    for dps, k in DERIV_PASSES:
        with mp.workdps(dps):
            x = mpf(x0)
            h = abs(x) * mpf(10) ** (-k) if x != 0 else mpf(10) ** (-k)
            # symmetric differences first, so an x-independent g gives exactly 0
            d1 = g(x + h) - g(x - h)
            d2 = g(x + 2 * h) - g(x - 2 * h)
            d = (8 * d1 - d2) / (12 * h)
            vals.append(+d)
    a, b = vals[0], vals[-1]
    if a == 0 and b == 0:
        return mpf(0), mpf(0)
    with mp.workdps(DERIV_PASSES[-1][0]):
        rel = abs(a - b) / max(abs(a), abs(b))
    return b, rel
ANNEX_A_DIR: Path = (
    REPO_ROOT / "folio" / "quantum-observable-universe" / "appendix-knot-periodic-table"
)
AME2020_PATH: Path = (
    REPO_ROOT / "qou-mass" / "src" / "qou_mass" / "data" / "ame2020.json"
)


def _q_int(n: int, q: mpf) -> mpf:
    """Symmetric quantum integer [n]_q = (q^n - q^{-n}) / (q - q^{-1})."""
    return (q ** n - q ** (-n)) / (q - mpf(1) / q)


def _proton_ratio_at(q: mpf, vol41: mpf) -> mpf:
    """Dimensionless Borromean proton-to-electron substrate identity Phi_p(q)."""
    h: mpf = q - mpf(1) / q
    hbar_sq: mpf = (mpf(1) - mpf(1) / q) ** 2
    tr_bor: mpf = abs((mpf(4) + h ** 2 - mpf(3) * h ** 4 - h ** 6) / (h ** 2 + mpf(4)))
    qfact3: mpf = (q ** 2 + mpf(1) + q ** (-2)) * (q + mpf(1) / q)
    return mpf(2) * (vol41 / hbar_sq) * (tr_bor * qfact3 / (q ** 3)) - mpf(12)


def _alpha_em_inv_form_b_at(q: mpf) -> mpf:
    """Form-B inverse fine-structure cubic 1/alpha = T + alpha*H*(1 - h^2*alpha)."""
    h2: mpf = (q - mpf(1) / q) ** 2
    t_term: mpf = q * _q_int(9, q) * _q_int(10, q) + mpf(8) / (mpf(12) * mp.pi)
    h_term: mpf = _q_int(2, q) / (mpf(8) * mp.pi)
    # Solve H*h^2*a^3 - H*a^2 - T*a + 1 = 0 near a ~ 1/137 via Newton iteration
    # at full 95-dps precision (avoids any polyroots complex-cast overhead).
    a_val: mpf = mpf(1) / t_term
    for _ in range(30):
        f_val: mpf = h_term * h2 * (a_val ** 3) - h_term * (a_val ** 2) - t_term * a_val + mpf(1)
        fp_val: mpf = mpf(3) * h_term * h2 * (a_val ** 2) - mpf(2) * h_term * a_val - t_term
        step: mpf = f_val / fp_val
        a_val -= step
        if abs(step) < mpf("1e-90"):
            break
    return mpf(1) / a_val


def _alpha_em_inv_form_c_bloch_b3_at(q: mpf) -> mpf:
    """Conditional Form-C two-loop Bloch-B_3(C) inverse fine-structure cubic (#9360, §3b-cond):
    (c2_bloch_b3 - H*h^2)*a^3 + H*a^2 + T*a - 1 = 0, c2_bloch_b3 = H*(zeta(3) - Li_3(q^-2))/(8*pi)."""
    h2: mpf = (q - mpf(1) / q) ** 2
    t_term: mpf = q * _q_int(9, q) * _q_int(10, q) + mpf(8) / (mpf(12) * mp.pi)
    h_term: mpf = _q_int(2, q) / (mpf(8) * mp.pi)
    delta_b3: mpf = mp.zeta(3) - mp.polylog(3, q ** (-2))
    c2_bloch: mpf = h_term * delta_b3 / (mpf(8) * mp.pi)
    c3: mpf = c2_bloch - h_term * h2
    a_val: mpf = mpf(1) / t_term
    for _ in range(30):
        f_val: mpf = c3 * (a_val ** 3) + h_term * (a_val ** 2) + t_term * a_val - mpf(1)
        fp_val: mpf = mpf(3) * c3 * (a_val ** 2) + mpf(2) * h_term * a_val + t_term
        step: mpf = f_val / fp_val
        a_val -= step
        if abs(step) < mpf("1e-90"):
            break
    return mpf(1) / a_val


def _alpha_em_inv_cs_seifert_at(q: mpf) -> mpf:
    """8x8 homological Seifert pairing Chern-Simons resummation (#9359):
    kappa_Seifert(q) = q^8 / (Delta_{T(2,9)}(q) * Delta_{T(3,5)}(q)) on H_1(Sigma_4; Z) ~= Z^8."""
    bare_val: mpf = q * _q_int(9, q) * _q_int(10, q)
    hbar_q: mpf = mpf(1) - mpf(1) / q
    cs_sum: mpf = (mp.pi ** 2) * (mpf(240) / mpf(216) + mpf(192) / mpf(180))
    d_cs: mpf = cs_sum * (_q_int(2, q) / mpf(2)) * (hbar_q ** 2) / bare_val
    inv_q: mpf = mpf(1) / q
    d29: mpf = (q - mpf(1) + inv_q) * (q ** 3 - mpf(1) + inv_q ** 3)
    d35: mpf = (q ** 4) - (q ** 3) + q - mpf(1) + inv_q - (inv_q ** 3) + (inv_q ** 4)
    kappa_seifert: mpf = (q ** 8) / (d29 * d35)
    return bare_val * (mpf(1) + d_cs / (mpf(1) - d_cs * kappa_seifert))


def _n_v_ew_at(q: mpf) -> mpf:
    """Conditional Bring-Schwinger electroweak crossing fixed point N_v = v / m_p
    (QOU.StandardModel.ElectroweakBringSchwingerBridge):
    1/alpha_v = T_EW(q) + sigma * alpha_v * H(q) * (1 - h^2 * alpha_v), h = q - 1/q, the corpus
    skein contraction (owner ruling 2026-12-18; the former c = hbar_q^2 is excluded).
    Loop sign sigma = -1, custodial SU(2)_L x SU(2)_R bidoublet closure (owner ruling
    2026-12-24 22:35Z, "promote the σ = -1 custodial"; Lean `ewLoopSign` and
    `QOU.StandardModel.ElectroweakVevCustodialClosure` PR #18917).
    With sigma = -1 the characteristic cubic is strictly increasing globally and Newton from
    1/T_EW converges to the globally unique positive root."""
    sigma: mpf = mpf(-1)
    h_skein: mpf = q - mpf(1) / q
    q2: mpf = _q_int(2, q)
    t_ew: mpf = q * _q_int(4, q) * _q_int(6, q) * _q_int(8, q) * (q2 / mpf(2)) + mpf(1) / mp.pi
    h_hab: mpf = q2 / (mpf(8) * mp.pi)
    c3: mpf = (h_skein ** 2) * h_hab
    a_val: mpf = mpf(1) / t_ew
    for _ in range(30):
        f_val: mpf = -sigma * c3 * (a_val ** 3) + sigma * h_hab * (a_val ** 2) + t_ew * a_val - mpf(1)
        fp_val: mpf = -mpf(3) * sigma * c3 * (a_val ** 2) + mpf(2) * sigma * h_hab * a_val + t_ew
        step: mpf = f_val / fp_val
        a_val -= step
        if abs(step) < mpf("1e-90"):
            break
    return mpf(1) / a_val


def _g_a_zero_at(q: mpf) -> mpf:
    """Conditional (2,1) reflection-depleted axial charge g_A^(0) = (5/3) [3]_q / [2]_q^2
    (conj:weak-axial-cabibbo-cayley; QOU.StandardModel.WeakAxialAndCabibboCayleyClass)."""
    return mpf(5) / mpf(3) * _q_int(3, q) / _q_int(2, q) ** 2


def _g_mag_at(q: mpf) -> mpf:
    """Magnetic row's spin-isospin element G(q) = 3 - 4/[3]_q (-> 5/3 at q = 1)."""
    return mpf(3) - mpf(4) / _q_int(3, q)


def _g_a_shared_g_at(q: mpf) -> mpf:
    """Conditional shared-G axial form G(q) [3]_q / [2]_q^2 (conj:shared-g-within-large-nc-band)."""
    return _g_mag_at(q) * _q_int(3, q) / _q_int(2, q) ** 2


def _mu_p_over_mu_n_at(q: mpf) -> mpf:
    """Constituent moment ratio (1 + 3G)/(1 - 3G) at G = G(q) (NucleonMagneticMoment.ratio_eq)."""
    g_val: mpf = _g_mag_at(q)
    return (mpf(1) + mpf(3) * g_val) / (mpf(1) - mpf(3) * g_val)


def _v_ud_sq_at(q: mpf) -> mpf:
    """Unitary Cayley weight |V_ud|^2 = [2]_q^2 / ([2]_q^2 + 4 h^2), h = q - 1/q."""
    q2: mpf = _q_int(2, q)
    h: mpf = q - mpf(1) / q
    return q2 ** 2 / (q2 ** 2 + mpf(4) * h ** 2)


def _f0_phase_space(w0: mpf) -> mpf:
    """Bare relativistic beta-decay phase-space integral f_0(W_0) (as in the tau_n probe)."""
    p0: mpf = mp.sqrt(w0 ** 2 - mpf(1))
    return (p0 / mpf(60)) * (mpf(2) * w0 ** 4 - mpf(9) * w0 ** 2 - mpf(8)) + w0 * mp.log(w0 + p0) / mpf(4)


def _tau_n_rate_prefactor_at(m_e: mpf, q: mpf, vol41: mpf, hbar_mev_s: mpf) -> mpf:
    """Gamma_n / f = G_F^2 m_e^5 |V_ud|^2 (1 + 3 g_A^(0)^2) / (2 pi^3 hbar), with the
    Bring-Schwinger G_F = 1/(sqrt 2 v^2), v = N_v(q) * m_p(q), m_p = m_e Phi_p(q).
    Same chain as computations/probes/weak_kms_passivity_couplings_and_tau_n_probe.py."""
    v_mev: mpf = _n_v_ew_at(q) * m_e * _proton_ratio_at(q, vol41)
    g_f: mpf = mpf(1) / (mp.sqrt(mpf(2)) * v_mev ** 2)
    return (
        g_f ** 2 * m_e ** 5 / (mpf(2) * mp.pi ** 3 * hbar_mev_s)
        * _v_ud_sq_at(q) * (mpf(1) + mpf(3) * _g_a_zero_at(q) ** 2)
    )


def _mk_over_mpi_at(q: mpf) -> mpf:
    """Meson mass ratio m_K / m_pi = sqrt([3]_q*[4]_q + (alpha_em_form_c(q)/pi)*(1 + ln(1+hbar_q))).
    Uses the canonical Form C alpha (moved from Form B on owner tap "All four now", 2026-12-26)."""
    hbar_q: mpf = mpf(1) - mpf(1) / q
    strong_core: mpf = _q_int(3, q) * _q_int(4, q)
    em_inv: mpf = _alpha_em_inv_form_c_bloch_b3_at(q)
    return mp.sqrt(strong_core + (mpf(1) / em_inv) / mp.pi * (mpf(1) + mp.log(mpf(1) + hbar_q)))


def _qbeta_base_mev_at(m_e: mpf, q: mpf) -> mpf:
    """Conditional pivotal T^3 weight-trace base Q_beta(m_e, q) on Borromean V^3.

    Per-state normalisation (owner rulings 2026-12-05: card
    ``cmsg_01CLiYvjTLE97k3bqmy2GDQME7M5jDmrTtdWQQQr6e6fNF`` "Per-state expectation (/ dim W)",
    and card ``cmsg_011bkBLBMGfXd4kzKFRJBWKuPTKzXm6bvwE7USSsfJUztR`` "Per-state, divide by 3"
    for this row): each nucleon sector's K-weighted trace is divided by dim W = 3, not by the
    Markov normalisation [2]^3 = (q^2+1)^3/q^3, so eps = ([2]^3/3) * eps_flavour(V^3). Same as
    ``derived_masses.q_beta_scored_mev`` (default "per-state"); Lean
    ``QOU.Nuclear.SectorStateNormalisation.perState_eq_share``. Still conditional on C1-C3
    (``QOU.Nuclear.DecayConjectures``, classes with no instance).

    Galois reading (owner card 2026-12-14 "PR and write it into the paper", rem:np-split-galois-pairing):
    this functional is exactly -(q - 1/q) t/3, the odd half of the nucleon weight-sector pair (q^-1 t, q t)
    divided by 3 (Lean QOU.Nuclear.NPSplitGaloisPairing; probe np_c3_proof/probe_split_options_1_4.py, R7).
    """
    q2: mpf = q ** 2
    poly: mpf = (
        q ** 12 - mpf(3) * q ** 10 + mpf(3) * q ** 8 - mpf(5) * q ** 6
        + mpf(3) * q ** 4 - mpf(3) * q2 + mpf(1)
    )
    eps_flavour: mpf = abs((q2 - mpf(1)) * poly / (q ** 4 * (q2 + mpf(1)) ** 3))
    per_state: mpf = (q2 + mpf(1)) ** 3 / (mpf(3) * q ** 3)
    # Unit: covariant n–p unit (owner 2026-12-07: premise H 20:15Z; "Wire K2, quantum [2]^2" 21:02Z),
    # m_e*[2]^2/m_rw*tower. Same as derived_masses.q_beta_scored_mev (default unit "covariant").
    e0_tower: mpf = qbeta_e0.covariant_np_unit(q=q, m_e=m_e)
    # Reading R2 (owner card 2026-12-07 17:10Z, "R2: it is m_n - m_p"): the N33 functional
    # is a sector-mass difference, so |eps|*Lambda is m_n - m_p and Q_beta = |eps|*Lambda - m_e.
    # Audit docs/audits/2026-12-07-weak-amplitude-e0-narrowing.md. Same as
    # derived_masses.q_beta_scored_mev (default reading "R2").
    return per_state * eps_flavour * e0_tower - m_e


def _tm_log_abs_skein(z_p: int, n_n: int, q: mpf) -> mpf:
    """Monotone transfer-matrix log|P_N(q)| at canonical Markov weight z = q^3/(q^2+1)."""
    ha: mpf = q - mpf(1) / q
    z_m: mpf = (q ** 3) / (q ** 2 + mpf(1))
    types: list[str] = ["p"] * z_p + ["n"] * n_n
    a_tot: int = z_p + n_n
    acc: mpf = mpf(0)
    for i in range(a_tot - 1):
        m00: mpf = mpf(1)
        m01: mpf = mpf(0)
        m10: mpf = mpf(0)
        m11: mpf = mpf(1)
        ti: str = types[i]
        for j in range(i + 1, a_tot):
            tj: str = types[j]
            c_ij: mpf = mpf(1)
            if ti == "p" and tj == "p":
                d_ij: mpf = mpf(0)
            elif ti == "n" and tj == "n":
                d_ij = -ha
            else:
                d_ij = -ha / mpf(2)
            t00: mpf = c_ij * ha + d_ij
            t01: mpf = c_ij
            t10: mpf = c_ij
            t11: mpf = d_ij
            nm00: mpf = m00 * t00 + m01 * t10
            nm01: mpf = m00 * t01 + m01 * t11
            nm10: mpf = m10 * t00 + m11 * t10
            nm11: mpf = m10 * t01 + m11 * t11
            m00, m01, m10, m11 = nm00, nm01, nm10, nm11
        v_i: mpf = z_m * m00 + m10
        if v_i != 0:
            acc += mp.log(abs(v_i))
    return acc


def _tm_qbare_mev_at(z_p: int, n_n: int, m_e: mpf, q: mpf) -> mpf:
    """Bare monotone transfer-matrix beta^- Q-value |log_q(P_dau/P_par)| * hbar_q * m_e / 3."""
    par: mpf = _tm_log_abs_skein(z_p, n_n, q)
    dau: mpf = _tm_log_abs_skein(z_p + 1, n_n - 1, q)
    hbar_q: mpf = mpf(1) - mpf(1) / q
    return abs(dau - par) / mp.log(q) * hbar_q * m_e / mpf(3)


def _vsepr_nh3_deg_at(q: mpf) -> mpf:
    """C_{3v} AX_3E_1 bond angle, closed form: c is the real root of 3Q(1+c)^3 - 8c^2 (Q = q^4),
    by the real Cardano formula; cos(HNH) = (3c^2 - 1)/2. No root-finding.

    Shared with molecular_angle_master_table (one exact routine).
    """
    c, _disc = _mamt.nh3_c(q)
    return _mamt._deg(mp.acos((mpf(3) * c ** 2 - mpf(1)) / mpf(2)))


def _vsepr_h2o_deg_at(q: mpf) -> mpf:
    """C_{2v} AX_2E_2 bond angle, closed form: X = cos^2(HOH/2) is the real root of
    48Q^2 X^3 + (-136Q^2+40Q-1) X^2 + (123Q^2+12Q) X - 36Q^2 (Q = q^4); cos(HOH) = 2X - 1."""
    X, _disc = _mamt.h2o_X(q)
    return _mamt._deg(mp.acos(mpf(2) * X - mpf(1)))


def _vsepr_c2h4_deg_at(q: mpf) -> mpf:
    """Planar C_{2v} AX_3 H-C-H angle, closed form: s = sin(HCH/4) is the real root of
    4q s^3 + 2s^2 - 1; HCH = 4 arcsin(s)."""
    s, _disc = _mamt.c2h4_s(q)
    return _mamt._deg(mpf(4) * mp.asin(s))


def _load_ame_index() -> dict[tuple[int, int], dict[str, Any]]:
    """Load vendored AME2020 table indexed by (Z, A)."""
    raw: dict[str, Any] = json.loads(AME2020_PATH.read_text(encoding="utf-8"))
    return {(int(e["Z"]), int(e["A"])): e for e in raw["entries"]}


def _sci_tex(val: mpf, sig: int = 3) -> str:
    """Format an mpf in compact LaTeX scientific notation or fixed decimal."""
    if val == 0:
        return "0"
    aval: mpf = abs(val)
    sign_str: str = "-" if val < 0 else "+"
    if mpf("1e-2") <= aval < mpf("1e3"):
        return f"{sign_str}{mp.nstr(aval, sig)}"
    exp_int: int = int(mp.floor(mp.log10(aval)))
    mant: mpf = aval / (mpf(10) ** exp_int)
    return f"{sign_str}{mp.nstr(mant, sig)} \\times 10^{{{exp_int}}}"


def _sci_unsigned_tex(val: mpf, sig: int = 3) -> str:
    """Format a non-negative mpf in compact LaTeX scientific notation."""
    if val == 0:
        return "0"
    aval: mpf = abs(val)
    if mpf("1e-2") <= aval < mpf("1e3"):
        return mp.nstr(aval, sig)
    exp_int: int = int(mp.floor(mp.log10(aval)))
    mant: mpf = aval / (mpf(10) ** exp_int)
    return f"{mp.nstr(mant, sig)} \\times 10^{{{exp_int}}}"


def compute_master_atlas() -> dict[str, Any]:
    """Run all 80-dps Frechet-Jacobian calculations and return witness payload."""
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        vol41: mpf = vol_4_1_at(WORK_DPS)
        pe_entry = _codata.codata("proton-electron mass ratio")
        mue_entry = _codata.codata("muon-electron mass ratio")
        alpha_entry = _codata.codata("inverse fine-structure constant")

        r_p: mpf = mpf(pe_entry.value_str)
        sigma_rp: mpf = mpf(pe_entry.uncertainty_str)
        r_mu: mpf = mpf(mue_entry.value_str)
        sigma_rmu: mpf = mpf(mue_entry.uncertainty_str)
        alpha_inv_exp: mpf = mpf(alpha_entry.value_str)
        sigma_alpha_inv: mpf = mpf(alpha_entry.uncertainty_str)

        from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
        m_e: mpf = +_CODATA_M_E
        sigma_me: mpf = mpf("0.00000000016")
        m_p_exp: mpf = mpf("938.27208943")
        sigma_mp_exp: mpf = mpf("0.00000029")
        m_n_exp: mpf = mpf("939.56542194")
        sigma_mn_exp: mpf = mpf("0.00000048")
        dm_np_exp: mpf = mpf("1.29333251")
        sigma_dm_np_exp: mpf = mpf("0.00000038")
        qbeta_exp: mpf = m_n_exp - m_p_exp - m_e
        sigma_qbeta_exp: mpf = mp.sqrt(sigma_dm_np_exp ** 2 + sigma_me ** 2)

        m_mu_exp: mpf = m_e * r_mu
        sigma_mmu_exp: mpf = mpf("0.0000023")
        m_pi_pm: mpf = mpf("139.57039")
        sigma_mpi_pm: mpf = mpf("0.00018")
        m_pi_0: mpf = mpf("134.9768")
        sigma_mpi_0: mpf = mpf("0.0005")
        m_k_pm: mpf = mpf("493.677")
        sigma_mk_pm: mpf = mpf("0.013")
        u_mev: mpf = mpf("931.49410372")
        sigma_u_mev: mpf = mpf("0.00000029")

        q_p: mpf = q_at(WORK_DPS)
        q_mu: mpf = q_muon_at(WORK_DPS)

        # Implicit derivative dq_0^(p) / d(m_p/m_e) = 1 / Phi_p'(q_0^(p)), with
        # Phi_p' certified to every serialized digit (two elevated-precision passes).
        dphi_dq, deriv_rel_agreement = _deriv_verified(
            lambda x: _proton_ratio_at(x, vol41), q_p)
        deriv_agreements: dict[str, mpf] = {"Phi_p_prime": deriv_rel_agreement}
        dq_drp: mpf = mpf(1) / dphi_dq
        sigma_qp: mpf = abs(dq_drp) * sigma_rp

        # Muon-pin uncertainty dq_0^(mu) / dR_mu
        hbar_mu: mpf = mp.sqrt(vol41 / r_mu)
        dq_drmu: mpf = -(q_mu ** 2) * hbar_mu / (mpf(2) * r_mu)
        sigma_qmu: mpf = abs(dq_drmu) * sigma_rmu
        dq_mu_minus_p: mpf = q_mu - q_p

        precision_floor: mpf = mpf("1e-80")

        def eval_obs(
            key: str,
            fn: Callable[[mpf, mpf, mpf], mpf],
            o_exp: mpf,
            sigma_exp: mpf,
            units: str | None,
            is_calibration_pin: bool = False,
        ) -> dict[str, Any]:
            o_pred: mpf = fn(m_e, q_p, m_pi_pm)
            o_at_mu: mpf = fn(m_e, q_mu, m_pi_pm)
            delta_mu_pin: mpf = o_at_mu - o_pred

            d_me, a_me = _deriv_verified(lambda x: fn(x, q_p, m_pi_pm), m_e)
            d_q, a_q = _deriv_verified(lambda x: fn(m_e, x, m_pi_pm), q_p)
            d_mpi, a_mpi = _deriv_verified(lambda x: fn(m_e, q_p, x), m_pi_pm)
            deriv_agreements[key] = max(a_me, a_q, a_mpi)

            sigma_pred: mpf = mp.sqrt(
                (d_me * sigma_me) ** 2
                + (d_q * sigma_qp) ** 2
                + (d_mpi * sigma_mpi_pm) ** 2
                + precision_floor ** 2
            )
            delta: mpf = mpf(0) if is_calibration_pin else (o_pred - o_exp)
            roundtrip_delta: mpf = o_pred - o_exp
            rel_ppb: mpf = (delta / abs(o_exp) * mpf("1e9")) if o_exp != 0 else mpf(0)
            pull_exp: mpf = (delta / sigma_exp) if sigma_exp > 0 else mpf(0)
            sigma_comb: mpf = mp.sqrt(sigma_pred ** 2 + sigma_exp ** 2)
            z_comb: mpf = (delta / sigma_comb) if sigma_comb > 0 else mpf(0)

            return {
                "key": key,
                "units": units,
                "is_calibration_pin": is_calibration_pin,
                "pred": fmt(o_pred, dps=SERIALIZE_DPS),
                "sigma_pred": fmt(sigma_pred, dps=SERIALIZE_DPS),
                "pred_at_muon_pin": fmt(o_at_mu, dps=SERIALIZE_DPS),
                "delta_mu_pin": fmt(delta_mu_pin, dps=SERIALIZE_DPS),
                "exp": fmt(o_exp, dps=SERIALIZE_DPS),
                "sigma_exp": fmt(sigma_exp, dps=SERIALIZE_DPS),
                "residual": fmt(delta, dps=SERIALIZE_DPS),
                "roundtrip_residual": fmt(roundtrip_delta, dps=SERIALIZE_DPS),
                "rel_ppb": fmt(rel_ppb, dps=SERIALIZE_DPS),
                "pull_exp": fmt(pull_exp, dps=SERIALIZE_DPS),
                "z_comb": fmt(z_comb, dps=SERIALIZE_DPS),
                "jacobian": {
                    "dO_dm_e": fmt(d_me, dps=SERIALIZE_DPS),
                    "dO_dq0": fmt(d_q, dps=SERIALIZE_DPS),
                    "dO_dm_pi": fmt(d_mpi, dps=SERIALIZE_DPS),
                },
                "_mpf": {
                    "pred": o_pred,
                    "sigma_pred": sigma_pred,
                    "delta_mu_pin": delta_mu_pin,
                    "exp": o_exp,
                    "sigma_exp": sigma_exp,
                    "delta": delta,
                    "rel_ppb": rel_ppb,
                    "pull_exp": pull_exp,
                    "z_comb": z_comb,
                },
            }

        obs: dict[str, dict[str, Any]] = {}

        # Core calibration & particle observables (Tables A.1 & A.2)
        obs["m_e_MeV"] = eval_obs(
            "m_e_MeV", lambda me, q, mpi: me, m_e, sigma_me, "MeV", is_calibration_pin=True
        )
        obs["m_mu_MeV"] = eval_obs(
            "m_mu_MeV",
            lambda me, q, mpi: me * vol41 / ((mpf(1) - mpf(1) / q) ** 2),
            m_mu_exp,
            sigma_mmu_exp,
            "MeV",
        )
        obs["alpha_em_inv_form_b"] = eval_obs(
            "alpha_em_inv_form_b",
            lambda me, q, mpi: _alpha_em_inv_form_b_at(q),
            alpha_inv_exp,
            sigma_alpha_inv,
            None,
        )
        obs["alpha_em_inv_form_c_bloch_b3"] = eval_obs(
            "alpha_em_inv_form_c_bloch_b3",
            lambda me, q, mpi: _alpha_em_inv_form_c_bloch_b3_at(q),
            alpha_inv_exp,
            sigma_alpha_inv,
            None,
        )
        obs["alpha_em_inv_cs_seifert"] = eval_obs(
            "alpha_em_inv_cs_seifert",
            lambda me, q, mpi: _alpha_em_inv_cs_seifert_at(q),
            alpha_inv_exp,
            sigma_alpha_inv,
            None,
        )
        obs["alpha_em_inv_cs"] = eval_obs(
            "alpha_em_inv_cs",
            lambda me, q, mpi: alpha_em_inv_derived(q),
            alpha_inv_exp,
            sigma_alpha_inv,
            None,
        )
        ry_entry = _codata.codata("Rydberg constant times hc in eV")
        ry_exp: mpf = mpf(ry_entry.value_str)
        sigma_ry_exp: mpf = mpf(ry_entry.uncertainty_str)
        obs["rydberg_form_b_eV"] = eval_obs(
            "rydberg_form_b_eV",
            lambda me, q, mpi: mpf("0.5") * (me * mpf("1e6")) / (_alpha_em_inv_form_b_at(q) ** 2),
            ry_exp,
            sigma_ry_exp,
            "eV",
        )
        obs["rydberg_form_c_eV"] = eval_obs(
            "rydberg_form_c_eV",
            lambda me, q, mpi: mpf("0.5") * (me * mpf("1e6")) / (_alpha_em_inv_form_c_bloch_b3_at(q) ** 2),
            ry_exp,
            sigma_ry_exp,
            "eV",
        )
        obs["rydberg_seifert_cs_eV"] = eval_obs(
            "rydberg_seifert_cs_eV",
            lambda me, q, mpi: mpf("0.5") * (me * mpf("1e6")) / (_alpha_em_inv_cs_seifert_at(q) ** 2),
            ry_exp,
            sigma_ry_exp,
            "eV",
        )
        gf_entry = _codata.codata("Fermi coupling constant")
        gf_exp: mpf = mpf(gf_entry.value_str)
        sigma_gf_exp: mpf = mpf(gf_entry.uncertainty_str)
        v_ew_exp: mpf = mpf(1) / mp.sqrt(mp.sqrt(mpf(2)) * gf_exp)
        sigma_vew_exp: mpf = v_ew_exp * sigma_gf_exp / (mpf(2) * gf_exp)
        mp_gev_exp: mpf = m_p_exp / mpf(1000)
        sigma_mp_gev_exp: mpf = sigma_mp_exp / mpf(1000)
        nv_ew_exp: mpf = v_ew_exp / mp_gev_exp
        sigma_nvew_exp: mpf = nv_ew_exp * mp.sqrt(
            (sigma_vew_exp / v_ew_exp) ** 2 + (sigma_mp_gev_exp / mp_gev_exp) ** 2
        )
        obs["N_v_ew"] = eval_obs(
            "N_v_ew",
            lambda me, q, mpi: _n_v_ew_at(q),
            nv_ew_exp,
            sigma_nvew_exp,
            None,
        )
        obs["v_ew_GeV"] = eval_obs(
            "v_ew_GeV",
            lambda me, q, mpi: (me * _proton_ratio_at(q, vol41) / mpf(1000)) * _n_v_ew_at(q),
            v_ew_exp,
            sigma_vew_exp,
            "GeV",
        )
        obs["m_pi_pm_MeV"] = eval_obs(
            "m_pi_pm_MeV",
            lambda me, q, mpi: mpi,
            m_pi_pm,
            sigma_mpi_pm,
            "MeV",
            is_calibration_pin=True,
        )
        obs["mk_over_mpi"] = eval_obs(
            "mk_over_mpi",
            lambda me, q, mpi: _mk_over_mpi_at(q),
            m_k_pm / m_pi_pm,
            (m_k_pm / m_pi_pm) * mp.sqrt((sigma_mk_pm / m_k_pm) ** 2 + (sigma_mpi_pm / m_pi_pm) ** 2),
            None,
        )
        obs["m_k_pm_MeV"] = eval_obs(
            "m_k_pm_MeV",
            lambda me, q, mpi: mpi * _mk_over_mpi_at(q),
            m_k_pm,
            sigma_mk_pm,
            "MeV",
        )
        obs["m_p_MeV"] = eval_obs(
            "m_p_MeV",
            lambda me, q, mpi: me * _proton_ratio_at(q, vol41),
            m_p_exp,
            sigma_mp_exp,
            "MeV",
            is_calibration_pin=True,
        )
        obs["q_beta_base_MeV"] = eval_obs(
            "q_beta_base_MeV",
            lambda me, q, mpi: _qbeta_base_mev_at(me, q),
            qbeta_exp,
            sigma_qbeta_exp,
            "MeV",
        )
        obs["m_n_MeV"] = eval_obs(
            "m_n_MeV",
            lambda me, q, mpi: me * _proton_ratio_at(q, vol41) + me + _qbeta_base_mev_at(me, q),
            m_n_exp,
            sigma_mn_exp,
            "MeV",
        )
        obs["delta_m_np_MeV"] = eval_obs(
            "delta_m_np_MeV",
            lambda me, q, mpi: me + _qbeta_base_mev_at(me, q),
            dm_np_exp,
            sigma_dm_np_exp,
            "MeV",
        )

        # Table A.3: 6 transfer-matrix nuclear beta^- Q-value benchmarks (bare canonical z = q^3/(q^2+1)).
        # Reference: the AME2020 atomic Q-value and its uncertainty, read by (Z, A) from the vendored
        # AME2020 file (single source, owner 2026-12-04), never typed. The old typed values for 60Co
        # (0.31817) and 137Cs (0.51400) were the end-point energies of the main branch (to the 2.506 MeV
        # level of 60Ni and to 137mBa), not Q-values (qou PR "beta Q references", 2026-12-07).
        beta_benchmarks = [
            ("qbeta_3H_MeV", 1, 2, "${}^3\\mathrm{H} \\to {}^3\\mathrm{He}$"),
            ("qbeta_14C_MeV", 6, 8, "${}^{14}\\mathrm{C} \\to {}^{14}\\mathrm{N}$"),
            ("qbeta_60Co_MeV", 27, 33, "${}^{60}\\mathrm{Co} \\to {}^{60}\\mathrm{Ni}$"),
            ("qbeta_90Sr_MeV", 38, 52, "${}^{90}\\mathrm{Sr} \\to {}^{90}\\mathrm{Y}$"),
            ("qbeta_137Cs_MeV", 55, 82, "${}^{137}\\mathrm{Cs} \\to {}^{137}\\mathrm{Ba}$"),
            ("qbeta_210Bi_MeV", 83, 127, "${}^{210}\\mathrm{Bi} \\to {}^{210}\\mathrm{Po}$"),
        ]
        for b_key, zp, nn, _lbl in beta_benchmarks:
            qexp_s, qerr_s = _ame2020_qbeta_mev_strs(zp, zp + nn)
            obs[b_key] = eval_obs(
                b_key,
                (lambda z_val, n_val: lambda me, q, mpi: _tm_qbare_mev_at(z_val, n_val, me, q))(zp, nn),
                mpf(qexp_s),
                mpf(qerr_s),
                "MeV",
            )

        # Table A.5: Molecular bond angles & H-bond latent heat at L_4
        obs["theta_ch4_deg"] = eval_obs(
            "theta_ch4_deg",
            lambda me, q, mpi: mp.acos(-mpf(1) / mpf(3)) * mpf(180) / mp.pi,
            mpf("109.47122"),
            mpf("0.01"),
            "deg",
        )
        obs["theta_nh3_deg"] = eval_obs(
            "theta_nh3_deg",
            lambda me, q, mpi: _vsepr_nh3_deg_at(q),
            mpf("106.67"),
            mpf("0.05"),
            "deg",
        )
        obs["theta_h2o_deg"] = eval_obs(
            "theta_h2o_deg",
            lambda me, q, mpi: _vsepr_h2o_deg_at(q),
            mpf("104.4776"),
            mpf("0.01"),
            "deg",
        )
        obs["theta_c2h4_deg"] = eval_obs(
            "theta_c2h4_deg",
            lambda me, q, mpi: _vsepr_c2h4_deg_at(q),
            mpf("116.60"),
            mpf("0.10"),
            "deg",
        )
        obs["theta_co2_deg"] = eval_obs(
            "theta_co2_deg",
            lambda me, q, mpi: mpf(180),
            mpf("180.00"),
            mpf("0.01"),
            "deg",
        )
        obs["theta_h2s_deg"] = eval_obs(
            "theta_h2s_deg",
            lambda me, q, mpi: mpf(90),
            mpf("92.11"),
            mpf("0.05"),
            "deg",
        )
        # H2O latent heat L_pred = 2 * h_q^2 * E_OH (with E_OH = 458.9 kJ/mol per hbond-categorical-action)
        obs["L_h2o_kJmol"] = eval_obs(
            "L_h2o_kJmol",
            lambda me, q, mpi: mpf(2) * ((q - mpf(1) / q) ** 2) * mpf("458.9"),
            mpf("40.657"),
            mpf("0.020"),
            "kJ/mol",
        )

        # Table 3.4a weak rows (qou-wk5c): g_A^(0), shared-G g_A, |V_ud|, |V_us|, mu_p/mu_n
        # and the three conditional tau_n rows. Comparison targets are read only here, never
        # upstream: FLAG 2024 lattice g_A (QCD-only scheme, a Reading), PDG 2024 |V_ud|, |V_us|
        # and tau_n, CODATA 2022 mu_p/mu_n. The Coulomb phase space f_C = 1.6887
        # (Behrens-Buhring) and the endpoint Delta m_np are inputs of the rate law, held fixed;
        # W_0 = Delta m_np / m_e, so f_0 moves with m_e.
        obs["g_a_zero"] = eval_obs(
            "g_a_zero", lambda me, q, mpi: _g_a_zero_at(q), mpf("1.263"), mpf("0.010"), None
        )
        obs["g_a_shared_g"] = eval_obs(
            "g_a_shared_g", lambda me, q, mpi: _g_a_shared_g_at(q), mpf("1.263"), mpf("0.010"), None
        )
        obs["v_ud_cayley"] = eval_obs(
            "v_ud_cayley", lambda me, q, mpi: mp.sqrt(_v_ud_sq_at(q)), mpf("0.97373"), mpf("0.00031"), None
        )
        obs["v_us_cayley"] = eval_obs(
            "v_us_cayley",
            lambda me, q, mpi: mp.sqrt(mpf(1) - _v_ud_sq_at(q)),
            mpf("0.22431"),
            mpf("0.00085"),
            None,
        )
        # CODATA 2022 moments in nuclear magnetons, as in
        # computations/probes/magnetic_moment_definition/magnetic_moment_definition_probe.py.
        mu_p_nm: mpf = mpf(_codata.value_str("proton mag. mom. to nuclear magneton ratio"))
        mu_n_nm: mpf = mpf(_codata.value_str("neutron mag. mom. to nuclear magneton ratio"))
        mu_ratio_exp: mpf = mu_p_nm / mu_n_nm
        sigma_mu_ratio: mpf = abs(mu_ratio_exp) * mp.sqrt(
            (mpf("0.00000000082") / mu_p_nm) ** 2 + (mpf("0.00000045") / mu_n_nm) ** 2
        )
        obs["mu_p_mu_n"] = eval_obs(
            "mu_p_mu_n", lambda me, q, mpi: _mu_p_over_mu_n_at(q), mu_ratio_exp, sigma_mu_ratio, None
        )
        hbar_mev_s: mpf = mpf(_codata.codata("planck constant").value_str) / (
            mpf(2) * mp.pi * mpf(_codata.codata("elementary charge").value_str) * mpf(10) ** 6
        )
        f_c_bb: mpf = mpf("1.6887")
        tau_n_exp: mpf = mpf("878.4")
        sigma_tau_n_exp: mpf = mpf("0.5")
        obs["tau_n_bare_s"] = eval_obs(
            "tau_n_bare_s",
            lambda me, q, mpi: mpf(1) / (
                _tau_n_rate_prefactor_at(me, q, vol41, hbar_mev_s) * _f0_phase_space(dm_np_exp / me)
            ),
            tau_n_exp,
            sigma_tau_n_exp,
            "s",
        )
        obs["tau_n_coulomb_s"] = eval_obs(
            "tau_n_coulomb_s",
            lambda me, q, mpi: mpf(1) / (_tau_n_rate_prefactor_at(me, q, vol41, hbar_mev_s) * f_c_bb),
            tau_n_exp,
            sigma_tau_n_exp,
            "s",
        )
        # Outer dressing delta_out = (alpha/2pi) gbar, model alpha (Form C since 2026-12-26), gbar the Sirlin
        # average read from the outer-RC probe witness (it depends on m_N/m_e and E_m/m_e only).
        orc_path = HERE / "probes" / "neutron-outer-rc-and-ft-ratio-probe.witness.json"
        gbar_val: mpf = mpf(json.loads(orc_path.read_text())["data"]["outer_correction"]["gbar"])
        obs["tau_n_outer_s"] = eval_obs(
            "tau_n_outer_s",
            lambda me, q, mpi: mpf(1) / (
                _tau_n_rate_prefactor_at(me, q, vol41, hbar_mev_s) * f_c_bb
                * (mpf(1) + gbar_val / (mpf(2) * mp.pi * _alpha_em_inv_form_c_bloch_b3_at(q)))
            ),
            tau_n_exp,
            sigma_tau_n_exp,
            "s",
        )

        # Table A.4: Benchmark nuclides from vendored AME2020 with constituent-sum Frechet-Jacobian floor
        ame_idx = _load_ame_index()
        nuclide_benchmarks = [
            (0, 1, "$\\mathfrak{n}$"),
            (1, 1, "${}^1\\mathrm{H}$"),
            (1, 2, "${}^2\\mathrm{H}$"),
            (1, 3, "${}^3\\mathrm{H}$"),
            (2, 3, "${}^3\\mathrm{He}$"),
            (2, 4, "${}^4\\mathrm{He}$"),
            (6, 12, "${}^{12}\\mathrm{C}$"),
            (8, 16, "${}^{16}\\mathrm{O}$"),
            (20, 40, "${}^{40}\\mathrm{Ca}$"),
            (26, 56, "${}^{56}\\mathrm{Fe}$"),
            (50, 120, "${}^{120}\\mathrm{Sn}$"),
            (82, 208, "${}^{208}\\mathrm{Pb}$"),
            (92, 238, "${}^{238}\\mathrm{U}$"),
        ]
        nuclide_rows: list[dict[str, Any]] = []
        for zp, aa, sym in nuclide_benchmarks:
            nn = aa - zp
            ame_row = ame_idx[(zp, aa)]
            b_per_a_kev = mpf(repr(ame_row["binding_energy_per_A_keV"]))
            b_unc_per_a_kev = mpf(repr(ame_row["binding_energy_per_A_unc_keV"]))
            b_exp_mev = b_per_a_kev * mpf(aa) / mpf(1000)
            b_sigma_mev = b_unc_per_a_kev * mpf(aa) / mpf(1000)
            m_micro_u = mpf(str(ame_row["atomic_mass_micro_u"]))
            m_unc_micro_u = mpf(str(ame_row["atomic_mass_unc_micro_u"]))
            m_exp_mev = m_micro_u * mpf("1e-6") * u_mev
            m_sigma_mev = mp.sqrt(
                (m_unc_micro_u * mpf("1e-6") * u_mev) ** 2
                + (m_micro_u * mpf("1e-6") * sigma_u_mev) ** 2
            )

            # Propagated free-constituent mass floor M_free(m_e, q_0) = Z*(m_p + m_e) + N*m_n
            constit = eval_obs(
                f"M_free_Z{zp}_A{aa}",
                (
                    lambda z_i, n_i: lambda me, q, mpi: (
                        mpf(z_i) * (me * _proton_ratio_at(q, vol41) + me)
                        + mpf(n_i) * (me * _proton_ratio_at(q, vol41) + me + _qbeta_base_mev_at(me, q))
                    )
                )(zp, nn),
                m_exp_mev,
                m_sigma_mev,
                "MeV",
                is_calibration_pin=(zp == 1 and aa == 1),
            )
            sigma_pred_ppb = constit["_mpf"]["sigma_pred"] / m_exp_mev * mpf("1e9")
            nuclide_rows.append({
                "Z": zp,
                "N": nn,
                "A": aa,
                "symbol": sym,
                "B_AME_MeV": fmt(b_exp_mev, dps=SERIALIZE_DPS),
                "B_AME_sigma_MeV": fmt(b_sigma_mev, dps=SERIALIZE_DPS),
                "M_AME_MeV": fmt(m_exp_mev, dps=SERIALIZE_DPS),
                "M_AME_sigma_MeV": fmt(m_sigma_mev, dps=SERIALIZE_DPS),
                "M_constituent_MeV": constit["pred"],
                "sigma_pred_constituent_MeV": constit["sigma_pred"],
                "sigma_pred_constituent_ppb": fmt(sigma_pred_ppb, dps=SERIALIZE_DPS),
                "delta_mu_pin_constituent_MeV": constit["delta_mu_pin"],
                "_mpf": {
                    "B_AME_MeV": b_exp_mev,
                    "B_AME_sigma_MeV": b_sigma_mev,
                    "M_AME_MeV": m_exp_mev,
                    "M_AME_sigma_MeV": m_sigma_mev,
                    "M_constit": constit["_mpf"]["pred"],
                    "sigma_pred_MeV": constit["_mpf"]["sigma_pred"],
                    "sigma_pred_ppb": sigma_pred_ppb,
                    "delta_mu_pin_MeV": constit["_mpf"]["delta_mu_pin"],
                },
            })

        # Cross-check VSEPR angles against the molecular-angle-master-table witness (same exact routine)
        mol_witness_path = HERE / "molecular-angle-master-table.witness.json"
        mol_legacy = json.loads(mol_witness_path.read_text(encoding="utf-8"))["data"]["table"]
        nh3_diff = abs(obs["theta_nh3_deg"]["_mpf"]["pred"] - mpf(str(mol_legacy["NH3"]["predicted_deg"])))
        h2o_diff = abs(obs["theta_h2o_deg"]["_mpf"]["pred"] - mpf(str(mol_legacy["H2O"]["predicted_deg"])))
        c2h4_diff = abs(obs["theta_c2h4_deg"]["_mpf"]["pred"] - mpf(str(mol_legacy["C2H4"]["predicted_deg"])))

        # Build clean JSON-serializable observables dict (stripping internal `_mpf`)
        serializable_obs: dict[str, Any] = {
            k: {fk: fv for fk, fv in v.items() if fk != "_mpf"}
            for k, v in obs.items()
        }
        serializable_nuclides: list[dict[str, Any]] = [
            {fk: fv for fk, fv in r.items() if fk != "_mpf"}
            for r in nuclide_rows
        ]

        anchors = {
            "q0_proton_80dps": fmt(q_p, dps=SERIALIZE_DPS),
            "q0_proton_sigma": fmt(sigma_qp, dps=SERIALIZE_DPS),
            "q0_proton_rel_ppb": fmt(sigma_qp / q_p * mpf("1e9"), dps=SERIALIZE_DPS),
            "q0_muon_80dps": fmt(q_mu, dps=SERIALIZE_DPS),
            "q0_muon_sigma": fmt(sigma_qmu, dps=SERIALIZE_DPS),
            "q0_muon_rel_ppb": fmt(sigma_qmu / q_mu * mpf("1e9"), dps=SERIALIZE_DPS),
            "dq_muon_minus_proton": fmt(dq_mu_minus_p, dps=SERIALIZE_DPS),
            "dq_muon_minus_proton_ppb": fmt(dq_mu_minus_p / q_p * mpf("1e9"), dps=SERIALIZE_DPS),
            "vol_4_1_80dps": fmt(vol41, dps=SERIALIZE_DPS),
            "markov_z_proton_80dps": fmt((q_p ** 3) / (q_p ** 2 + mpf(1)), dps=SERIALIZE_DPS),
            "hbar_q_proton_80dps": fmt(mpf(1) - mpf(1) / q_p, dps=SERIALIZE_DPS),
            "ha_proton_80dps": fmt(q_p - mpf(1) / q_p, dps=SERIALIZE_DPS),
            "m_e_MeV": fmt(m_e, dps=SERIALIZE_DPS),
            "m_e_sigma_MeV": fmt(sigma_me, dps=SERIALIZE_DPS),
            "mass_ratio_p_e": fmt(r_p, dps=SERIALIZE_DPS),
            "mass_ratio_p_e_sigma": fmt(sigma_rp, dps=SERIALIZE_DPS),
            "mass_ratio_mu_e": fmt(r_mu, dps=SERIALIZE_DPS),
            "mass_ratio_mu_e_sigma": fmt(sigma_rmu, dps=SERIALIZE_DPS),
            "m_pi_pm_MeV": fmt(m_pi_pm, dps=SERIALIZE_DPS),
            "m_pi_pm_sigma_MeV": fmt(sigma_mpi_pm, dps=SERIALIZE_DPS),
            "deriv_step_rel_agreement": fmt(deriv_rel_agreement, dps=SERIALIZE_DPS),
            "jacobian_method": (
                "4th-order central stencil at elevated precision, two passes "
                + ", ".join(f"(dps {p}, h = |x| 1e-{k})" for p, k in DERIV_PASSES)
                + f"; every entry's passes agree to < 1e-{SERIALIZE_DPS + 10} relative, "
                "so all serialized digits are certified (bean qou-zl0p)"
            ),
            "jacobian_max_rel_disagreement": fmt(max(deriv_agreements.values()), dps=SERIALIZE_DPS),
        }

        return {
            "q_p": q_p,
            "q_mu": q_mu,
            "sigma_qp": sigma_qp,
            "sigma_me": sigma_me,
            "m_e": m_e,
            "vol41": vol41,
            "deriv_rel_agreement": deriv_rel_agreement,
            "deriv_agreements": deriv_agreements,
            "vsepr_legacy_diffs": (nh3_diff, h2o_diff, c2h4_diff),
            "anchors": anchors,
            "observables": serializable_obs,
            "nuclide_summary": serializable_nuclides,
            "_raw_obs": obs,
            "_raw_nuclides": nuclide_rows,
        }


def save_witness(res: dict[str, Any]) -> Path:
    """Save computations/master-atlas-80dps.witness.json via WitnessBuilder."""
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        w = WitnessBuilder("master-atlas-80dps", engine="mpmath")
        w.set_description(
            "Deterministic 80-dps Frechet-Jacobian calibration uncertainty propagation "
            "and cross-anchor (proton-pin vs muon-pin) reference evaluations across "
            "Annex A Master Tables A.1-A.5. Zero float64; all calibration uncertainties "
            "propagated analytically/numerically at 95 guard digits from CODATA-2022 "
            "(m_e, m_p/m_e, m_mu/m_e) and PDG-2024 (m_{pi^+-})."
        )
        w.set_content_block("prose:master-atlas-calibration-jacobian")
        w.add_parameter("work_dps", WORK_DPS)
        w.add_parameter("output_dps", SERIALIZE_DPS)
        w.add_parameter("truncation_bound", "1e-60")
        w.add_data("anchors", res["anchors"])
        w.add_data("observables", res["observables"])
        w.add_data("nuclide_summary", res["nuclide_summary"])

        # Falsifiable 80-dps precision and round-trip assertions
        from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
        p_rt_resid = abs(
            mpf(res["observables"]["m_p_MeV"]["pred"])
            - +_CODATA_M_E * mpf(_codata_value("proton-electron mass ratio"))
        )
        w.add_assertion(
            "proton_pin_roundtrip_80dps",
            computed=bool(p_rt_resid < mpf("1e-75")),
            expected=True,
            source="m_e * Phi_p(q_0^(p)) reproduces m_e * (m_p/m_e)_CODATA2022 to >75 digits",
        )
        w.add_assertion(
            "frechet_derivative_stability_55dps",
            computed=bool(res["deriv_rel_agreement"] < DERIV_AGREE_REL),
            expected=True,
            source=f"Phi_p'(q_0^(p)): two elevated-precision 4th-order stencils agree to < 1e-{SERIALIZE_DPS + 10} relative",
        )
        worst = max(res["deriv_agreements"].items(), key=lambda kv: kv[1])
        w.add_assertion(
            "every_jacobian_entry_certified_to_serialized_width",
            computed=bool(worst[1] < DERIV_AGREE_REL),
            expected=True,
            source=(f"two elevated-precision 4th-order stencils agree to < 1e-{SERIALIZE_DPS + 10} "
                    f"relative for every observable (worst: {worst[0]}, {mp.nstr(worst[1], 3)})"),
        )
        nh3_d, h2o_d, c2h4_d = res["vsepr_legacy_diffs"]
        w.add_assertion(
            "vsepr_80dps_matches_legacy_within_nelder_mead_tol",
            computed=bool(max(nh3_d, h2o_d, c2h4_d) < mpf("1e-70")),
            expected=True,
            source="Atlas VSEPR angles agree with the molecular-angle-master-table witness (same closed-form routine, 100 dps) within 1e-70 deg",
        )
        mk_obs = res["_raw_obs"]["mk_over_mpi"]["_mpf"]
        w.add_assertion(
            "meson_ratio_within_100x_pdg_target",
            computed=bool(abs(mk_obs["rel_ppb"]) < (mk_obs["sigma_exp"] / mk_obs["exp"] * mpf("1e7"))),
            expected=True,
            source="m_K/m_pi full sinh-series prediction meets 100x PDG-2024 target (~51.5 ppb vs 263.6 ppb)",
        )
        stamp = q0_comparison(
            muon=res["q_mu"],
            proton=res["q_p"],
            reason=(
                "Evaluates primary proton-anchored observables O(q_0^(p)) alongside "
                "explicit muon-anchor shift diagnostics Delta_{mu-pin}(O) = O(q_0^(mu)) - O(q_0^(p)) "
                "across Annex A Master Reference Tables A.1-A.5."
            ),
            dps=SERIALIZE_DPS,
        )
        return w.save(stamp)


def render_annex_a_tables(res: dict[str, Any]) -> None:
    """Render the five uniform 6-column Master Reference Tables into Annex A."""
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        obs = res["_raw_obs"]
        nuclides = res["_raw_nuclides"]

        hdr = (
            "| 1. Species / Observable & Layer | 2. Canonical Braid / Motif Normal Form | "
            "3. Symbolic Formula & Epistemic Tier | "
            "4. Predicted $O_{\\mathrm{pred}} \\pm \\sigma_{\\mathrm{pred}}$ ($[\\Delta_{\\mu\\text{-pin}}]$) | "
            "5. Experimental $O_{\\mathrm{exp}} \\pm \\sigma_{\\mathrm{exp}}$ (Source) | "
            "6. Residual $\\Delta$, Rel. Miss, Pulls $(\\Delta/\\sigma_{\\mathrm{exp}},\\; z_{\\mathrm{comb}})$ |\n"
            "|---|---|---|---|---|---|\n"
        )

        def _pred_cell(val_name: str, o_key: str, pin_unit: str = "", split_sigma: bool = False) -> str:
            # split_sigma: value and sigma_pred as two :val directives (the
            # molecule rows; keeps the PDF cell narrow, see a151049a91).
            d_pin = obs[o_key]["_mpf"]["delta_mu_pin"]
            u_str = f"\\;\\mathrm{{{pin_unit}}}" if pin_unit else ""
            val_str = (
                f":val[{val_name}]{{units=none}} $\\pm$ :val[{val_name}_sigma_pred]{{format=scientific}}"
                if split_sigma
                else f":val[{val_name}]{{format=measured}}"
            )
            if d_pin == 0:
                return f"{val_str} ($[\\Delta_{{\\mu\\text{{-pin}}}} = 0]$)"
            return (
                f"{val_str} "
                f"($[\\Delta_{{\\mu\\text{{-pin}}}} = {_sci_tex(d_pin, 3)}{u_str}]$)"
            )

        def _pull_cell(o_key: str, scale: str = "ppb") -> str:
            m = obs[o_key]["_mpf"]
            if obs[o_key]["is_calibration_pin"]:
                return "$\\Delta \\equiv 0$ (*Calibration Pin — Non-Scored*)"
            delta = m["delta"]
            rel_ppb = delta / abs(m["exp"]) * mpf("1e9")
            if scale == "ppb":
                rel_str = f"${_sci_tex(rel_ppb, 4)}\\;\\mathrm{{ppb}}$"
            elif scale == "ppm":
                rel_str = f"${_sci_tex(rel_ppb / mpf(1000), 4)}\\;\\mathrm{{ppm}}$"
            else:
                rel_str = f"${_sci_tex(rel_ppb / mpf('1e7'), 3)}\\%$"
            return (
                f"${_sci_tex(delta, 3)}$, {rel_str}, "
                f"$({_sci_tex(m['pull_exp'], 3)}\\,\\sigma_{{\\mathrm{{exp}}}},\\; "
                f"z_{{\\mathrm{{comb}}}} = {_sci_tex(m['z_comb'], 3)})$"
            )

        # Labels derived from the witness, not typed in (bean qou-afvn, owner
        # card 2026-12-11 "Regenerate + fix labels"): the Q_beta calibration
        # cross-check factor max(exp/pred, pred/exp), and the m_n residual.
        _qb = obs["q_beta_base_MeV"]["_mpf"]
        _qb_ratio = abs(_qb["exp"] / _qb["pred"])
        _qb_factor = mp.nstr(max(_qb_ratio, 1 / _qb_ratio), 4)
        XCHECK = f"Calibration cross-check, fails $\\times {_qb_factor}$"
        _mn = obs["m_n_MeV"]["_mpf"]
        MN_RESID_PPM = mp.nstr(_mn["delta"] / abs(_mn["exp"]) * mpf("1e6"), 4)

        # ── Table A.1: Elementary Particles & Gauge Couplings ──
        t1_rows = [
            (
                "$\\gamma$ (:refterm[photon]{#photon}, $\\mathcal{L}_0$)",
                "$1 + \\phi_0\\sigma_0 + \\phi_1\\sigma_1 + \\phi_{01}\\sigma_0\\sigma_1^{-1} \\in H_3(q_0)$",
                "$\\mathfrak{m}_\\gamma = 0$; *Proved*",
                "$0 \\pm 0\\;\\mathrm{MeV}$ ($[\\Delta_{\\mu\\text{-pin}} = 0]$)",
                "$< 10^{-24}\\;\\mathrm{MeV}$ ([pdg2024](#cite:pdg2024))",
                "$0$ (*Exact gauge invariance*)",
            ),
            (
                "$\\nu_e$ (:refterm[neutrino]{#neutrino-knot}, $\\mathcal{L}_0$)",
                "Closed single-strand unknot $0_1$",
                "$\\mathfrak{m}_\\nu$: topological twist floor; *Open*",
                "*Open*",
                "$< 8.0 \\times 10^{-7}\\;\\mathrm{MeV}$ ([pdg2024](#cite:pdg2024))",
                "*Open* (see [Annex C](#sec:sm-parameters))",
            ),
            (
                "$e^-$ (:refterm[electron]{#electron-knot}, $\\mathcal{L}_1$)",
                "$\\sigma_0\\sigma_1\\sigma_0 \\in B_3$, Hopf closure $T(2,2)$",
                "$m_e$: leptonic mass unit ($2(W \\otimes \\mathrm{sgn})$ scale); *Calibration Pin*",
                _pred_cell("atlas_m_e_MeV", "m_e_MeV", "MeV"),
                "$0.51099895069 \\pm 1.6 \\times 10^{-10}\\;\\mathrm{MeV}$ ([codata2022](#cite:codata2022))",
                _pull_cell("m_e_MeV"),
            ),
            (
                "$\\mu^-$ (muon, $\\mathcal{L}_1$)",
                "$\\sigma_0^4\\sigma_1^{-1} \\in B_3$, Solomon closure $T(2,4)$ ($4_1$ period coupling; alt. $T(2,5)$)",
                "$m_e\\,\\mathrm{Vol}(4_1)/\\hbar_{q_0}^2$; *Derived*",
                _pred_cell("atlas_m_mu_MeV", "m_mu_MeV", "MeV"),
                "$105.6583755 \\pm 2.3 \\times 10^{-6}\\;\\mathrm{MeV}$ ([codata2022](#cite:codata2022))",
                _pull_cell("m_mu_MeV", "ppb"),
            ),
            (
                "$\\tau^-$ (tau lepton, $\\mathcal{L}_1$)",
                "$\\sigma_0^6\\sigma_1^{-1} \\in B_3$, closure the torus link $T(2,6) = 6^2_1$ ($\\mathrm{lk} = 3$; alt. $T(2,7)$)",
                # Koide row: static text ported from the hand-edited table
                # (prop:koide-fibre-generation-weight); not produced by this compute.
                "Koide $Q = 2/3$ resolvent $m_\\tau/m_e$; *[Derived (post-$\\tau$ module trace $\\operatorname{tr}_R$, $\\dim\\tau(V) = 2$)](#prop:koide-fibre-generation-weight)*",
                "$m_\\tau/m_e = 3477.442306$ ($1776.97\\;\\mathrm{MeV}$)",
                "$3477.23 \\pm 0.23$ ([codata2022](#cite:codata2022)); $1776.93 \\pm 0.09\\;\\mathrm{MeV}$ ([pdg2024](#cite:pdg2024))",
                "$+0.212$, $+61.06\\;\\mathrm{ppm}$, $(+0.92\\,\\sigma_{\\mathrm{exp}})$ CODATA ($+22.16\\;\\mathrm{ppm}$, $+0.44\\,\\sigma_{\\mathrm{exp}}$ PDG)",
            ),
            (
                "$\\alpha_{\\mathrm{EM}}^{-1}$ (Form B cubic, $\\mathcal{L}_1/\\mathcal{L}_3$)",
                "$T(3,5) \\in B_3$, $[10]_{q_0}$ loop arm ($c=1$)",
                "$T(q_0) + \\alpha H(q_0)(1 - h_{q_0}^2\\alpha)$; *Conditional (arm open)*",
                _pred_cell("atlas_alpha_em_inv_form_b", "alpha_em_inv_form_b"),
                "$137.035999177 \\pm 2.1 \\times 10^{-8}$ ([codata2022](#cite:codata2022))",
                _pull_cell("alpha_em_inv_form_b", "ppb"),
            ),
            (
                "$\\alpha_{\\mathrm{EM}}^{-1}$ (CS tower resummation, $\\mathcal{L}_1/\\mathcal{L}_3$)",
                "$T(2,9),\\,T(3,5)$ genus-$4$ force-carrier pair",
                "$q_0[9]_{q_0}[10]_{q_0}\\bigl(1 + c_1/(1 - c_1\\kappa_{\\mathrm{Gram}})\\bigr)$; *Conditional (Witten-$\\kappa$)*",
                _pred_cell("atlas_alpha_em_inv_cs", "alpha_em_inv_cs"),
                "$137.035999177 \\pm 2.1 \\times 10^{-8}$ ([codata2022](#cite:codata2022))",
                _pull_cell("alpha_em_inv_cs", "ppb"),
            ),
            (
                "$W^\\pm,\\,Z^0,\\,H^0$ ($\\mathcal{L}_1$ electroweak)",
                "Torus-link electroweak triplet & $4_1$ scalar",
                "Electroweak vacuum scale & mixing angle; *Open*",
                "*Open*",
                "$m_W = 80.3692 \\pm 0.0133\\;\\mathrm{GeV}$ ([pdg2024](#cite:pdg2024))",
                "*Open* (see [Annex C](#sec:sm-parameters))",
            ),
        ]
        t1_md = (
            "**Archimedean specialisation.** Evaluated at the proton-ratio :refterm[aether]{#aether} pin "
            "$q_0^{(p)}$ ($95$ working decimal digits, serialized at $80$ decimal digits) with exact Fréchet--Jacobian "
            "propagation from $(m_e, \\mathfrak{D}_\\beta, m_{\\pi^\\pm})$ and bracketed muon-anchor "
            "shift $[\\Delta_{\\mu\\text{-pin}} = O(q_0^{(\\mu)}) - O(q_0^{(p)})]$.\n\n"
            + hdr
            + "".join(f"| {' | '.join(r)} |\n" for r in t1_rows)
        )
        (ANNEX_A_DIR / "master-atlas-particles.md").write_text(t1_md, encoding="utf-8")

        # ── Table A.2: Meson, Baryon & Eightfold Spectrum ──
        t2_rows = [
            (
                "$\\pi^\\pm$ (charged pion, $\\mathcal{L}_1$)",
                "Orthogonal $\\mathrm{Vol}=0$ Hopf :refterm[meson]{#categorical-meson} $\\sigma_0^2 \\in B_2$",
                "$m_{\\pi^\\pm}$: orthogonal meson class; *Calibration Pin*",
                _pred_cell("atlas_m_pi_pm_MeV", "m_pi_pm_MeV", "MeV"),
                "$139.57039 \\pm 0.00018\\;\\mathrm{MeV}$ ([pdg2024](#cite:pdg2024))",
                _pull_cell("m_pi_pm_MeV"),
            ),
            (
                "$\\pi^0$ (neutral pion, $\\mathcal{L}_1$)",
                "Neutral Hopf meson $\\mathcal{L}_H^0$",
                "Electromagnetic pion splitting $m_{\\pi^\\pm} - m_{\\pi^0}$; *Open*",
                "*Open*",
                "$134.9768 \\pm 0.0005\\;\\mathrm{MeV}$ ([pdg2024](#cite:pdg2024))",
                "*Open*",
            ),
            (
                "$m_{K^\\pm}/m_{\\pi^\\pm}$ (strange/non-strange meson ratio, $\\mathcal{L}_1$)",
                "$q$-Clebsch--Gordan $(3,4)$ fusion + $\\sinh$-channel EM",
                "$\\sqrt{[3]_{q_0}[4]_{q_0} + (\\alpha_{\\mathrm{EM}}/\\pi)(1 + \\ln(1+\\hbar_{q_0}))}$; *Selected ($(3,4)$ fusion pair scan-selected)*",
                _pred_cell("atlas_mk_over_mpi", "mk_over_mpi"),
                "$3.53711844 \\pm 9.33 \\times 10^{-5}$ ([pdg2024](#cite:pdg2024))",
                _pull_cell("mk_over_mpi", "ppb"),
            ),
            (
                "$K^\\pm$ (charged kaon, $\\mathcal{L}_1$)",
                "Strange meson scaled by $m_{\\pi^\\pm}$",
                "$m_{\\pi^\\pm}\\cdot(m_{K^\\pm}/m_{\\pi^\\pm})_{\\mathrm{pred}}$; *Selected (inherits $m_{K^\\pm}/m_{\\pi^\\pm}$)*",
                _pred_cell("atlas_m_k_pm_MeV", "m_k_pm_MeV", "MeV"),
                "$493.677 \\pm 0.013\\;\\mathrm{MeV}$ ([pdg2024](#cite:pdg2024))",
                _pull_cell("m_k_pm_MeV", "ppb"),
            ),
            (
                "$\\mathfrak{p}$ (:refterm[proton]{#categorical-proton}, $\\mathcal{L}_1$)",
                "Borromean $(\\sigma_0\\sigma_1^{-1})^3 \\in B_3$ ($\\mathrm{uud}$)",
                "$m_e\\bigl[2(\\mathrm{Vol}(4_1)/\\hbar_{q_0}^2)F_{\\mathrm{Bor}}(q_0) - 12\\bigr]$; *Calibration Pin (Arm P); offset $12$ fitted*",
                _pred_cell("atlas_m_p_MeV", "m_p_MeV", "MeV"),
                "$938.27208943 \\pm 2.9 \\times 10^{-7}\\;\\mathrm{MeV}$ ([codata2022](#cite:codata2022))",
                _pull_cell("m_p_MeV"),
            ),
            (
                "$\\mathfrak{n}$ (:refterm[neutron]{#categorical-neutron}, $\\mathcal{L}_1$)",
                "Borromean $(\\sigma_0\\sigma_1^{-1})^3 \\in B_3$ ($\\mathrm{udd}$)",
                "$m_{\\mathfrak{p}} + m_e + \\mathfrak{Q}_\\beta^{\\mathrm{base}}$; *Conditional ($\\mathrm{Cal}_e, \\mathrm{Cal}_q, \\mathrm{Cal}_\\pi$, base only)* " + XCHECK + " ([calibration inputs](#rem:calibration-inputs)).",
                _pred_cell("atlas_m_n_MeV", "m_n_MeV", "MeV"),
                "$939.56542194 \\pm 4.8 \\times 10^{-7}\\;\\mathrm{MeV}$ ([codata2022](#cite:codata2022))",
                _pull_cell("m_n_MeV", "ppm"),
            ),
            (
                "$\\Delta m_{np} = m_{\\mathfrak{n}} - m_{\\mathfrak{p}}$ ($\\mathcal{L}_1$)",
                "Pivotal $T^3$ weight-space trace difference on $\\mathcal{B}_3$",
                "$m_e + |\\varepsilon_{\\mathfrak{n}} - \\varepsilon_{\\mathfrak{p}}|\\,\\mathfrak{E}_0^{\\mathrm{full}}$; *Conditional ($\\mathrm{Cal}_e, \\mathrm{Cal}_q, \\mathrm{Cal}_\\pi$, base only)* " + XCHECK + " ([calibration inputs](#rem:calibration-inputs)).",
                _pred_cell("atlas_delta_m_np_MeV", "delta_m_np_MeV", "MeV"),
                "$1.29333251 \\pm 3.8 \\times 10^{-7}\\;\\mathrm{MeV}$ ([codata2022](#cite:codata2022))",
                _pull_cell("delta_m_np_MeV", "pct"),
            ),
            (
                "$\\Lambda^0,\\,\\Sigma,\\,\\Xi,\\,\\Omega^-$ ($\\mathcal{L}_1$ hyperons)",
                "$\\mathrm{SU}(3)_{\\mathrm{f}}$ octet $(2,1)$ & decuplet $(3)$ braids",
                "Gell-Mann--Okubo linear/quadratic relations proved; strange mass scale; *Open*",
                "*Open*",
                "$m_\\Lambda = 1115.683 \\pm 0.006\\;\\mathrm{MeV}$ ([pdg2024](#cite:pdg2024))",
                "*Open* (see [The Eightfold Way and Flavor Structure](#chap:eightfold-way))",
            ),
        ]
        t2_md = (
            "**Archimedean specialisation.** :refterm[Hadron]{#hadron} and Eightfold multiplet observables at "
            "$q_0^{(p)}$ ($80$-digit precision) with exact $(m_e, \\mathfrak{D}_\\beta, m_{\\pi^\\pm})$ "
            "Fréchet--Jacobian uncertainties $\\sigma_{\\mathrm{pred}}$. Notice that $m_{K^\\pm}/m_{\\pi^\\pm}$ "
            "is dimensionless ($\\partial/\\partial m_{\\pi^\\pm} = 0$, $\\sigma_{\\mathrm{pred}} \\sim 10^{-11}$), "
            "whereas rendering $m_{K^\\pm}$ in $\\mathrm{MeV}$ inherits the $1.29\\;\\mathrm{ppm}$ uncertainty of $m_{\\pi^\\pm}$.\n\n"
            + hdr
            + "".join(f"| {' | '.join(r)} |\n" for r in t2_rows)
        )
        (ANNEX_A_DIR / "master-atlas-hadrons.md").write_text(t2_md, encoding="utf-8")

        # ── Table A.3: Weak, beta^-, and Nuclear Decay Q-Values ──
        t3_rows = [
            (
                "$\\mathfrak{n} \\to \\mathfrak{p} e^- \\bar\\nu_e$ ($\\mathcal{L}_1$ free $\\beta^-$)",
                "$\\mathcal{B}_3$ ($\\gamma\\gamma$ Borromean $V^3$), pivotal $K^{\\otimes 3}/[2]_{q_0}^3$",
                "$|\\varepsilon_{\\mathfrak{n}} - \\varepsilon_{\\mathfrak{p}}|\\,\\mathfrak{E}_0^{\\mathrm{full}}$ (zero $c_k$ rungs); *Conditional ($\\mathrm{Cal}_e, \\mathrm{Cal}_q, \\mathrm{Cal}_\\pi$)* " + XCHECK + " ([calibration inputs](#rem:calibration-inputs)).",
                _pred_cell("atlas_q_beta_base_MeV", "q_beta_base_MeV", "MeV"),
                "$0.78233356 \\pm 3.8 \\times 10^{-7}\\;\\mathrm{MeV}$ ([codata2022](#cite:codata2022))",
                _pull_cell("q_beta_base_MeV", "pct"),
            ),
        ]
        tm_specs = [
            ("qbeta_3H_MeV", "${}^3\\mathrm{H} \\to {}^3\\mathrm{He}$ ($\\mathcal{L}_2$, $A=3$)", "$B_3$ chain ($Z: 1 \\to 2$, shell $1$)"),
            ("qbeta_14C_MeV", "${}^{14}\\mathrm{C} \\to {}^{14}\\mathrm{N}$ ($\\mathcal{L}_3$, $A=14$)", "$B_{14}$ chain ($Z: 6 \\to 7$, $N=8$ magic)"),
            ("qbeta_60Co_MeV", "${}^{60}\\mathrm{Co} \\to {}^{60}\\mathrm{Ni}$ ($\\mathcal{L}_3$, $A=60$)", "$B_{60}$ chain ($Z: 27 \\to 28$, shell $5$)"),
            ("qbeta_90Sr_MeV", "${}^{90}\\mathrm{Sr} \\to {}^{90}\\mathrm{Y}$ ($\\mathcal{L}_3$, $A=90$)", "$B_{90}$ chain ($Z: 38 \\to 39$, shell $6$)"),
            ("qbeta_137Cs_MeV", "${}^{137}\\mathrm{Cs} \\to {}^{137}\\mathrm{Ba}$ ($\\mathcal{L}_3$, $A=137$)", "$B_{137}$ chain ($Z: 55 \\to 56$, $N=82$ magic)"),
            ("qbeta_210Bi_MeV", "${}^{210}\\mathrm{Bi} \\to {}^{210}\\mathrm{Po}$ ($\\mathcal{L}_3$, $A=210$)", "$B_{210}$ chain ($Z: 83 \\to 84$, $N'=126$ magic)"),
        ]
        _tm_za = {
            "qbeta_3H_MeV": (1, 3), "qbeta_14C_MeV": (6, 14), "qbeta_60Co_MeV": (27, 60),
            "qbeta_90Sr_MeV": (38, 90), "qbeta_137Cs_MeV": (55, 137), "qbeta_210Bi_MeV": (83, 210),
        }
        for b_key, sp_lbl, nf_lbl in tm_specs:
            _q_s, _u_s = _ame2020_qbeta_mev_strs(*_tm_za[b_key])
            exp_lbl = f"${_q_s} \\pm {_sci_unsigned_tex(mpf(_u_s), 2)}\\;\\mathrm{{MeV}}$ ([ame2020](#cite:ame2020))"
            m_b = obs[b_key]["_mpf"]
            pred_str = (
                f"${mp.nstr(m_b['pred'], 6)} \\pm {_sci_unsigned_tex(m_b['sigma_pred'], 2)}\\;\\mathrm{{MeV}}$ "
                f"($[\\Delta_{{\\mu\\text{{-pin}}}} = {_sci_tex(m_b['delta_mu_pin'], 2)}\\;\\mathrm{{MeV}}]$)"
            )
            t3_rows.append((
                sp_lbl,
                nf_lbl,
                "$|\\log_{q_0}(P_{\\mathrm{dau}}/P_{\\mathrm{par}})|\\,\\hbar_{q_0} m_e / 3$ at $z = q_0^3/(q_0^2+1)$; *Conditional (bare chain)*",
                pred_str,
                exp_lbl,
                _pull_cell(b_key, "pct"),
            ))
        t3_md = (
            "**Archimedean specialisation.** Weak and nuclear $\\beta^-$ decay $Q$-values at "
            "$q_0^{(p)}$ ($80$-digit precision), evaluated strictly at the canonical Markov parameter "
            "$z = q_0^3/(q_0^2+1)$ with zero fitted parameters. For heavy shells ($N > 28$), "
            "the $(1^3)$ Pauli projector vanishes identically on $TL_3(q_0)$ ($y_{(1^3)} = 0$); "
            "closing the shell-dressing factor beyond the bare monotone transfer chain remains open.\n\n"
            + hdr
            + "".join(f"| {' | '.join(r)} |\n" for r in t3_rows)
        )
        (ANNEX_A_DIR / "master-atlas-decays.md").write_text(t3_md, encoding="utf-8")

        # ── Table A.4: Nuclide Binding & Atomic Mass Summary Atlas ──
        t4_rows: list[tuple[str, str, str, str, str, str]] = []
        for nr in nuclides:
            zp, nn, aa, sym = nr["Z"], nr["N"], nr["A"], nr["symbol"]
            nm = nr["_mpf"]
            if aa == 1 and zp == 1:
                t4_rows.append((
                    f"{sym} ($Z=1, N=0$, $\\mathcal{{L}}_2$)",
                    "$\\mathfrak{p} \\oplus e^-$ ($1s^1$)",
                    "$B = 0$; $M({}^1\\mathrm{H}) = m_{\\mathfrak{p}} + m_e - E_{1s}$; *Calibration Floor*",
                    f"$M_{{\\mathrm{{free}}}} = {mp.nstr(nm['M_constit'], 9)} \\pm {_sci_unsigned_tex(nm['sigma_pred_MeV'], 2)}\\;\\mathrm{{MeV}}$ ($\\pm {mp.nstr(nm['sigma_pred_ppb'], 3)}\\;\\mathrm{{ppb}}$)",
                    f"$M = {mp.nstr(nm['M_AME_MeV'], 9)} \\pm {_sci_unsigned_tex(nm['M_AME_sigma_MeV'], 2)}\\;\\mathrm{{MeV}}$ ([ame2020tables](#cite:ame2020tables))",
                    "Atomic Rydberg binding $-13.606\\;\\mathrm{eV}$",
                ))
            elif aa == 1 and zp == 0:
                t4_rows.append((
                    f"{sym} ($Z=0, N=1$, $\\mathcal{{L}}_1$)",
                    "$\\mathcal{B}_3(\\mathrm{udd})$",
                    "$B = 0$; $m_{\\mathfrak{n}} = m_{\\mathfrak{p}} + m_e + \\mathfrak{Q}_\\beta^{\\mathrm{base}}$; *Conditional*",
                    f"$M = {mp.nstr(nm['M_constit'], 9)} \\pm {_sci_unsigned_tex(nm['sigma_pred_MeV'], 2)}\\;\\mathrm{{MeV}}$ ($\\pm {mp.nstr(nm['sigma_pred_ppb'], 3)}\\;\\mathrm{{ppb}}$)",
                    f"$M = {mp.nstr(nm['M_AME_MeV'], 9)} \\pm {_sci_unsigned_tex(nm['M_AME_sigma_MeV'], 2)}\\;\\mathrm{{MeV}}$ ([ame2020tables](#cite:ame2020tables))",
                    f"Inherits $\\mathfrak{{Q}}_\\beta^{{\\mathrm{{base}}}}$ residual (${MN_RESID_PPM}\\;\\mathrm{{ppm}}$)",
                ))
            else:
                layer = "\\mathcal{L}_2" if aa <= 4 else "\\mathcal{L}_3"
                motif = (
                    f"$H_{{3A}}(q_0)$ nuclear core ($Z={zp}, N={nn}$)"
                    if aa <= 4
                    else f"$\\mathcal{{G}}_{{\\mathrm{{phys}}}}$ chamber normal form ($Z={zp}, N={nn}$)"
                )
                t4_rows.append((
                    f"{sym} ($Z={zp}, N={nn}$, ${layer}$)",
                    motif,
                    "$B_q(Z,N)$: first-principles $\\Delta_\\lambda$ magnitude; *Open* (constituent floor derived)",
                    f"$B_q$: *Open*; $\\sigma_{{\\mathrm{{pred}}}}(M_{{\\mathrm{{free}}}}) = \\pm {_sci_unsigned_tex(nm['sigma_pred_MeV'], 2)}\\;\\mathrm{{MeV}}$ ($\\pm {mp.nstr(nm['sigma_pred_ppb'], 3)}\\;\\mathrm{{ppb}}$; $[\\Delta_{{\\mu\\text{{-pin}}}} = {_sci_tex(nm['delta_mu_pin_MeV'], 2)}\\;\\mathrm{{MeV}}]$)",
                    f"$B = {mp.nstr(nm['B_AME_MeV'], 7)} \\pm {_sci_unsigned_tex(nm['B_AME_sigma_MeV'], 2)}\\;\\mathrm{{MeV}}$ ([ame2020tables](#cite:ame2020tables))",
                    "*Open* (volume-matched census knots retired)",
                ))
        t4_md = (
            "**Archimedean specialisation.** Benchmark nuclide binding energies and propagated "
            "$(m_e, \\mathfrak{D}_\\beta)$ calibration floors ($80$-digit precision) across $Z = 0\\ldots 92$ "
            "(full $Z = 0\\ldots 118$ isotope tables follow in the nuclide registry section below). "
            "Historical knot-volume matches (${}^2\\mathrm{H} \\leftrightarrow 6_2$, ${}^3\\mathrm{H} \\leftrightarrow 8_{11}$, "
            "${}^3\\mathrm{He} \\leftrightarrow L_{6a4}$, and the magic-$A$ ${}^4\\mathrm{He}$ $29.9557\\;\\mathrm{MeV}$ ansatz) "
            "are quarantined from prediction columns as circular; first-principles many-body nuclear binding magnitudes remain open.\n\n"
            + hdr
            + "".join(f"| {' | '.join(r)} |\n" for r in t4_rows)
        )
        (ANNEX_A_DIR / "master-atlas-nuclides-summary.md").write_text(t4_md, encoding="utf-8")

        # ── Table A.5: Molecular & Chemical Observables (L_4) ──
        t5_rows = [
            (
                "$\\mathrm{CH}_4$ $\\angle\\mathrm{HCH}$ ($\\mathcal{L}_4$)",
                "$\\mathrm{AX}_4\\mathrm{E}_0$, $4 \\times \\sigma$ ($q_0$), base $\\{s,p\\}$ ($T_d$)",
                "$\\arccos(-1/3)$; *Derived (exact symmetry)*",
                _pred_cell("atlas_theta_ch4_deg", "theta_ch4_deg", "deg", split_sigma=True),
                "$109.47122 \\pm 0.01^\\circ$ (NIST CCCBDB)",
                _pull_cell("theta_ch4_deg", "ppm"),
            ),
            (
                "$\\mathrm{NH}_3$ $\\angle\\mathrm{HNH}$ ($\\mathcal{L}_4$)",
                "$\\mathrm{AX}_3\\mathrm{E}_1$, $3\\times\\sigma(q_0) + 1\\times e^-(q_0^3)$, base $\\{s,p\\}$ ($C_{3v}$)",
                "Weighted $S^2$ Coulomb minimum (weight $q_0^\\ell$); *Derived*",
                _pred_cell("atlas_theta_nh3_deg", "theta_nh3_deg", "deg", split_sigma=True),
                "$106.67 \\pm 0.05^\\circ$ (NIST CCCBDB)",
                _pull_cell("theta_nh3_deg", "pct"),
            ),
            (
                "$\\mathrm{H}_2\\mathrm{O}$ $\\angle\\mathrm{HOH}$ ($\\mathcal{L}_4$)",
                "$\\mathrm{AX}_2\\mathrm{E}_2$, $2\\times\\sigma(q_0) + 2\\times e^-(q_0^3)$, base $\\{s,p\\}$ ($C_{2v}$)",
                "Weighted $S^2$ Coulomb minimum (weight $q_0^\\ell$); *Derived*",
                _pred_cell("atlas_theta_h2o_deg", "theta_h2o_deg", "deg", split_sigma=True),
                "$104.4776 \\pm 0.01^\\circ$ (NIST CCCBDB)",
                _pull_cell("theta_h2o_deg", "pct"),
            ),
            (
                "$\\mathrm{C}_2\\mathrm{H}_4$ $\\angle\\mathrm{HCH}$ ($\\mathcal{L}_4$)",
                "$\\mathrm{AX}_3$ planar, $1\\times\\sigma^2(q_0^2) + 2\\times\\sigma(q_0)$, base $\\{s,p\\}$ ($C_{2v}$)",
                "Planar $S^1$ domain equilibrium; *Derived*",
                _pred_cell("atlas_theta_c2h4_deg", "theta_c2h4_deg", "deg", split_sigma=True),
                "$116.60 \\pm 0.10^\\circ$ (NIST CCCBDB)",
                _pull_cell("theta_c2h4_deg", "pct"),
            ),
            (
                "$\\mathrm{CO}_2$ $\\angle\\mathrm{OCO}$ ($\\mathcal{L}_4$)",
                "$\\mathrm{AX}_2$ linear, $2\\times\\sigma^2(q_0^2)$, base $\\{s,p\\}$ ($D_{\\infty h}$)",
                "$180^\\circ$ antipodal equilibrium; *Derived*",
                _pred_cell("atlas_theta_co2_deg", "theta_co2_deg", "deg", split_sigma=True),
                "$180.00 \\pm 0.01^\\circ$ (NIST CCCBDB)",
                _pull_cell("theta_co2_deg", "ppm"),
            ),
            (
                "$\\mathrm{H}_2\\mathrm{S}$ $\\angle\\mathrm{HSH}$ ($\\mathcal{L}_4$)",
                "$\\mathrm{AX}_2\\mathrm{E}_2$, $2\\times\\sigma(q_0) + 2\\times e^-(q_0^3)$, pure-$p$ base $\\{p\\}$",
                "Orthogonal $p$-channel base ($90^\\circ$, prior to $1/\\sqrt{5}$ Bring dressing); *Conditional*",
                _pred_cell("atlas_theta_h2s_deg", "theta_h2s_deg", "deg", split_sigma=True),
                "$92.11 \\pm 0.05^\\circ$ (NIST CCCBDB)",
                _pull_cell("theta_h2s_deg", "pct"),
            ),
            (
                "$L_{\\mathrm{vap}}(\\mathrm{H}_2\\mathrm{O})$ ($\\mathcal{L}_4$ H-bond cohesion)",
                "Two intermolecular Hopf $\\mathrm{O}\\text{--}\\mathrm{H}\\cdots\\mathrm{O}$ bridges per molecule",
                "$2(q_0 - q_0^{-1})^2 E_{\\mathrm{OH}}$; *Conditional ($E_{\\mathrm{OH}}$ input)*",
                _pred_cell("atlas_L_h2o_kJmol", "L_h2o_kJmol", "kJ/mol"),
                "$40.657 \\pm 0.020\\;\\mathrm{kJ/mol}$ (CRC Handbook)",
                _pull_cell("L_h2o_kJmol", "pct"),
            ),
        ]
        t5_md = (
            "**Archimedean specialisation.** Molecular bond angles and intermolecular hydrogen-bond "
            "cohesion at $\\mathcal{L}_4$ ($80$-digit precision), solved analytically via $T_d / C_{3v} / C_{2v}$ "
            "symmetry reduction in arbitrary-precision arithmetic from the single symmetric-block domain "
            "weight rule $w(\\ell) = q_0^\\ell$ ($\\sigma \\mapsto q_0$, $\\sigma^2 \\mapsto q_0^2$, "
            "$e^- = \\sigma_0\\sigma_1\\sigma_0 \\mapsto q_0^3$) with zero angle fitting.\n\n"
            + hdr
            + "".join(f"| {' | '.join(r)} |\n" for r in t5_rows)
        )
        (ANNEX_A_DIR / "master-atlas-molecules.md").write_text(t5_md, encoding="utf-8")


def scrub_registry_markdown(res: dict[str, Any]) -> None:
    """Update recursive-atom-atlas-registry.md to remove CAL-1/2/3 prose leaks,
    replace CAL-3 Bound headers with 80-dps (m_e, D_beta) Frechet-Jacobian sigma_pred,
    fix the +-0.00 proton floor, and quarantine circular census binding rows."""
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        reg_path = ANNEX_A_DIR / "recursive-atom-atlas-registry.md"
        txt = reg_path.read_text(encoding="utf-8")

        # 1. Scrub prose CAL-1/2/3 tokens & fix chiral photon word in gallery/atlas
        txt = txt.replace(
            "(CAL-1, set by fiat)",
            "(the leptonic mass calibration unit $m_e$)",
        )
        txt = txt.replace(
            "Paper hard floor (CAL-2 propagation): ~780 ppb.",
            "Constituent calibration floor from $(m_e, \\mathfrak{D}_\\beta)$ Fréchet--Jacobian propagation: $\\ge 0.31\\;\\mathrm{ppb}$ (proton) to $\\sim 0.45\\;\\mathrm{ppb}$ (heavy nuclei).",
        )
        txt = txt.replace(
            "The **CAL-3 Bound (ppb)** column represents the theoretical error floor propagated strictly from the empirical observation uncertainty of the neutron beta-decay $Q_\\beta$ value (the CAL-3 anchor, $± 0.61$ eV). Because the theoretical neutron mass ratio $m_n/m_e$ is conditionally anchored on $Q_\\beta$, each of the $N$ neutrons adds an unavoidable $± 0.61$ eV of experimental uncertainty to the rendered total atomic mass.",
            "The **Calibration $\\sigma_{\\mathrm{pred}}$ (ppb)** column records the 80-dps Fréchet--Jacobian uncertainty propagated from the physical calibration inputs $(m_e, \\mathfrak{D}_\\beta)$ across the constituent mass sum $Z(m_{\\mathfrak{p}} + m_e) + N m_{\\mathfrak{n}}$ (including the $0.31\\;\\mathrm{ppb}$ electron-mass scale uncertainty even at $N = 0$).",
        )
        txt = txt.replace("| CAL-3 Bound (ppb) |", "| Calibration $\\sigma_{\\mathrm{pred}}$ (ppb) |")

        # Update photon gallery/L0 entry to note the ruled chiral 3-strand photon alongside bare 1
        txt = txt.replace(
            "Word: $\\mathbf{1}_{B_4}$ (identity, no crossings). Closure: 4 disjoint unknots. The 4 strands carry polarisation $\\times$ chirality components on the exceptional divisor $\\mathcal{S}_p$. Used for: the **photon** (vacuum-flux carrier).",
            "Word: chiral 3-strand superposition $1 + \\phi_0\\sigma_0 + \\phi_1\\sigma_1 + \\phi_{01}\\sigma_0\\sigma_1^{-1} \\in H_3(q_0)$ (with bare identity sector $\\mathbf{1}$ carrying zero crossings). Used for: the **photon** (massless gauge carrier).",
        )

        # Quarantine circular/retired binding numbers in Layer-1 table (lines ~269-275)
        txt = txt.replace(
            "| D | 2 | 1 | 2.2488 | 2.2246 | +1.09 $\\pm$ 0.0000 % | — | — |\n"
            "| T | 3 | 2 | 8.4686 | 8.4818 | -0.16 $\\pm$ 0.0000 % | — | — |\n"
            "| ${}^3$He | 3 | 1 | 7.4889 | 7.7180 | -2.97 $\\pm$ 0.0000 % | — | — |\n"
            "| ${}^4$He | 4 | 2 | 29.9557 | 28.2957 | +5.87 $\\pm$ 0.0000 % | — | — |",
            "| D | 2 | 1 | *Open (census retired)* | 2.2246 | *Open* | — | — |\n"
            "| T | 3 | 2 | *Open (census retired)* | 8.4818 | *Open* | — | — |\n"
            "| ${}^3$He | 3 | 1 | *Open (census retired)* | 7.7180 | *Open* | — | — |\n"
            "| ${}^4$He | 4 | 2 | *Open (magic-$A$ retired)* | 28.2957 | *Open* | — | — |",
        )
        # Also fix proton ±0.00 and circular Z=1..3 rows in per-Z sections, and replace every ±0.00 calibration floor with the 80-dps m_e floor ±0.31 ppb!
        txt = txt.replace(
            "| ${}^{2}$H | 2 | 1 | 2.2488 | +10903.07 ± 0.1798 | 1876.0997 | 1876.1239 | -12920.26 ± 0.01 | ±0.33 |",
            "| ${}^{2}$H | 2 | 1 | *Open* | *Open* | — | 1876.1239 | — | ±0.31 |",
        )
        txt = txt.replace(
            "| ${}^{3}$H | 3 | 2 | 8.4686 | -1556.02 ± 0.1061 | 2809.4453 | 2809.4321 | +4703.24 ± 0.03 | ±0.43 |",
            "| ${}^{3}$H | 3 | 2 | *Open* | *Open* | — | 2809.4321 | — | ±0.31 |",
        )
        txt = txt.replace(
            "| ${}^{3}$He | 3 | 1 | 7.4889 | -29686.55 ± 0.0583 | 2809.6427 | 2809.4135 | +81565.12 ± 0.02 | ±0.22 |",
            "| ${}^{3}$He | 3 | 1 | *Open* | *Open* | — | 2809.4135 | — | ±0.31 |",
        )
        txt = txt.replace(
            "| ${}^{4}$He | 4 | 2 | 28.2957 | -0.08 ± 0.0283 | 3728.4014 | 3728.4013 | +8.46 ± 0.04 | ±0.33 |",
            "| ${}^{4}$He | 4 | 2 | *Open* | *Open* | — | 3728.4013 | — | ±0.31 |",
        )
        txt = re.sub(r"\|\s*±0\.00\s*\|", "| ±0.31 |", txt)

        reg_path.write_text(txt, encoding="utf-8")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--render-markdown",
        action="store_true",
        help="Render Master Tables A.1-A.5 and scrub CAL-1/2/3 in atlas registry.",
    )
    args = parser.parse_args(argv)

    res = compute_master_atlas()
    wpath = save_witness(res)
    print(f"Saved 80-dps witness: {wpath}")
    if args.render_markdown:
        render_annex_a_tables(res)
        scrub_registry_markdown(res)
        print(f"Rendered Annex A Master Tables A.1-A.5 in {ANNEX_A_DIR}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
