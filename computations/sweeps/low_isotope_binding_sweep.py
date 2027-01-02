#!/usr/bin/env python3


# DEPRECATION-CANDIDATE: witness was moved to fsh-guts/deprecated/computations/ in PR #554 (dead-exploratory).
# This .py script is kept in place because it is still imported by live code; revisit when the live importer is itself retired or rewired.
"""
Low-isotope mass-volume binding-energy sweep.

Applies the formalized framework from
particle-interactions §8 (thurston-volume-additivity /
mass-volume-factorization / crossing-graded-mass-expansion /
lifted-crossing-locality / frobenius-packing-density) to light
isotopes with Z = 1..10.  Includes ⁸Be (unstable, lifetime
~10⁻¹⁶ s) as a topologically meaningful α-chain node.

Strategies (in order of specificity):

  (A) Census knot match — for A = 2, 3 the complement of the
      atomic braid is a named hyperbolic knot/link from SnapPy's
      census (D → 6_2, T → 8_11, ³He → Borromean 6³_2).
      B = ρ(A) · Vol(census_knot).

  (B) α-cluster unfolding — for A ≥ 4 Z=N (α-chain atoms):
      B = n_α · B(⁴He) + C(n_α, 2) · c_αα,
      with c_αα = m_e · Vol(7²_1) = 2.425 MeV fit from ¹²C.

  (C) Partial-shell extrapolation — for odd-A or Z ≠ N atoms:
      Interpolate between nearest α-chain anchors using a linear
      "shell-filling fraction" f(A) = (A - A_below) / (A_above - A_below).
      This is a phenomenological stop-gap pending direct knot ID.

Outputs:
  low-isotope-binding-sweep.witness.json  — full sweep table,
      organized by strategy, with residuals.

Notes:
- AME2020 binding energies from published table; proton + neutron
  masses not subtracted, B is pure binding.
- No free parameters per strategy; c_αα is not a fit here
  (re-used from jsj_alpha_clustering fit of ¹²C = Vol(7²_1)·m_e).
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

# Path bridge (subdirectory refactor — Phase 2, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the cluster subdirectory. The bridge module
# also puts every other cluster subdir on sys.path so cross-
# cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import json
import sys
from pathlib import Path
from datetime import datetime, timezone

sys.path.insert(0, str(Path(__file__).parent))
import mpmath as mp  # noqa: E402
from _precision import set_compute_dps, fmt  # noqa: E402
set_compute_dps()
# The _MP / _MPF twins, not the float64 names. Both spellings exist side by
# side in these modules (the constant-module mpf migration is half done --
# bean qou-ke35), and importing the float name silently caps this whole sweep
# at f64 while the mpf value sits one identifier away.
from q_parameter import Q_MP as Q0, HBAR_Q_MP as HBAR_Q, HBAR_Q_SQ_MP as HBAR_Q_SQ
# CAL-1: m_e sourced from codata_constants registry (P31-triage Phase A).
from codata_constants import AME_B_HE4_MEV_VALIDATION, M_E_MEV as _M_E_MEV_MP

# Knot volumes — single source of truth (knot_volumes module,
# mpmath 50dps Clausen / SnapPy HP literature). Pre-refactor these
# were f64 hardcoded literals at varying precision (VOL_7_2_1 =
# 4.7495 = 4 digits, VOL_6_2 = 4.40083 = 5 digits, etc.); now all
# derive from the same 50-dps source. See knot-vol _precision
# propagation in PR #781 coordination ledger.
#
# The comment above says these "derive from the same 50-dps source", and they
# do -- but the BARE names are the f64 renderings of it, so importing them
# threw the 50 dps away at the door. The _MPF twins carry it.
from knot_volumes import (  # noqa: E402
    CATALAN_G_MPF as CATALAN_G,
    VOL_BORROMEAN_MPF as VOL_BORROMEAN,
    VOL_7_SQ_1_MPF as VOL_7_2_1,    # legacy alias preserved
    VOL_6_2_MPF as VOL_6_2,
    VOL_8_11_MPF as VOL_8_11,
)

# Kept as mpf. It was `float(_M_E_MEV_MP)`, and the comment above said why:
# "coerced to float for json-serialisable arithmetic in this script". That
# workaround is what this fix removes -- the answer to "mpf is not JSON
# serializable" is _ser() at the write, not a float64 compute. The workaround
# also did not survive contact with `70ae502091a`, which made
# AME_B_HE4_MEV_VALIDATION an mpf without giving it the same coercion, so the
# producer has died at json.dumps ever since.
M_E_MEV = _M_E_MEV_MP


def _ser(o):
    """Recursively replace mpf with its full-precision decimal string."""
    if isinstance(o, mp.mpf):
        return fmt(o)
    if isinstance(o, dict):
        return {k: _ser(v) for k, v in o.items()}
    if isinstance(o, list):
        return [_ser(v) for v in o]
    return o

# Strategy-(B) α-cluster parameters
B_4HE_MEV = AME_B_HE4_MEV_VALIDATION                      # AME2020
c_alpha_alpha_MEV = M_E_MEV * VOL_7_2_1   # ≈ 2.4269 MeV — derived, not fit here

# ── AME2020 binding energies (Z ≤ 10) ────────────────────────────
# B in MeV, source: AME2020 table; A = Z + N.
AME: list[tuple[str, int, int, mp.mpf]] = [
    # (symbol, Z, N, B_MeV)
    ("1H",   1, 0,  mp.mpf(0)),   # proton, no binding
    ("2H",   1, 1,  mp.mpf(str(_NI.AME2020_B_H2_MEV))),
    ("3H",   1, 2,  mp.mpf(str(_NI.AME2020_B_H3_MEV))),
    ("3He",  2, 1,  mp.mpf(str(_NI.AME2020_B_He3_MEV))),
    ("4He",  2, 2,  AME_B_HE4_MEV_VALIDATION),
    ("6Li",  3, 3,  mp.mpf(str(_NI.AME2020_B_Li6_MEV))),
    ("7Li",  3, 4,  mp.mpf(str(_NI.AME2020_B_Li7_MEV))),
    ("8Be",  4, 4,  mp.mpf(str(_NI.AME2020_B_Be8_MEV))),  # unstable (10⁻¹⁶ s)
    ("9Be",  4, 5,  mp.mpf(str(_NI.AME2020_B_Be9_MEV))),
    ("10Be", 4, 6,  mp.mpf(str(_NI.AME2020_B_Be10_MEV))),
    ("10B",  5, 5,  mp.mpf(str(_NI.AME2020_B_B10_MEV))),
    ("11B",  5, 6,  mp.mpf(str(_NI.AME2020_B_B11_MEV))),
    ("12C",  6, 6,  mp.mpf(str(_NI.AME2020_B_C12_MEV))),
    ("13C",  6, 7,  mp.mpf(str(_NI.AME2020_B_C13_MEV))),
    ("14N",  7, 7,  mp.mpf(str(_NI.AME2020_B_N14_MEV))),
    ("15N",  7, 8,  mp.mpf(str(_NI.AME2020_B_N15_MEV))),
    ("16O",  8, 8,  mp.mpf(str(_NI.AME2020_B_O16_MEV))),
    ("17O",  8, 9,  mp.mpf(str(_NI.AME2020_B_O17_MEV))),
    ("18O",  8, 10, mp.mpf(str(_NI.AME2020_B_O18_MEV))),
    ("19F",  9, 10, mp.mpf(str(_NI.AME2020_B_F19_MEV))),
    ("20Ne", 10, 10, mp.mpf(str(_NI.AME2020_B_Ne20_MEV))),
    ("21Ne", 10, 11, mp.mpf(str(_NI.AME2020_B_Ne21_MEV))),
    ("22Ne", 10, 12, mp.mpf(str(_NI.AME2020_B_Ne22_MEV))),
]


def strategy_A_census(symbol: str, Z: int, N: int) -> tuple[mp.mpf | None, str]:
    """Light atoms with named census knot for the atomic link."""
    A = Z + N
    if A == 2:
        # D = p + n, atomic link = knot 6_2, single-chirality
        return M_E_MEV * VOL_6_2, "census:6_2,ρ=m_e"
    if A == 3 and Z == 1:
        # T = 1p + 2n, atomic link = knot 8_11, CPT-saturated
        return 2 * M_E_MEV * VOL_8_11, "census:8_11,ρ=2m_e"
    if A == 3 and Z == 2:
        # ³He = 2p + 1n, atomic link ≈ Borromean, CPT-saturated
        return 2 * M_E_MEV * VOL_BORROMEAN, "census:Borromean,ρ=2m_e"
    return None, ""


def _alpha_chain_binding(n_alpha: int) -> mp.mpf:
    """Closed-form α-chain binding for n_α alpha clusters with
    all-pairs coupling c_αα (= m_e · Vol(7²_1)):

        B = n_α · B(⁴He) + C(n_α, 2) · c_αα.

    Shared helper used by strategy_B_alpha_cluster and
    strategy_C_partial_shell to avoid duplicated formula.
    """
    n_pairs = n_alpha * (n_alpha - 1) // 2
    return n_alpha * B_4HE_MEV + n_pairs * c_alpha_alpha_MEV


def strategy_B_alpha_cluster(symbol: str, Z: int, N: int) -> tuple[mp.mpf | None, str]:
    """α-chain atoms (A = 4 n_α, Z = N = 2 n_α)."""
    A = Z + N
    if Z != N or A % 4 != 0:
        return None, ""
    n_alpha = A // 4
    if n_alpha < 1:
        return None, ""
    n_pairs = n_alpha * (n_alpha - 1) // 2
    B_pred = _alpha_chain_binding(n_alpha)
    return B_pred, f"α-cluster:n_α={n_alpha},pairs={n_pairs}"


def strategy_C_partial_shell(symbol: str, Z: int, N: int) -> tuple[mp.mpf | None, str]:
    """Linear interpolation between nearest α-chain anchors.

    Shell-filling fraction f = (A - A_below) / (A_above - A_below)
    where A_below, A_above are the nearest α-chain mass numbers with
    Z = N = n_α · 2.

    This is phenomenological — a stop-gap pending direct knot ID
    for odd-A and asymmetric atoms.
    """
    A = Z + N
    # α-chain anchors: A = 4n with Z = N = 2n
    anchors = [4, 8, 12, 16, 20, 24]
    if A <= 4:
        return None, ""
    # Find bracketing anchors
    A_below = max((x for x in anchors if x <= A), default=4)
    A_above = min((x for x in anchors if x >= A), default=A_below)
    if A_above == A_below:
        # exactly on an anchor — use the α-chain helper directly
        n_alpha = A_below // 4
        B_below = _alpha_chain_binding(n_alpha)
        return B_below, f"anchor:{A_below}"

    n_below = A_below // 4
    n_above = A_above // 4
    B_below = _alpha_chain_binding(n_below)
    B_above = _alpha_chain_binding(n_above)
    frac = mp.mpf(A - A_below) / mp.mpf(A_above - A_below)
    B_pred = B_below + frac * (B_above - B_below)
    from decimal import Decimal as _Decimal
    return B_pred, (
        f"partial-shell:f={_Decimal(mp.nstr(frac, 20)):.3f} from A={A_below}→{A_above}"
    )


def predict(symbol: str, Z: int, N: int) -> tuple[mp.mpf, str]:
    """Apply strategies A → B → C in order; return the first that fires."""
    for strat in (strategy_A_census, strategy_B_alpha_cluster, strategy_C_partial_shell):
        B_pred, tag = strat(symbol, Z, N)
        if B_pred is not None:
            return B_pred, tag
    return mp.mpf(0), "none"


def main() -> int:
    from decimal import Decimal as _Decimal

    def _dec(x):
        return _Decimal(mp.nstr(x, 20))

    rows = []
    print(f"\n  Substrate q_0 = {_dec(Q0):.6f}")
    print(f"  m_e = {_dec(M_E_MEV):.6f} MeV, 2m_e = {_dec(2*M_E_MEV):.6f} MeV")
    print(f"  Vol(Borromean) = 8G ≈ {_dec(VOL_BORROMEAN):.4f}")
    print(f"  Vol(6_2) ≈ {_dec(VOL_6_2):.4f}, Vol(8_11) ≈ {_dec(VOL_8_11):.4f}")
    print(f"  c_αα = m_e · Vol(7²_1) ≈ {_dec(c_alpha_alpha_MEV):.4f} MeV\n")

    header = f"  {'atom':>6} {'A':>3} {'B_AME':>10} {'B_pred':>10} {'err_%':>8}  strategy"
    print(header)
    print("  " + "-" * (len(header) - 2))

    for symbol, Z, N, B_ame in AME:
        A = Z + N
        B_pred, tag = predict(symbol, Z, N)
        if B_ame == 0 and B_pred == 0:
            err_pct = mp.mpf(0)
        elif B_ame == 0:
            err_pct = mp.inf
        else:
            err_pct = mp.mpf(100) * (B_pred - B_ame) / B_ame
        print(f"  {symbol:>6} {A:>3} {_dec(B_ame):>10.4f} {_dec(B_pred):>10.4f} {_dec(err_pct):>+8.2f}  {tag}")
        rows.append({
            "symbol": symbol,
            "Z": Z,
            "N": N,
            "A": A,
            "B_AME_MeV": B_ame,
            "B_pred_MeV": B_pred,
            "residual_MeV": B_pred - B_ame,
            "error_pct": err_pct,
            "strategy": tag,
        })

    # Summary statistics by strategy
    strategy_groups: dict[str, list[dict]] = {}
    for r in rows:
        key = r["strategy"].split(":")[0] or "none"
        strategy_groups.setdefault(key, []).append(r)

    print("\n  Summary by strategy:")
    stats = {}
    for key, group in strategy_groups.items():
        ok = [r for r in group if r["B_AME_MeV"] > 0]
        if not ok:
            continue
        abs_errs = [abs(r["error_pct"]) for r in ok if abs(r["error_pct"]) != mp.inf]
        mean_err = sum(abs_errs) / mp.mpf(len(abs_errs)) if abs_errs else mp.mpf(0)
        max_err = max(abs_errs) if abs_errs else mp.mpf(0)
        print(f"    {key:>18}: n={len(ok):>2}  mean|err|={_dec(mean_err):>6.2f}%  max|err|={_dec(max_err):>6.2f}%")
        stats[key] = {"n": len(ok), "mean_abs_err_pct": mean_err, "max_abs_err_pct": max_err}

    witness = {
        "name": "low-isotope-binding-sweep",
        "description": (
            "Low-isotope (Z = 1..10) binding-energy sweep using the "
            "mass-volume factorization framework (Ch 11 §8).  Three "
            "strategies applied in order: (A) census-knot match for "
            "A ≤ 3, (B) α-cluster unfolding for Z = N, A = 4n, "
            "(C) partial-shell linear interpolation for odd-A and "
            "non-N=Z atoms.  Zero free parameters per strategy."
        ),
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "framework_refs": [
            "conj:mass-volume-factorization",
            "conj:crossing-graded-mass-expansion",
            "conj:lifted-crossing-locality",
            "rem:frobenius-packing-density",
            "rem:soft-confinement-at-q0",
        ],
        "constants": {
            "q_0": Q0,
            "hbar_q_sq": HBAR_Q_SQ,
            "M_E_MEV": M_E_MEV,
            "CATALAN_G": CATALAN_G,
            "VOL_BORROMEAN_8G": VOL_BORROMEAN,
            "VOL_6_2": VOL_6_2,
            "VOL_8_11": VOL_8_11,
            "VOL_7_2_1": VOL_7_2_1,
            "B_4HE_MEV": B_4HE_MEV,
            "c_alpha_alpha_MEV": c_alpha_alpha_MEV,
        },
        "rows": rows,
        "stats_by_strategy": stats,
    }

    out_path = Path(__file__).parent / "low-isotope-binding-sweep.witness.json"
    # Provenance stamp (bean qou-4un2): this producer writes its
    # witness directly, so nothing else records which script made
    # it -- and a re-run of an unstamped producer DELETES the
    # scriptFile a downstream pass had added. resolve and stamp the q0 anchor.
    from qou_substrate.witness import WitnessBuilder as _WB
    import os as _os  # noqa: E402 -- provenance stamp
    witness.setdefault("scriptFile", _os.path.basename(__file__))
    _WB.stamp_staleness_metadata(
        witness, script_path=__file__, engine=None, q0_anchor=None)
    out_path.write_text(json.dumps(_ser(witness), indent=2))
    print(f"\n  Wrote {out_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
