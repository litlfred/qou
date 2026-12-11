"""
Canonical substrate parameter q — single source of truth.

All witness computations import q from here. When a better
measurement of m_μ/m_e or Vol(4_1) becomes available, update
THIS file and re-run all witnesses.

Derivation (2026-05-28: re-pinned from m_p/m_e — the most precise anchor):
    q solves the proton substrate identity (Newton solve, q_at below)
        m_p/m_e = 2·(Vol(4_1)/ℏ_q²)·F_Bor(q) − 12,
        F_Bor(q) = |tr_M(β_Bor,q)|·[3]_q!/q³,
        |tr_M(β_Bor,q)| = (4 + h² − 3h⁴ − h⁶)/(h² + 4)   (closed form).
    FITTED INPUT: the offset 12 is fitted, not derived (owner ruling
    2026-12-04, "Label as fitted; derive later"; derivation bean
    qou-694w). The factor 2 and the q⁻³ normaliser are asserted
    readings (owner card 2026-12-04, "Label pin as asserted identity").
    FACTOR 2 (owner tap 2026-12-04 23:25Z, "Yes, as a named reading"):
    a = 2 is a theorem plus one named reading. Theorem: Vol(M_V) =
    2·Vol(4_1) for the mapping torus M_V of the letter V = σ₁σ₂⁻¹
    (closure(V) ∪ braid axis = m203); algebraic half in Lean,
    QOU/MassTheory/MappingTorusLetterVolume.lean (PR #11608). Named
    reading: the pin's volume factor is the per-letter mapping-torus
    volume Vol(M_V). No number changes; the q⁻³ normaliser and the
    fitted 12 are untouched.
    m_μ/m_e is now a PREDICTION (agrees to ~9.5σ). The muon-anchor
    closed form q = 1/(1 − √(Vol/(m_μ/m_e))) is kept as q_muon_at()
    for cross-check.

    Experimental error on q₀ (propagated; Vol is a math constant with
    zero error, so only the mass ratio contributes):
        m_p anchor : σ(q₀) = 0.00083 ppb = 830 ppQ   (sensitivity ≈ 21)
        m_μ anchor : σ(q₀) = 1.22    ppb = 1.2e6 ppQ (1474× looser)

    (Was "0.0029 ppb / 2853 ppQ / 429× looser" — computed from the
    CODATA-2018 uncertainty 1.1e-7 on m_p/m_e. The 2022 uncertainty is
    3.2e-8, so the proton anchor is 3.4× tighter than stated and the
    anchor-choice margin correspondingly larger. The q₀ VALUE is
    unchanged: the m_p/m_e value prints identically in both editions,
    so no witness needs regeneration.)

Sources:
    Vol(4_1)  = 2.029883212819307…        (2·Cl₂(π/3), exact math constant)
    m_p/m_e   = 1836.152673426 ± 3.2e-8   (CODATA 2022, 0.017 ppb — ANCHOR)
    m_μ/m_e   = 206.7682827 ± 4.6e-6      (CODATA 2022 — now a prediction)

    Both mass ratios are READ from the NIST table shipped at
    qou_substrate/data/allascii.txt, never transcribed. Two edition
    straddles were removed when that wiring landed (2026-08-15):
    m_μ/m_e was the CODATA-2018 value 206.7682830 (1.451 ppb off), and
    m_p/m_e carried the CODATA-2018 uncertainty 1.1e-7 (3.4× too wide)
    against a value that happens to print the same in both editions.

Anchor-choice rationale: observations/substrate-anchor-alternatives.md,
docs/audits/2026-05-28-mu-p-tension-substrate-floor.md.
"""


from .codata import codata as _codata

