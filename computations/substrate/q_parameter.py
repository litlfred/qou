"""q_parameter — back-compat shim. The canonical module is now
``qou_substrate.constants`` in ``tools/qou-substrate/``.

This file is a thin re-export so the 265 scripts in this directory that
do ``from q_parameter import Q, HA, ...`` keep working without
modification. New code should import from ``qou_substrate`` directly
once ``qou-substrate`` is on PyPI.

The substrate parameter is derived from CODATA m_p/m_e + SnapPy
Vol(4_1) (re-pinned 2026-05-28 from the muon anchor to the more precise
proton anchor — m_μ/m_e is now a prediction); see
``qou_substrate.constants`` for the full derivation docstring.

Promotion rationale: ``docs/workplans/2026-05-24-library-reuse-production-readiness.md``
Tier-2 item 2a.
"""

from __future__ import annotations


# Path bridge (subdirectory refactor — Phase 6, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the cluster subdirectory. The bridge module
# also puts every other cluster subdir on sys.path so cross-
# cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

# NOTE (2026-07-04): a local duplicate `_solve_q_proton_f64` used to live
# here, but it was dead code (underscore-private, uncalled — `from … import *`
# below does not re-export underscore names) and had drifted: it still
# embedded the fitted `(1 + 46u⁴)(1 + 4u⁵)(1 − 29u⁶)` habiro tower that the
# owner ruling 2026-07-03 stripped from the canonical solver and PR #3280
# dropped from the m_p producer. Removed to leave a single source of truth —
# the canonical `qou_substrate.constants._solve_q_proton_f64` (tower-free) —
# which can be imported directly from the canonical module if needed. This does
# NOT change `Q` / `Q_50_DIGIT_STR` (both are public names, so they DO come
# through the `import *` below). A separate, owner-gated q₀ re-pin of the
# canonical value is tracked outside this file (see PR #3302).

import sys
from pathlib import Path

try:
    import qou_substrate.constants as _qs_constants  # noqa: F401
except ImportError:
    # SEARCH upward rather than counting `.parent`s. A fixed count cannot be
    # right for both layouts this shim lives in: 3 up in computations/substrate/,
    # 5 up once the vendor sync flattens it into qou-mass/.../_internal/. The
    # hardcoded 4 was wrong in BOTH, so the fallback never fired anywhere; it
    # only stayed invisible because `import _path_bridge` normally puts the
    # substrate on sys.path first — and the vendor sync STRIPS that import.
    _QOU_SUBSTRATE_PYTHON = None
    for _anc in Path(__file__).resolve().parents:
        _cand = _anc / "tools" / "qou-substrate" / "python"
        if _cand.is_dir():
            _QOU_SUBSTRATE_PYTHON = _cand
            break
    if _QOU_SUBSTRATE_PYTHON is not None and str(_QOU_SUBSTRATE_PYTHON) not in sys.path:
        sys.path.insert(0, str(_QOU_SUBSTRATE_PYTHON))

from qou_substrate.constants import *  # noqa: F401,F403,E402
# qou_substrate.constants now declares __all__ (its documented API), so the
# star import above no longer brings its other public names. This shim
# re-exports every public name, as it did before, so no caller changes.
import qou_substrate.constants as _qs_constants  # noqa: E402
globals().update({_k: _v for _k, _v in vars(_qs_constants).items() if not _k.startswith("_")})


# ─────────────────────────────────────────────────────────────────────
# CAL-LAYER q₀ ANCHOR SELECTION (computations/ layer) — bean `yfvb`, 2026-07-06.
#
# Per the two-layer calibration convention (AGENTS.md §"q₀ anchor convention"):
#   • IDEAL / canonical 3-CAL  → q₀ is MUON-anchored (CAL-2 = P_skew^β, proxy m_μ/m_e);
#     the canonical-derivation producers (~455 muon witnesses).
#   • PHYSICAL-Observations     → q₀ is PROTON-anchored (m_p/m_e, most precise);
#     the precision/prediction producers (~279 proton witnesses).
#
# The corpus is genuinely MIXED (sweep 2026-07-06: 279 proton + 455 muon), so a
# blanket flip is WRONG. This block applies the muon (ideal) anchor when EITHER
# (a) the caller opts in via the `QOU_Q0_ANCHOR` env var, OR (b) the env var is
# unset AND the running producer's stem is listed under `ideal_muon` in
# `q0_anchor_manifest.json` (the auto-select below). Everything else — env unset
# and stem not in `ideal_muon`, or an explicit physical/proton value — keeps the
# physical/proton anchor (the `import *` above, unchanged). So a canonical
# producer is muon either by its manifest tag or by exporting
# `QOU_Q0_ANCHOR=ideal`; a physical producer leaves it unset and is not tagged.
#
#   QOU_Q0_ANCHOR ∈ {ideal, muon, canonical}  → muon override (below)
#   QOU_Q0_ANCHOR unset / {physical, proton, experimental} → proton (no override)
#
# When muon is selected, we re-derive the ENTIRE q-family (f64 + _MP +
# Q_50_DIGIT_STR) and re-define the q-closures from `q-pinning-50-digit.witness.json`
# (the ONLY faithful muon source — matches NEITHER `q_at()` proton NOR the
# `q_muon_at()` closed form), leaving `qou_substrate.constants` untouched.
# Design + sweep + validation gate: docs/audits/2026-07-06-q0-producer-muon-refactor-design.md
import os as _os
import sys as _sys

