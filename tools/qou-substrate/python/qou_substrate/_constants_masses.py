"""Experimental mass anchors (CODATA 2022, read from the NIST table) and the
derived neutron Q-value, plus Catalan's constant and the link volumes.

Private: import these names from :mod:`qou_substrate.constants`, which
re-exports them. Split out of ``constants.py`` with no code change (#11252).
"""

from __future__ import annotations

from .codata import codata as _codata
from ._constants_f64 import (
    VOL_FIGURE_EIGHT,
)
from ._constants_mp import (
    _DPS_DEFAULT,
    _mp,
)
# ── Experimental observable anchors (CODATA 2022) ─────────────
# Mirrored from `computations/substrate/experimental_constants.py`
# so consumers running outside the repo (Pyodide, Sage, PyPI installs)
# can reach the same MeV anchors without depending on the flat-name
# `experimental_constants` shim that only `_legacy` puts on sys.path.
# Authoritative source is the substrate cluster file; values match.
# READ from the NIST table, not transcribed -- same discipline as the two
# mass ratios above (PR #5149). This block was left on literals by that pass
# and three of the six were the CODATA-**2018** values under a "CODATA 2022"
# comment: M_P_MEV 938.27208816 (2022: ...943), M_N_MEV 939.56542052
# (2022: ...194), and M_N_MEV_ERR 0.00000054 (2022: 0.00000048). M_E_MEV_ERR
# was 0.00000000015 against the table's 0.00000000016. Q_NEUTRON_MEV below is
# DERIVED from all three, so it inherited the drift.

_E_MEV  = _codata("electron mass energy equivalent in MeV")
_P_MEV  = _codata("proton mass energy equivalent in MeV")

# NO-FLOAT64 (2026-09-12). `CodataEntry.value` is ALREADY an `mpmath.mpf`, so
# `float(...)` here is an active DOWNCAST of an exact table value, and the
# derived Q_NEUTRON_MEV below then did its arithmetic in binary64 across a
# catastrophic cancellation (0.78 MeV out of 939.57 — three digits gone).
#
# The `_STR` companions are the file's own established convention for exactly
# this, from MASS_RATIO_P_E_STR / MASS_RATIO_MU_E_STR above: carry the digits
# exactly as the NIST table prints them, so an mpmath consumer can reach full
# precision without a transcription step. `value_str` is a plain `str`, so the
# companions cost nothing and cannot themselves lose precision.
#
# The float names KEEP THEIR TYPE — 309 in-repo importers read them and a type
# change is not a precision fix. What changes is that the DERIVED quantities
# below are now computed in `mpf` and downcast once at the end, instead of
# accumulating three binary64 subtractions. Measured gain on Q_NEUTRON_MEV:
# 9.15e-14 MeV = 1.17e-4 ppb, which is 117x the framework's own L1 target of
# 1 ppQ (1e-6 ppb). Far below the 780 ppb experimental sigma, so no recorded
# comparison moves; it is an L1 compute-precision repair, not an L2 one.
M_E_MEV_STR     = _E_MEV.value_str
M_E_MEV_ERR_STR = _E_MEV.uncertainty_str
M_P_MEV_STR     = _P_MEV.value_str
M_P_MEV_ERR_STR = _P_MEV.uncertainty_str

M_E_MEV     = float(_E_MEV.value)
M_E_MEV_ERR = float(_E_MEV.uncertainty)
M_P_MEV     = float(_P_MEV.value)
M_P_MEV_ERR = float(_P_MEV.uncertainty)

