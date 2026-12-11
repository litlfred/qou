"""qou-substrate — pure-Python substrate infrastructure for the Quantum Observable Universe.

Pure Python, no Rust dependency. The modules most callers need are below;
``codata`` (the CODATA table read exactly from NIST's text file),
``divided_power`` and ``divided_powers`` complete the package. Each module
declares its public API in ``__all__``.

- ``qou_substrate.constants``  — the substrate parameter ``q_0`` and its
  derived constants (``HA = q - q^-1``, ``E_CROSS``, ``TWO_Q``, ``LN_Q``,
  ``S_SKEIN``, ``q_int(n)``, …) plus uncertainty propagation. Single
  source of truth: re-run all witnesses if Vol(4_1) or m_μ/m_e changes.

- ``qou_substrate.precision`` — ``set_compute_dps(50)`` + ``fmt()``, the
  mpmath precision discipline (compute at OUTPUT_DPS+GUARD, serialise at
  OUTPUT_DPS) every witness script uses.

- ``qou_substrate.witness``   — ``WitnessBuilder``, the schema-shaped
  JSON emitter with git provenance, per-file content-hash staleness, and
  upstream-witness drift detection. Used by 67% of QOU compute scripts.

Stable re-exports below; the submodules are also importable directly if
the caller needs a symbol not flattened here. The float64 constants
(``Q``, ``HA``, ``TWO_Q``, …) are still importable from here and from
``qou_substrate.constants``, but they are not in ``__all__``: exact work
uses the ``*_MP`` values, ``Q_50_DIGIT_STR`` or the ``*_at(dps)`` functions.
"""

from __future__ import annotations

# Keep equal to `version` in pyproject.toml; tests/test_public_api.py checks it.
__version__ = "0.1.2"

# ── Substrate constants ─────────────────────────────────────────────
from .constants import (
    # Input measurements
    VOL_FIGURE_EIGHT as VOL_FIGURE_EIGHT,
    VOL_FIGURE_EIGHT_ERR as VOL_FIGURE_EIGHT_ERR,
    MASS_RATIO_MU_E as MASS_RATIO_MU_E,
    MASS_RATIO_MU_E_ERR as MASS_RATIO_MU_E_ERR,
    # The substrate parameter and its first derivatives
    HBAR_Q as HBAR_Q,
    HBAR_Q_SQ as HBAR_Q_SQ,
    Q as Q,
    Q_ERR as Q_ERR,
    Q_INV as Q_INV,
    Q_INV_ERR as Q_INV_ERR,
    HA as HA,
    HA_ERR as HA_ERR,
    E_CROSS as E_CROSS,
    E_CROSS_ERR as E_CROSS_ERR,
    S_SKEIN as S_SKEIN,
    S_SKEIN_ERR as S_SKEIN_ERR,
    TWO_Q as TWO_Q,
    TWO_Q_ERR as TWO_Q_ERR,
    TANH_LN_Q as TANH_LN_Q,
    TANH_LN_Q_ERR as TANH_LN_Q_ERR,
    LN_Q as LN_Q,
    # Quantum helpers
    log_q as log_q,
    q_int as q_int,
    q_int_err as q_int_err,
    # Rational form (for the Rust engine)
    Q_RAT_NUM,
    Q_RAT_DEN,
    # High-precision string + mpmath parallel API
    Q_50_DIGIT_STR,
    MASS_RATIO_MU_E_STR,
    HAS_MPMATH,
)

# Optional mpmath-backed names (only present when mpmath is installed,
# which it is by default since pyproject.toml lists it as a dep)
if HAS_MPMATH:
    from .constants import (
        vol_4_1_at,
        q_at,
        q_str,
        Q_MP,
        VOL_4_1_MP,
        HBAR_Q_SQ_MP,
        HBAR_Q_MP,
        Q_INV_MP,
        HA_MP,
        E_CROSS_MP,
        S_SKEIN_MP,
        TWO_Q_MP,
        TANH_LN_Q_MP,
        LN_Q_MP,
        tr_borromean_v3_at,
        tr_e21_borromean_v3_at,
        tr_conn_borromean_p_at,
        tr_conn_borromean_n_at,
        tr_conn_borromean_diff_at,
        qtrace_borromean_v3_diff_at,
        qtrace_conn_borromean_p_at,
        qtrace_conn_borromean_n_at,
        qtrace_conn_borromean_diff_at,
        q_two_term_borromean_at,
    )

# ── Precision discipline ────────────────────────────────────────────
from .precision import (
    Mpf,
    MpfLike,
    set_compute_dps,
    fmt,
    COMPUTE_DPS,
    OUTPUT_DPS,
    PRECISION_GUARD,
    COMPUTE_DPS_DEFAULT,
    OUTPUT_DPS_DEFAULT,
    PRECISION_GUARD_DEFAULT,
)

# ── Witness builder ─────────────────────────────────────────────────
from .witness import (
    WitnessBuilder,
    Assertion,
    atomic_write_json,
    file_content_hash,
    load_and_hash_upstream,
    check_witness_staleness,
)

__all__ = [
    "__version__",
    # constants: exact strings and mpmath values. The float64 names
    # (Q, HA, TWO_Q, ...) stay importable for existing callers but are not
    # part of the documented API (#11252, PR 4b): use the *_MP values or
    # the *_at(dps) functions for any exact work.
    "Q_50_DIGIT_STR", "MASS_RATIO_MU_E_STR", "HAS_MPMATH",
    "q_int", "Q_RAT_NUM", "Q_RAT_DEN",
    "vol_4_1_at", "q_at", "q_str",
    "Q_MP", "VOL_4_1_MP", "HBAR_Q_SQ_MP", "HBAR_Q_MP", "Q_INV_MP",
    "HA_MP", "E_CROSS_MP", "S_SKEIN_MP", "TWO_Q_MP", "TANH_LN_Q_MP", "LN_Q_MP",
    "tr_borromean_v3_at", "tr_e21_borromean_v3_at",
    "tr_conn_borromean_p_at", "tr_conn_borromean_n_at",
    "tr_conn_borromean_diff_at",
    "qtrace_borromean_v3_diff_at",
    "qtrace_conn_borromean_p_at", "qtrace_conn_borromean_n_at",
    "qtrace_conn_borromean_diff_at",
    "q_two_term_borromean_at",
    # precision
    "Mpf", "MpfLike", "set_compute_dps", "fmt",
    "COMPUTE_DPS", "OUTPUT_DPS", "PRECISION_GUARD",
    "COMPUTE_DPS_DEFAULT", "OUTPUT_DPS_DEFAULT", "PRECISION_GUARD_DEFAULT",
    # witness
    "WitnessBuilder", "Assertion", "atomic_write_json",
    "file_content_hash", "load_and_hash_upstream", "check_witness_staleness",
]