# ── Helpers split into private sibling modules (#11252 PR 4b). ──
from ._constants_f64 import (  # re-exported, incl. private names that callers read
    E_CROSS as E_CROSS,
    E_CROSS_ERR as E_CROSS_ERR,
    HA as HA,
    HA_ERR as HA_ERR,
    HBAR_Q as HBAR_Q,
    HBAR_Q_SQ as HBAR_Q_SQ,
    LN_Q as LN_Q,
    MASS_RATIO_MU_E as MASS_RATIO_MU_E,
    MASS_RATIO_MU_E_ERR as MASS_RATIO_MU_E_ERR,
    MASS_RATIO_MU_E_STR as MASS_RATIO_MU_E_STR,
    MASS_RATIO_P_E as MASS_RATIO_P_E,
    MASS_RATIO_P_E_ERR as MASS_RATIO_P_E_ERR,
    MASS_RATIO_P_E_STR as MASS_RATIO_P_E_STR,
    Q as Q,
    Q_ERR as Q_ERR,
    Q_INV as Q_INV,
    Q_INV_ERR as Q_INV_ERR,
    Q_RAT_DEN as Q_RAT_DEN,
    Q_RAT_NUM as Q_RAT_NUM,
    S_SKEIN as S_SKEIN,
    S_SKEIN_ERR as S_SKEIN_ERR,
    TANH_LN_Q as TANH_LN_Q,
    TANH_LN_Q_ERR as TANH_LN_Q_ERR,
    TWO_Q as TWO_Q,
    TWO_Q_ERR as TWO_Q_ERR,
    VOL_FIGURE_EIGHT as VOL_FIGURE_EIGHT,
    VOL_FIGURE_EIGHT_50_STR as VOL_FIGURE_EIGHT_50_STR,
    VOL_FIGURE_EIGHT_ERR as VOL_FIGURE_EIGHT_ERR,
    _MU_E as _MU_E,
    _P_E as _P_E,
    _SHADOW_DERIVED_WE as _SHADOW_DERIVED_WE,
    _S_PROTON as _S_PROTON,
    _VOL_4_1_EXACT as _VOL_4_1_EXACT,
    _os_shadow as _os_shadow,
    _solve_q_proton_f64 as _solve_q_proton_f64,
    log_q as log_q,
    q_int_err as q_int_err,
)
from ._constants_mp import (  # re-exported, incl. private names that callers read
    E_CROSS_MP as E_CROSS_MP,
    HAS_MPMATH as HAS_MPMATH,
    HA_MP as HA_MP,
    HBAR_Q_MP as HBAR_Q_MP,
    HBAR_Q_SQ_MP as HBAR_Q_SQ_MP,
    LN_Q_MP as LN_Q_MP,
    Q_50_DIGIT_STR as Q_50_DIGIT_STR,
    Q_INV_MP as Q_INV_MP,
    Q_MP as Q_MP,
    Q_MUON_50_DIGIT_STR as Q_MUON_50_DIGIT_STR,
    Q_PROTON_TWO_TERM_50_DIGIT_STR as Q_PROTON_TWO_TERM_50_DIGIT_STR,
    S_SKEIN_MP as S_SKEIN_MP,
    TANH_LN_Q_MP as TANH_LN_Q_MP,
    TWO_Q_MP as TWO_Q_MP,
    VOL_4_1_MP as VOL_4_1_MP,
    _DPS_DEFAULT as _DPS_DEFAULT,
    _Q_AT_CACHE as _Q_AT_CACHE,
    _Q_INT_CACHE as _Q_INT_CACHE,
    _Q_INT_DPS_FLOOR as _Q_INT_DPS_FLOOR,
    _mp as _mp,
    _proton_identity_residual as _proton_identity_residual,
    _q_at_cached as _q_at_cached,
    check_proton_pin_self_consistency as check_proton_pin_self_consistency,
    q_at as q_at,
    q_int as q_int,
    q_int_at as q_int_at,
    q_int_classical_at as q_int_classical_at,
    q_muon_at as q_muon_at,
    q_muon_frozen_at as q_muon_frozen_at,
    q_proton_two_term_at as q_proton_two_term_at,
    q_str as q_str,
    q_two_term_borromean_at as q_two_term_borromean_at,
    qtrace_borromean_v3_diff_at as qtrace_borromean_v3_diff_at,
    qtrace_conn_borromean_diff_at as qtrace_conn_borromean_diff_at,
    qtrace_conn_borromean_n_at as qtrace_conn_borromean_n_at,
    qtrace_conn_borromean_p_at as qtrace_conn_borromean_p_at,
    tr_borromean_v3_at as tr_borromean_v3_at,
    tr_conn_borromean_diff_at as tr_conn_borromean_diff_at,
    tr_conn_borromean_n_at as tr_conn_borromean_n_at,
    tr_conn_borromean_p_at as tr_conn_borromean_p_at,
    tr_e21_borromean_v3_at as tr_e21_borromean_v3_at,
    vol_4_1_at as vol_4_1_at,
)
from ._constants_masses import (  # re-exported, incl. private names that callers read
    CATALAN_G as CATALAN_G,
    M_E_MEV as M_E_MEV,
    M_E_MEV_ERR as M_E_MEV_ERR,
    M_E_MEV_ERR_STR as M_E_MEV_ERR_STR,
    M_E_MEV_STR as M_E_MEV_STR,
    M_N_MEV as M_N_MEV,
    M_N_MEV_ERR as M_N_MEV_ERR,
    M_N_MEV_ERR_STR as M_N_MEV_ERR_STR,
    M_N_MEV_STR as M_N_MEV_STR,
    M_P_MEV as M_P_MEV,
    M_P_MEV_ERR as M_P_MEV_ERR,
    M_P_MEV_ERR_STR as M_P_MEV_ERR_STR,
    M_P_MEV_STR as M_P_MEV_STR,
    Q_NEUTRON_MEV as Q_NEUTRON_MEV,
    Q_NEUTRON_MEV_ERR as Q_NEUTRON_MEV_ERR,
    Q_NEUTRON_MEV_ERR_STR as Q_NEUTRON_MEV_ERR_STR,
    Q_NEUTRON_MEV_STR as Q_NEUTRON_MEV_STR,
    VOL_4_1 as VOL_4_1,
    VOL_BORROMEAN as VOL_BORROMEAN,
    _E_MEV as _E_MEV,
    _P_MEV as _P_MEV,
    _q_n_err_mp as _q_n_err_mp,
    _q_n_mp as _q_n_mp,
)



