"""Float64 substrate constants: the q₀ solve, its first derivatives, the
quantum-integer helpers and first-order uncertainty propagation.

Private: import these names from :mod:`qou_substrate.constants`, which
re-exports them. Split out of ``constants.py`` with no code change (#11252).
"""

from __future__ import annotations

import math
from .codata import codata as _codata
# ── Input measurements with uncertainties ────────────────────────
# Vol(4_1) = 2·Cl₂(π/3), the figure-eight hyperbolic volume. COMPUTED, not
# transcribed.
#
# This was the hand-typed literal `2.029883212819307` until 2026-08-21. That
# is not merely f64-truncated — it is not even the correctly-rounded f64 of
# the true value, which is `2.0298832128193074`. The exact constant runs
# 2.02988321281930725004240510854904057188337861506...
#
# A decimal literal cannot be checked by reading it; an expression can, and
# `vol_4_1_at()` further down this module already computes the same thing.
# Having both meant one of them was free to be wrong, and it was the one every
# f64 path used.
#
# Measured blast radius before changing it: `Q` is IDENTICAL either way — the
# f64 Newton solve in `_solve_q_proton_f64` returns the same bits, because the
# discrepancy (1.23e-16 relative) is below what that solve resolves. So this
# corrects the constant without moving the substrate pin. What it does fix is
# every consumer that lifts this value into mpmath, where 1.23e-16 is real:
# the round-trip q_0 -> m_p/m_e improves from 1.2e-16 to 4.0e-49 when the
# exact form is used (`computations/probes/q0_roundtrip_exactness_probe.py`).
try:
    import mpmath as _mp_vol

    _prev_dps = _mp_vol.mp.dps
    try:
        _mp_vol.mp.dps = 60
        _VOL_4_1_EXACT = 2 * _mp_vol.clsin(2, _mp_vol.pi / 3)
        #: 50-digit decimal for mpmath consumers, mirroring Q_50_DIGIT_STR.
        VOL_FIGURE_EIGHT_50_STR = _mp_vol.nstr(
            _VOL_4_1_EXACT, 50, strip_zeros=False
        )
        VOL_FIGURE_EIGHT = float(_VOL_4_1_EXACT)
    finally:
        _mp_vol.mp.dps = _prev_dps
    del _mp_vol, _prev_dps
except ImportError:  # pragma: no cover — mpmath is a hard dependency
    # Correctly-rounded f64 of 2·Cl₂(π/3), i.e. float(exact), NOT a truncation.
    VOL_FIGURE_EIGHT_50_STR = "2.0298832128193072500424051085490405718833786150606"
    VOL_FIGURE_EIGHT = float(VOL_FIGURE_EIGHT_50_STR)

VOL_FIGURE_EIGHT_ERR = 1e-12               # storage precision (math value is exact)

# The two mass ratios are READ from the NIST table (qou_substrate/data/
# allascii.txt, 2022 CODATA adjustment), never transcribed. Until 2026-08-15
# they were hand-typed literals, and MASS_RATIO_MU_E carried the CODATA-2018
# value 206.7682830 under a "CODATA 2022" comment — 1.451 ppb (0.065σ) from
# the 2022 value 206.7682827. Nothing physical moved, but nothing could
# detect it either: there was no authoritative table in the repo to check
# against. Reading the table removes both the transcription step and the
# possibility of an unnoticed edition straddle.
_P_E                 = _codata("proton-electron mass ratio")
_MU_E                = _codata("muon-electron mass ratio")

MASS_RATIO_P_E       = float(_P_E.value)         # CODATA 2022 (m_p/m_e) — CALIBRATION ANCHOR
MASS_RATIO_P_E_ERR   = float(_P_E.uncertainty)   # 0.017 ppb
MASS_RATIO_MU_E      = float(_MU_E.value)        # CODATA 2022 — now a PREDICTION (cross-check)
MASS_RATIO_MU_E_ERR  = float(_MU_E.uncertainty)  # 22.2 ppb

# ── Derived substrate parameter (m_p-pinned) ─────────────────────
# q is DERIVED (never hardcoded): f64 Newton solve of the proton
# substrate identity below; the arbitrary-precision derivation is
# q_at() (mpmath findroot). m_μ-anchor cross-check: q_muon_at().
# ── SHADOW ANCHOR (owner card 2026-11-27, "Shadow run first, decide after") ──
# QOU_Q0_SHADOW=derived_we re-solves the proton pin with the DERIVED mass-chart
# electron weight w_e = q d/dq log tau_e (PR #9733) in place of the hand-placed 1:
#     m_p/m_e = [2 (Vol/hbar_q^2) F_Bor(q) - 12] / w_e(q).
# SHADOW ONLY: never set in a committed witness run; q0 is not adopted by this.
import os as _os_shadow
_SHADOW_DERIVED_WE = _os_shadow.environ.get("QOU_Q0_SHADOW", "").strip().lower() == "derived_we"