# M_N is NOT read from the table, deliberately. The table's neutron entry is
# the CODATA-DIRECT value 939.56542194; the corpus canonically uses the
# AME-DERIVED 939.56542179 (codata_2022_source.M_N_MEV = M_N_MEV_AME_DERIVED),
# and this block documents itself as a mirror of
# computations/substrate/experimental_constants.py. Layer 2a cannot import
# from computations/, so the AME value is carried as a literal here.
#
# The distinction is load-bearing, not cosmetic: Q_NEUTRON_MEV below is
# m_n - m_p - m_e, and AME pins that DIFFERENCE rather than the absolute
# masses. Reading the CODATA-direct neutron from the table while taking the
# 2022 proton shifts Q_beta by +0.15 eV -- an artifact of mixing the two
# determinations, not a real change. A first pass of this drain did exactly
# that before the cancellation was noticed.
#
# Excluded from codata_table_vintage_audit by design: AME-derived quantities
# are not CODATA-adjustment outputs and checking them against the table is a
# category error (AGENTS.md).
#
# LABEL (owner card, 2026-12-04, "Keep AME value, add a label"): this is the
# AME-2020 neutron, i.e. m_p(CODATA 2022) + m_e(CODATA 2022) + Q_beta(AME 2020),
# so it mixes two evaluations on purpose: Q_beta(n) = m_n - m_p - m_e then
# equals AME's measured decay energy, the CAL-2 proxy and binding unit. The
# CODATA-2022 direct value is 939.56542194(48) MeV (codata_2022_source.
# M_N_MEV_CODATA_DIRECT, and library/codata-2022); the two agree to 0.16 ppb.
# A comparison value only: it never enters a derivation or a proof.
M_N_MEV_STR     = "939.56542179"   # noqa: P31 - AME-derived, NOT CODATA; mirrors codata_2022_source.M_N_MEV
M_N_MEV_ERR_STR = "0.00000060"
M_N_MEV     = float(M_N_MEV_STR)
M_N_MEV_ERR = float(M_N_MEV_ERR_STR)

# β-decay endpoint Q-value (n → p + e⁻ + ν̄):
#   Q_β = m_n − m_p − m_e   (m_ν ≈ 0 in the rest mass budget)
#
# Computed in mpf and downcast ONCE, not accumulated in binary64. This is a
# catastrophic cancellation — 0.78 MeV as the difference of numbers near 939 —
# so the old `M_N_MEV - M_P_MEV - M_E_MEV` lost about three decimal digits.
# The exposed float is unchanged in type and now correctly rounded; the `_STR`
# companions carry the full-precision value for mpmath consumers.
#
# `workdps` is load-bearing, not decoration. Module import happens at the
# mpmath default of dps=15, so a bare `_mp.mpf("939.56542179")` here builds a
# binary53 value and `nstr(..., 50)` then prints ITS expansion — a float64
# number wearing 50 digits. Caught while writing this: the first version
# emitted `Q_NEUTRON_MEV_STR = 0.78233340930990846739945254739723168313503...`
# (the binary64 tail `...380859`) instead of the exact `0.78233340931`. That
# is the `mp.dps` no-op that scripts/precision-gates.sh gates on, reproduced
# inside the fix meant to remove a float64 path.
with _mp.workdps(_DPS_DEFAULT):
    _q_n_mp = (
        _mp.mpf(M_N_MEV_STR) - _mp.mpf(M_P_MEV_STR) - _mp.mpf(M_E_MEV_STR)
    )
    _q_n_err_mp = _mp.sqrt(
        _mp.mpf(M_N_MEV_ERR_STR) ** 2
        + _mp.mpf(M_P_MEV_ERR_STR) ** 2
        + _mp.mpf(M_E_MEV_ERR_STR) ** 2
    )
    Q_NEUTRON_MEV_STR     = _mp.nstr(_q_n_mp, _DPS_DEFAULT, strip_zeros=False)
    Q_NEUTRON_MEV_ERR_STR = _mp.nstr(_q_n_err_mp, _DPS_DEFAULT, strip_zeros=False)
Q_NEUTRON_MEV     = float(_q_n_mp)                      # ≈ 0.78233341 MeV
Q_NEUTRON_MEV_ERR = float(_q_n_err_mp)

# ── Knot-volume constants (math; SnapPy-verified) ─────────────
# Catalan's constant G = Σ (-1)^k / (2k+1)², used in figure-8 and
# Borromean hyperbolic volumes.  These f64 values are accurate to
# machine epsilon; the substrate cluster's knot_volumes.py carries
# the mpmath versions if higher precision is needed.
CATALAN_G       = float(_mp.catalan)     # ± < f64 ε (exact mp.catalan rounded to f64)
VOL_BORROMEAN   = 8.0 * CATALAN_G        # 7.32772475… (8·G exactly)
VOL_4_1         = VOL_FIGURE_EIGHT        # alias: figure-8 = 4_1 in Rolfsen