# Resolve the anchor: explicit env var wins; else auto-select from the manifest
# by the running producer's stem (ideal_muon ⇒ muon; anything else ⇒ proton).
_anchor = _os.environ.get("QOU_Q0_ANCHOR", "").strip().lower()
if not _anchor:
    try:
        import json as _mj
        from pathlib import Path as _MP
        _man = _mj.loads((_MP(__file__).resolve().parent.parent
                          / "q0_anchor_manifest.json").read_text(encoding="utf-8"))
        _stem = _MP(_sys.argv[0]).stem if (_sys.argv and _sys.argv[0]) else ""
        if _stem in _man.get("ideal_muon", []):
            _anchor = "ideal"
    except Exception:
        pass

def _build_muon_anchor_overrides(_anchor_val: str) -> dict[str, object]:
    """Construct the IDEAL/MUON q-family overrides inside explicit workdps
    precision contexts (bean qou-j6gb: zero unprotected module-scope mpf calls
    before working precision is raised)."""
    try:
        import math as _math
        import mpmath as _mp_anchor

        # ── Owner ruling 2026-08-22: "A --> CODATA 2022" ────────────────────
        # The ideal/muon anchor IS the CODATA-2022 muon derivation, taken LIVE
        # from `q_muon_at()`, not read back out of q-pinning-50-digit.witness.json.
        # The committed artifact is checked against this derivation by
        # tests/test_muon_anchor_codata_2022.py instead.
        with _mp_anchor.workdps(90):
            _d = {"q": _mp_anchor.nstr(q_muon_at(70), 70)}  # noqa: F405 (import *)

        # ── f64 family ──
        _q_f64     = float(_d["q"])
        _hbar_q    = 1.0 - 1.0 / _q_f64
        _hbar_q_sq = _hbar_q * _hbar_q
        _q_inv     = 1.0 / _q_f64
        _ha        = _q_f64 - _q_inv
        _e_cross   = 0.5 * _ha
        _s_skein   = _math.sqrt(_q_f64) - 1.0 / _math.sqrt(_q_f64)
        _two_q     = _q_f64 + _q_inv
        _tanh_ln_q = _ha / _two_q
        _ln_q      = _math.log(_q_f64)
        _q50_str   = _d["q"]

        # ── q-closure functions re-defined over the muon globals ──
        def _log_q(x, _LN_Q=_ln_q):
            return _math.log(x) / _LN_Q

        # ── derived uncertainty family, recomputed over the muon Q ──
        _q_inv_err     = Q_ERR / _q_f64**2  # noqa: F405
        _ha_err        = Q_ERR * (1 + _q_inv**2)  # noqa: F405
        _e_cross_err   = 0.5 * _ha_err
        _s_skein_err   = Q_ERR * 0.5 * (_q_f64**(-0.5) + _q_f64**(-1.5))  # noqa: F405
        _two_q_err     = Q_ERR * abs(1 - _q_inv**2)  # noqa: F405
        _tanh_ln_q_err = Q_ERR * 2.0 / _two_q**2  # noqa: F405

        def _q_int_err(n, _Q=_q_f64, _QI=_q_inv, _HA=_ha, _QE=Q_ERR):  # noqa: F405
            num_deriv = n * (_Q**(n - 1) + _QI**(n + 1))
            denom_corr = (_Q**n - _QI**n) * (1 + _QI**2) / _HA
            return abs(num_deriv / _HA - denom_corr / _HA) * _QE

        # ── mpmath _MP family (mirror constants.py lines 249-266, muon base) ──
        try:
            import mpmath as _mp
            # Owner directive 2026-07-06: "global dps 50 for compute accuracy".
            from qou_substrate.precision import set_compute_dps as _set_compute_dps
            _set_compute_dps(max(_mp.mp.dps, 50))
            # ── the _MP family is built at >= 70, not at the 50 above ──────
            # (2026-09-19, bean `qou-5eg1`).
            with _mp.workdps(max(_mp.mp.dps, 70)):
                _q_mp         = _mp.mpf(_d["q"])
                _q_inv_mp     = _mp.mpf(1) / _q_mp
                _hbar_q_mp    = _mp.mpf(1) - _q_inv_mp
                _hbar_q_sq_mp = _hbar_q_mp ** 2
                _ha_mp        = _q_mp - _q_inv_mp
                _e_cross_mp   = _ha_mp / 2
                _s_skein_mp   = _mp.sqrt(_q_mp) - _mp.mpf(1) / _mp.sqrt(_q_mp)
                _two_q_mp     = _q_mp + _q_inv_mp
                _tanh_ln_q_mp = _ha_mp / _two_q_mp
                _ln_q_mp      = _mp.log(_q_mp)

            _muon_q_str = _d["q"]

            def _q_at(dps: int = 50, _s=_muon_q_str, _m=_mp):
                with _m.workdps(max(_m.mp.dps, dps)):
                    return +_m.mpf(_s)

            def _q_str(dps: int = 50, _s=_muon_q_str, _m=_mp):
                with _m.workdps(max(_m.mp.dps, dps + 5)):
                    return _m.nstr(_m.mpf(_s), dps, strip_zeros=False)
        except ImportError as _ie:
            raise RuntimeError(
                "q_parameter: ideal/muon anchor requested (QOU_Q0_ANCHOR="
                f"{_anchor_val!r}) but mpmath is unavailable — cannot establish the muon "
                "q_at/_MP family; refusing to fall back to proton silently."
            ) from _ie

        # EXACT as of 2026-09-19 (bean `qou-oiz3`).
        _q_int_muon_cache: dict = {}
        _q_int_dps_floor = 50

        def _q_int(n, _qat=_q_at, _cache=_q_int_muon_cache, _floor=_q_int_dps_floor):
            """Quantum integer [n]_q at the IDEAL/MUON anchor, exact mpmath
            at ``max(mp.dps, 50)``. Returns an ``mpf``."""
            import mpmath as _m
            d = max(_m.mp.dps, _floor)
            key = (n, d)
            val = _cache.get(key)
            if val is None:
                with _m.workdps(max(_m.mp.dps, d + 10)):
                    qq = _qat(d + 10)
                    v = (qq ** n - qq ** (-n)) / (qq - 1 / qq)
                with _m.workdps(max(_m.mp.dps, d)):
                    val = +v
                _cache[key] = val
            return val

        return {
            "Q": _q_f64,
            "HBAR_Q": _hbar_q,
            "HBAR_Q_SQ": _hbar_q_sq,
            "Q_INV": _q_inv,
            "HA": _ha,
            "E_CROSS": _e_cross,
            "S_SKEIN": _s_skein,
            "TWO_Q": _two_q,
            "TANH_LN_Q": _tanh_ln_q,
            "LN_Q": _ln_q,
            "Q_50_DIGIT_STR": _q50_str,
            "log_q": _log_q,
            "q_int": _q_int,
            "q_int_err": _q_int_err,
            "Q_INV_ERR": _q_inv_err,
            "HA_ERR": _ha_err,
            "E_CROSS_ERR": _e_cross_err,
            "S_SKEIN_ERR": _s_skein_err,
            "TWO_Q_ERR": _two_q_err,
            "TANH_LN_Q_ERR": _tanh_ln_q_err,
            "Q_MP": _q_mp,
            "Q_INV_MP": _q_inv_mp,
            "HBAR_Q_MP": _hbar_q_mp,
            "HBAR_Q_SQ_MP": _hbar_q_sq_mp,
            "HA_MP": _ha_mp,
            "E_CROSS_MP": _e_cross_mp,
            "S_SKEIN_MP": _s_skein_mp,
            "TWO_Q_MP": _two_q_mp,
            "TANH_LN_Q_MP": _tanh_ln_q_mp,
            "LN_Q_MP": _ln_q_mp,
            "q_at": _q_at,
            "q_str": _q_str,
        }
    except Exception as _exc:
        # NO SILENT FALLBACK: an unreadable/non-canonical q-pinning witness under the
        # ideal anchor must HARD-FAIL, not leave the proton `import *` values in place
        # (which would silently proton-drift the witness). A requested muon anchor that
        # cannot be satisfied is an error, never a silent proton result.
        raise RuntimeError(
            f"q_parameter: ideal/muon anchor requested (QOU_Q0_ANCHOR={_anchor_val!r}) but "
            f"the muon override could not be established: {_exc!r}. Refusing to fall "
            "back to proton silently (bean yfvb / tnjb anti-corruption)."
        ) from _exc


if _anchor in ("ideal", "muon", "canonical"):
    globals().update(_build_muon_anchor_overrides(_anchor))