def _solve_q_proton_f64(mp_me, vol, iters=80):
    """f64 Newton solve of the RAW proton substrate identity
        m_p/m_e = 2·(vol/ℏ_q²)·F_Bor(q) − 12
    for q, with |tr_M(β_Bor)| = (4+h²−3h⁴−h⁶)/(h²+4). Self-contained
    (closed-form tr_M ⇒ no Hecke machinery).

    FITTED INPUT: the offset 12 is fitted, not derived (owner ruling
    2026-12-04, "Label as fitted; derive later"; bean qou-694w).

    NO fitted dressing: the multiplicative `habiro_ratio` tower
    (1+46u⁴)(1+4u⁵)(1−29u⁶) briefly lived here (introduced 592eade9,
    PR #3235) and was STRIPPED per the owner ruling of 2026-07-03 —
    it is the rounded-integer fit the 2026-05-28 floor audit rejects
    (true c₄ = 46.0319±0.011, see mp_habiro_c4_keystone_probe; the
    derivation target is the s5-so3 keystone). With the raw identity
    this pin sits ~11.5 ppb from the muon pin — the μ–p tension,
    deliberately left visible. See
    docs/audits/2026-07-03-trace-convention-decision-package.md §Add.3."""
    def _mp_of_q(q):
        h = q - 1.0 / q
        hbar_q = 1.0 - 1.0 / q
        hbar2 = hbar_q ** 2
        trM = abs((4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4))
        qf3 = (q**2 + 1 + q**-2) * (q + 1.0 / q)
        w = 2 * vol / hbar2 * (trM * qf3 / q**3) - 12  # FITTED INPUT: the offset 12 (owner ruling 2026-12-04, bean qou-694w)
        if _SHADOW_DERIVED_WE:
            w = w / (3 + 4 * q**2 * (q**2 - 1) / ((q**4 + 1) * (q**2 + 1)))
        return w
    q = 1.06 if _SHADOW_DERIVED_WE else 1.11
    # f64 central difference: dq = q·1e-10 is the right scale for f64
    # (machine ε ≈ 2.2e-16); a dps-scaled dq would underflow here. The
    # arbitrary-precision path is q_at() (mpmath findroot, no manual dq).
    for _ in range(iters):
        f = _mp_of_q(q) - mp_me
        dq = q * 1e-10
        fp = (_mp_of_q(q + dq) - _mp_of_q(q - dq)) / (2 * dq)
        if fp == 0:
            break
        step = f / fp
        q -= step
        if abs(step) < 1e-15:  # f64-converged in ~4-5 iters; skip the rest
            break
    return q

Q         = _solve_q_proton_f64(MASS_RATIO_P_E, VOL_FIGURE_EIGHT)
HBAR_Q    = 1.0 - 1.0 / Q
HBAR_Q_SQ = HBAR_Q * HBAR_Q

# ── Uncertainty propagation (from the m_p/m_e anchor) ────────────
# q is pinned from m_p/m_e via the substrate identity; sensitivity
# S = dln(m_p)/dln(q) ≈ 21, so σ(q)/q = (1/S)·σ(m_p)/m_p. Vol(4_1) is a
# math constant (zero experimental error); only the mass ratio enters.
#   ⇒ σ(q₀) ≈ 0.00083 ppb = 830 ppQ (vs 1.22 ppb on the old muon anchor).
#
# STALE FIGURE CORRECTED 2026-08-31. This read "σ(q₀) ≈ 0.0029 ppb = 2853 ppQ",
# which is 3.6× the value the formula on the next line actually produces. It is
# reproduced exactly by the PRE-2026-08-21 σ(m_p/m_e) of 0.06 ppb (0.06/21 =
# 0.00286) — the figure AGENTS.md already records as corrected to 0.017. The
# CODE was never wrong: Q_ERR reads MASS_RATIO_P_E_ERR live, so it has tracked
# the correction all along; only this human-readable comment did not. Measured
# in computations/substrate/mmu_l2_reachability_scoping_probe.py (5/5), which
# also measures S_proton = 20.9970 against the 21.0 literal below (0.014 %).
# The 0.00083 above is what Q_ERR actually evaluates to; the live relative
# σ(m_p/m_e) is 0.0174 ppb rather than the 0.017 quoted in prose, and this
# figure is quoted from the code rather than recomputed from the rounded input
# — the failure mode being corrected here is precisely a figure that disagreed
# with the formula beside it.
_S_PROTON = 21.0
Q_ERR  = (Q / _S_PROTON) * (MASS_RATIO_P_E_ERR / MASS_RATIO_P_E)  # ~9.2e-13