# The public API of this module: what `from qou_substrate.constants import *`
# exports and what the API pages document. Names that start with an
# underscore are private. tests/test_public_api.py checks this list.
__all__ = [
    "VOL_FIGURE_EIGHT_50_STR",
    "VOL_FIGURE_EIGHT",
    "VOL_FIGURE_EIGHT_ERR",
    "MASS_RATIO_P_E",
    "MASS_RATIO_P_E_ERR",
    "MASS_RATIO_MU_E",
    "MASS_RATIO_MU_E_ERR",
    "Q",
    "HBAR_Q",
    "HBAR_Q_SQ",
    "Q_ERR",
    "Q_INV",
    "HA",
    "E_CROSS",
    "S_SKEIN",
    "TWO_Q",
    "TANH_LN_Q",
    "LN_Q",
    "log_q",
    "q_int",
    "Q_INV_ERR",
    "HA_ERR",
    "E_CROSS_ERR",
    "S_SKEIN_ERR",
    "TWO_Q_ERR",
    "TANH_LN_Q_ERR",
    "q_int_err",
    "Q_RAT_NUM",
    "Q_RAT_DEN",
    "MASS_RATIO_P_E_STR",
    "MASS_RATIO_MU_E_STR",
    "vol_4_1_at",
    "q_muon_at",
    "q_at",
    "q_proton_two_term_at",
    "check_proton_pin_self_consistency",
    "q_str",
    "E_CROSS_MP",
    "HA_MP",
    "HBAR_Q_MP",
    "HBAR_Q_SQ_MP",
    "LN_Q_MP",
    "Q_INV_MP",
    "Q_MP",
    "Q_PROTON_TWO_TERM_50_DIGIT_STR",
    "S_SKEIN_MP",
    "TANH_LN_Q_MP",
    "TWO_Q_MP",
    "VOL_4_1_MP",
    "Q_50_DIGIT_STR",
    "Q_MUON_50_DIGIT_STR",
    "q_muon_frozen_at",
    "HAS_MPMATH",
    "q_int_at",
    "q_int_classical_at",
    "tr_borromean_v3_at",
    "tr_e21_borromean_v3_at",
    "tr_conn_borromean_p_at",
    "tr_conn_borromean_n_at",
    "tr_conn_borromean_diff_at",
    "qtrace_borromean_v3_diff_at",
    "qtrace_conn_borromean_p_at",
    "qtrace_conn_borromean_n_at",
    "qtrace_conn_borromean_diff_at",
    "q_two_term_borromean_at",
    "M_E_MEV_STR",
    "M_E_MEV_ERR_STR",
    "M_P_MEV_STR",
    "M_P_MEV_ERR_STR",
    "M_E_MEV",
    "M_E_MEV_ERR",
    "M_P_MEV",
    "M_P_MEV_ERR",
    "M_N_MEV_STR",
    "M_N_MEV_ERR_STR",
    "M_N_MEV",
    "M_N_MEV_ERR",
    "Q_NEUTRON_MEV",
    "Q_NEUTRON_MEV_ERR",
    "CATALAN_G",
    "VOL_BORROMEAN",
    "VOL_4_1",
]