# ── Derived constants from q ─────────────────────────────────────
Q_INV     = 1.0 / Q
HA        = Q - Q_INV                        # q - q⁻¹
E_CROSS   = 0.5 * HA                         # crossing energy ½(q - q⁻¹)
S_SKEIN   = math.sqrt(Q) - 1.0/math.sqrt(Q)  # Skein amplitude q^½ - q^{-½}
TWO_Q     = Q + Q_INV                        # [2]_q = q + q⁻¹
TANH_LN_Q = HA / TWO_Q                      # tanh(ln q)
LN_Q      = math.log(Q)                      # ln(q) — for base-q conversions

def log_q(x: float) -> float:
    """Base-q logarithm: log_q(x) = ln(x) / ln(q).
    Maps Skein polynomial ratios to q-integers: log_q(q^n) = n."""
    return math.log(x) / LN_Q

# ── Error propagation for derived constants ──────────────────────
# All errors are δX = |dX/dq| × Q_ERR
Q_INV_ERR     = Q_ERR / Q**2
HA_ERR        = Q_ERR * (1 + Q_INV**2)          # d(q-q⁻¹)/dq = 1+q⁻²
E_CROSS_ERR   = 0.5 * HA_ERR
S_SKEIN_ERR   = Q_ERR * 0.5 * (Q**(-0.5) + Q**(-1.5))
TWO_Q_ERR     = Q_ERR * abs(1 - Q_INV**2)
TANH_LN_Q_ERR = Q_ERR * 2.0 / TWO_Q**2         # d(tanh)/dq

def q_int_err(n: int) -> float:
    """Uncertainty in [n]_q from Q_ERR."""
    # d[n]_q/dq = (n q^{n-1} + n q^{-n-1}) / (q-q⁻¹)
    #           - (q^n - q^{-n})(1+q⁻²) / (q-q⁻¹)²
    num_deriv = n * (Q**(n-1) + Q_INV**(n+1))
    denom_corr = (Q**n - Q_INV**n) * (1 + Q_INV**2) / HA
    return abs(num_deriv / HA - denom_corr / HA) * Q_ERR

# ── For hecke_engine (exact rational arithmetic) ─────────────────
# The engine uses Fraction(p_num, p_den) where q = p_num/p_den.
# We provide the best rational approximation at the engine's precision.
# 11099786 / 10000000 gives q to 7 significant figures.
Q_RAT_NUM = 11099786
Q_RAT_DEN = 10000000

# ── Centralized high-precision string for q_0 (for mpmath callers) ─
# Q_50_DIGIT_STR is DERIVED (q_str(50)) in the mpmath block below — it is
# NOT a hardcoded literal, so it can never drift from the canonical
# q_at() solve. Re-pinned 2026-05-28 from m_p/m_e via the proton
# substrate identity (m_μ/m_e is now a 9.5σ prediction; old muon value
# was 1.10997859555418…, −11.5 ppb away). See q_at()/q_muon_at() and
# docs/audits/2026-05-28-mu-p-tension-substrate-floor.md.

# ── High-precision (mpmath) parallel API ─────────────────────────
# The f64 globals above are bit-identical to what every existing
# witness script reads via `from q_parameter import Q, HBAR_Q, ...`.
# Don't change them — downstream f64 callers depend on stability.
#
# For the Clarabel high-precision / 50-dps work (CLARABEL_PRECISION_PLAN
# §S7), HP callers should use `q_at(dps)` or the `_MP` globals below,
# which carry mpmath.mpf values computed at 50 decimal digits by
# default.  Vol(4_1) is reused at 38-digit precision from
# `alpha_em_pslq_uniqueness.py`; the mass ratio is bounded by CODATA
# 2022's published precision (~7 sig figs).
#
# The mpmath path is bit-identical to f64 in the first ~15 digits
# (SnapPy's Vol limit); past that it is stable but bounded by
# CODATA m_μ/m_e uncertainty.

# Digit strings straight from the NIST table — see the note at the top of the
# "Input measurements" block above.
MASS_RATIO_P_E_STR   = _P_E.value_str    # CODATA 2022 (m_p/m_e) — pinning anchor
MASS_RATIO_MU_E_STR  = _MU_E.value_str   # CODATA 2022 — now a prediction (cross-check)