if __name__ == "__main__":
    print(f"Substrate parameter q (canonical, m_p-pinned 2026-05-28)")
    print(f"  Vol(4_1)   = {VOL_FIGURE_EIGHT} (math constant)")
    print(f"  m_p/m_e    = {MASS_RATIO_P_E} ± {MASS_RATIO_P_E_ERR}  [ANCHOR]")
    print(f"  m_μ/m_e    = {MASS_RATIO_MU_E} ± {MASS_RATIO_MU_E_ERR}  [now a prediction, 9.5σ]")
    print(f"  ℏ_q²       = {HBAR_Q_SQ:.15f}")
    print(f"  ℏ_q        = {HBAR_Q:.15f}")
    print(f"  q          = {Q:.15f} ± {Q_ERR:.2e}")
    print(f"  q⁻¹        = {Q_INV:.15f} ± {Q_INV_ERR:.2e}")
    print(f"  q - q⁻¹    = {HA:.15f} ± {HA_ERR:.2e}")
    print(f"  E_×        = {E_CROSS:.15f} ± {E_CROSS_ERR:.2e}")
    print(f"  s          = {S_SKEIN:.15f} ± {S_SKEIN_ERR:.2e}")
    print(f"  [2]_q      = {TWO_Q:.15f} ± {TWO_Q_ERR:.2e}")
    print(f"  tanh(ln q) = {TANH_LN_Q:.15f} ± {TANH_LN_Q_ERR:.2e}")
    print(f"  [9]_q      = {_mp.nstr(q_int(9), 12)} ± {q_int_err(9):.2e}")
    print(f"  [10]_q     = {_mp.nstr(q_int(10), 12)} ± {q_int_err(10):.2e}")
    alpha = Q_INV / (q_int(9) * q_int(10))
    inv_alpha = 1.0 / alpha
    # α error: dα/dq involves all three factors
    alpha_err = alpha * _mp.sqrt((Q_INV_ERR/Q_INV)**2
                                  + (q_int_err(9)/q_int(9))**2
                                  + (q_int_err(10)/q_int(10))**2)
    print(f"  α          = {_mp.nstr(alpha, 12)} ± {_mp.nstr(alpha_err, 3)}")
    print(f"  1/α        = {_mp.nstr(inv_alpha, 10)} ± {_mp.nstr(inv_alpha**2 * alpha_err, 4)}")
    _ainv = _codata("inverse fine-structure constant")
    print(f"  CODATA 1/α = {_ainv.value_str} ± {_ainv.uncertainty_str}")
    print(f"  Rational:    {Q_RAT_NUM}/{Q_RAT_DEN}")
