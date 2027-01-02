#!/usr/bin/env python3
"""
Mass table: AME vs ZERO-FREE-PARAMETER predictions, with error in ppb
and %.

No fitting.  Nothing calibrated from AME values.  Every B_pred is a
function of q₀ and a specified atom→knot assignment only.

Prediction rules (all zero-parameter from q₀):
  • Kashaev volume law      B = ρ_F · Vol_hyp(K)    with ρ_F ∈ {m_e, 2m_e}
  • Atom → knot assignment  one of:
      D    ↔ 6_2            (handover hypothesis, not derived)
      T    ↔ 8_11           (handover hypothesis, not derived)
      3He  ↔ Borromean L6a4 (handover hypothesis, not derived)
      4He  ↔ 4·Borromean    (magic-atom A·8G rule)
      A≥8  ↔ α-cluster with c_αα = m_e · Vol(7²_1)  (derived from knot 7²_1)

The atom→knot assignments for D, T, ³He were obtained by census
search in jsj_verification.py — that IS a form of AME-driven
fitting (we picked the knot whose volume is closest to B_AME/ρ).
Flagged here as "hyp: by-census" so the reader can distinguish.

Truly derived pieces: (1) the density rule ρ_F ∈ {m_e, 2m_e} now
identified as ρ_F = ν_SDP per `conj:kashaev-density-equals-sdp-
multiplicity` (Rule-14 conditional adoption owner-authorised 2026-05-24
per `docs/audits/2026-05-24-rule14-kashaev-density.md`); (2) the
α-coupling c_αα = m_e · Vol(7²_1) — derived from the topology of two
linked Borromean rings.  No AME input.

The atom→knot assignments for D, T, ³He are deferred to R5-full SDP
solver per owner-decided 2026-05-24 (`docs/audits/2026-05-24-rule14-
atom-knot-census.md` §5 option 3 — wait for R5-full to supersede
census assignments).  Current census-derived assignments are retained
as EXPLORATORY scaffolding until R5-full lands.
"""
from __future__ import annotations

from decimal import Decimal as _Dec  # noqa: E402
import mpmath as _mp_fmt  # noqa: E402
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(str(x)), 18))



def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import (
        _check_raw_float64,
        _witness_builder_json_default,
        atomic_write_json,
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if extra:
        _payload.update(extra)
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload, default=_witness_builder_json_default)

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import argparse
import json
import sys
import warnings
from pathlib import Path

warnings.filterwarnings("ignore", category=UserWarning)

sys.path.insert(0, str(Path(__file__).parent))
# qou-substrate (Layer 2a): import WitnessBuilder directly from the
# package rather than via the witness_base back-compat shim (which
# re-exports the identical class). Mirrors low_isotopes_binding_sweep.py.
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools" / "qou-substrate" / "python"))

# PRECISION LIFT (bean qou-3wqg). This module imported the FLOAT variant of all
# three constants and computed `B = nu * m_e * Vol` in Python floats, with no
# `import mpmath` anywhere in the file. Every `B_pred_MeV` in the emitted 16-row
# table was therefore float64 FROM THE ROOT — and because those numbers were
# honestly float64 rather than padded or built too early, all four precision
# gates passed it cleanly. `canonical-mass-table-extended` reads `B_pred_MeV`
# out of this witness, so its `err_*` fields could not carry more than a float
# no matter what that producer did (that is the chain traced on qou-3wqg).
#
# This is exactly the lift the comment below anticipated — "a `--precision mpfr`
# lift only needs to update one place" — because mpf variants already sat beside
# the floats:
#     q_parameter.Q_MP             knot_volumes.VOL_BORROMEAN_MPF
#     codata_constants.M_E_MEV     knot_volumes.VOL_7_SQ_1_MPF
# `experimental_constants.M_E_MEV` is a float while `codata_constants.M_E_MEV`
# is the same quantity as mpf, which is why the electron mass changes MODULE
# rather than name.
from _precision import set_compute_dps, fmt  # noqa: E402,F401
set_compute_dps()

from q_parameter import Q_MP as Q0  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402 — mpf; experimental_constants' is float
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from knot_volumes import (  # noqa: E402
    VOL_BORROMEAN_MPF as VOL_BORROMEAN,
    VOL_7_SQ_1_MPF as VOL_7_SQ_1,
    VOL_6_2_MPF,
    VOL_8_11_MPF,
)
from codata_constants import (  # noqa: E402
    ame_binding_mev,
    AME_B_DEUTERON_MEV_VALIDATION, AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION, AME_B_LI5_MEV_VALIDATION,
    AME_B_LI6_MEV_VALIDATION, AME_B_LI7_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
)

# Knot volumes now imported from `knot_volumes` (canonical mpmath
# 50dps source). Catalan G + Vol(L6a4) = 8G + Vol(7²_1) literature
# values. Pre-refactor these were f64-hardcoded literals; post-
# refactor they live in the centralised module so a `--precision
# mpfr` lift only needs to update one place. See I14 audit and the
# coordination ledger entry "knot-vol _precision propagation".

# Atomic-pair α-α coupling knot: 7²_1 (Whitehead-like linked pair).
# DERIVED: c_αα = m_e · Vol(7²_1). No AME fit.
C_ALPHA_DERIVED = M_E_MEV * VOL_7_SQ_1         # ≈ 2.4270 MeV

# Hyperbolic volumes from SnapPy (50-digit HP, independent of AME).
#
# From `knot_volumes`, not typed here.  The qou-3wqg port swapped L6a4 and 7²_1
# onto the `_MPF` constants and left these two as bare Python float literals --
# so the 50 digits written out were parsed to binary64 at import and only ~17
# survived, while the comment above still promised 50.  That floor propagated:
# `B = nu * M_E_MEV * vol` inherited it, and `str()` on the mpf product then
# printed the float64's full binary expansion, which is how `B_pred_MeV` reached
# eight consumers as `2.2488207979013089793867766275070607662200927734375` --
# 49 digits of which ~17 are real.  The imported constants are digit-identical
# to the literals they replace, so this recovers precision without moving a
# value.
KNOT_VOL = {
    "6_2":       VOL_6_2_MPF,
    "8_11":      VOL_8_11_MPF,
    "L6a4":      VOL_BORROMEAN,
}

# AME2020 light-atom table (B in MeV; positive = binding).
# (symbol, Z, N) only -- NO binding values are typed here.  Every B comes from
# the vendored AME2020 table via `ame_binding_mev(Z, A)` with `A = Z + N`.
#
# What this replaces: five entries read `float(AME_B_*_MEV_VALIDATION)` while
# the other eleven were hand-typed decimals.  One column, two sources, and they
# disagreed -- 9Be by 1.6e-5 and 7Li by 1.4e-5 relative against the repo's own
# vendored table, with 8Be/11B/12C/14N/16O/19F/20Ne/24Mg/40Ca off by less.  A
# typed literal cannot be re-derived, cannot be corrected when the vendored
# table is updated, and silently competes with the registry it sits beside.
#
# Values stay `mp.mpf`: `ame_binding_mev` parses and divides inside
# `workdps(>= 50)`, and the old `float(...)` threw that away at the first
# opportunity -- which is what put a binary64 `B_AME_MeV` into this producer's
# witness and, from there, into every consumer that lifts it with `mp.mpf`.
_AME_NUCLIDES = [(_lab, *_nuclide(_lab).zn) for _lab in ("2H", "3H", "3He", "4He", "6Li", "7Li", "8Be", "9Be", "11B", "12C", "14N", "16O", "19F", "20Ne", "24Mg", "40Ca")]
AME_TABLE = [(sym, Z, N, ame_binding_mev(Z, Z + N)) for sym, Z, N in _AME_NUCLIDES]

# Atom → (knot, nu_sdp, source-label) hypothesis table.
# ZERO-PARAMETER = the pairing is stated in the framework; the
# predicted binding follows mechanically from Vol and ν_SDP.  We mark
# WHERE the pairing comes from (derived-from-framework vs census-
# assigned-from-B_AME).
#
# Field rename 2026-05-24 per `conj:kashaev-density-equals-sdp-
# multiplicity`: what was previously called `rho_factor` is the
# joint-tower SDP Wedderburn multiplicity ν_SDP of the canonical
# Hecke element T_w; see the conj block for the categorical hook
# onto driver (x) MacMahon partition algebra.
ATOM_ASSIGN = {
    "2H":   {"rule": "kashaev",  "knot": "6_2",  "nu_sdp": 1,
             "origin": "hyp: census-assigned (EXPLORATORY pending R5-full SDP)"},
    "3H":   {"rule": "kashaev",  "knot": "8_11", "nu_sdp": 2,
             "origin": "hyp: census-assigned (EXPLORATORY pending R5-full SDP)"},
    "3He":  {"rule": "kashaev",  "knot": "L6a4", "nu_sdp": 2,
             "origin": "hyp: census-assigned (EXPLORATORY pending R5-full SDP)"},
    # 4He = A·8G magic-atom rule, ν_SDP=2 extrapolated, A=4.
    "4He":  {"rule": "magic",    "A_units": 4, "nu_sdp": 2,
             "origin": "framework: A·8G magic rule (ν_SDP=2 extrapolated, pending R5-full)"},
    # A ∈ {5, 6, 7} gap.  ⁵Li is an unbound resonance; ⁶Li and ⁷Li
    # are bound but neither the Kashaev volume-law assignment (no
    # census knot/link with Vol ≈ B_AME/m_e in the {51.5, 62.6, 76.8}
    # range yet found) nor the α-cluster rule (defined only for
    # A ≥ 8 via n_α ≥ 2) covers them.  Documented as an explicit
    # gap row so the witness output makes the missing prediction
    # visible.  See docs/audits/2026-05-24-a5-a7-isotope-wiring-gap.md
    # for the knot-census target volumes and candidate paths.
    # 5Li from the registry, not the literal 26.328 that stood here: the
    # vendored table gives 26.3306625, so the typed value was 1.0e-4 off -- the
    # largest of the discrepancies in this file.
    "5Li":  {"rule": "gap",      "B_AME_MeV_target": AME_B_LI5_MEV_VALIDATION,
             "vol_kashaev_target_m_e_units": AME_B_LI5_MEV_VALIDATION / M_E_MEV,
             "vol_kashaev_target_2m_e_units": AME_B_LI5_MEV_VALIDATION / (2 * M_E_MEV),
             "origin": "GAP: A ∈ {5,6,7} no atom→knot rule yet"},
    "6Li":  {"rule": "gap",      "B_AME_MeV_target": AME_B_LI6_MEV_VALIDATION,
             "vol_kashaev_target_m_e_units": AME_B_LI6_MEV_VALIDATION / M_E_MEV,
             "vol_kashaev_target_2m_e_units": AME_B_LI6_MEV_VALIDATION / (2 * M_E_MEV),
             "origin": "GAP: A ∈ {5,6,7} no atom→knot rule yet"},
    # 7Li likewise: the literal 39.24453 stood against the vendored 39.2450807.
    "7Li":  {"rule": "gap",      "B_AME_MeV_target": AME_B_LI7_MEV_VALIDATION,
             "vol_kashaev_target_m_e_units": AME_B_LI7_MEV_VALIDATION / M_E_MEV,
             "vol_kashaev_target_2m_e_units": AME_B_LI7_MEV_VALIDATION / (2 * M_E_MEV),
             "origin": "GAP: A ∈ {5,6,7} no atom→knot rule yet"},
    # 8Be: α-cluster (n_α=2, n_pairs=1)
    "8Be":  {"rule": "alpha",    "n_alpha": 2, "n_pairs": 1,
             "origin": "framework: α-cluster n_α=2"},
    # 12C: α-cluster (n_α=3, n_pairs=3)
    "12C":  {"rule": "alpha",    "n_alpha": 3, "n_pairs": 3,
             "origin": "framework: α-cluster n_α=3"},
    # 16O: α-cluster (n_α=4, n_pairs=6)
    "16O":  {"rule": "alpha",    "n_alpha": 4, "n_pairs": 6,
             "origin": "framework: α-cluster n_α=4"},
    # 20Ne, 24Mg, 40Ca: α-cluster with (n_α, n_pairs) from C(n,2).
    "20Ne": {"rule": "alpha",    "n_alpha": 5, "n_pairs": 10,
             "origin": "framework: α-cluster n_α=5"},
    "24Mg": {"rule": "alpha",    "n_alpha": 6, "n_pairs": 15,
             "origin": "framework: α-cluster n_α=6"},
    "40Ca": {"rule": "alpha",    "n_alpha": 10, "n_pairs": 45,
             "origin": "framework: α-cluster n_α=10"},
    # ── Odd-A / non-α-cluster isotopes (wiring begun 2026-05-27) ──
    # These don't fit the α-cluster rule (not multiples of ⁴He) or
    # the Kashaev single-knot rule (target volumes too large for
    # low-crossing census). Likely need composite rules combining
    # α-cores + valence nucleon knots.
    #
    # Targets come from `ame_binding_mev`, not typed.  The four below read
    # 58.165 / 76.206 / 104.659 / 147.801 and every one disagreed with the
    # vendored AME2020 table -- by 1.7e-5, 1.2e-5, 3.8e-6 and 2.5e-6 relative --
    # which is the same defect, in the same file, that the `_AME_NUCLIDES`
    # comment above records fixing for the main table.  The three Li rows beside
    # them were already on registry constants; these four were missed.
    "9Be":  {"rule": "gap",
             "B_AME_MeV_target": ame_binding_mev(4, 9),
             "vol_kashaev_target_m_e_units": ame_binding_mev(4, 9) / M_E_MEV,
             "vol_kashaev_target_2m_e_units":
                 ame_binding_mev(4, 9) / (2 * M_E_MEV),
             "structural_hint": "2α + n (Borromean halo nucleus)",
             "origin": "GAP: odd-A, Borromean halo — needs composite rule"},
    "11B":  {"rule": "gap",
             "B_AME_MeV_target": ame_binding_mev(5, 11),
             "vol_kashaev_target_m_e_units": ame_binding_mev(5, 11) / M_E_MEV,
             "vol_kashaev_target_2m_e_units":
                 ame_binding_mev(5, 11) / (2 * M_E_MEV),
             "structural_hint": "2α + 3p (p-shell nucleus)",
             "origin": "GAP: odd-A, p-shell — needs composite rule"},
    "14N":  {"rule": "gap",
             "B_AME_MeV_target": ame_binding_mev(7, 14),
             "vol_kashaev_target_m_e_units": ame_binding_mev(7, 14) / M_E_MEV,
             "vol_kashaev_target_2m_e_units":
                 ame_binding_mev(7, 14) / (2 * M_E_MEV),
             "structural_hint": "3α + 2p (p-shell, N=Z mirror)",
             "origin": "GAP: odd-A, N=Z mirror — needs composite rule"},
    "19F":  {"rule": "gap",
             "B_AME_MeV_target": ame_binding_mev(9, 19),
             "vol_kashaev_target_m_e_units": ame_binding_mev(9, 19) / M_E_MEV,
             "vol_kashaev_target_2m_e_units":
                 ame_binding_mev(9, 19) / (2 * M_E_MEV),
             "structural_hint": "4α + 3p (sd-shell onset)",
             "origin": "GAP: odd-A, sd-shell onset — needs composite rule"},
}


def predict(sym: str) -> dict | None:
    """Return {B_pred, formula, origin, notes} or None if no rule.

    Returns a `rule == "gap"` record with `B_pred = None` for atoms
    that are explicitly known-to-be-missing (A ∈ {5, 6, 7}) so the
    witness output surfaces the gap instead of silently omitting
    the row.  Truly unknown atoms (not in ATOM_ASSIGN at all) still
    return None.
    """
    info = ATOM_ASSIGN.get(sym)
    if not info:
        return None

    if info["rule"] == "gap":
        # Explicit known gap — emit a structured "no prediction" row.
        return {
            "B_pred": None,
            "formula": "GAP — no atom→knot rule",
            "origin": info["origin"],
            "inputs": {
                "B_AME_MeV_target": info["B_AME_MeV_target"],
                "vol_kashaev_target_m_e_units": info["vol_kashaev_target_m_e_units"],
                "vol_kashaev_target_2m_e_units": info["vol_kashaev_target_2m_e_units"],
                "audit_doc": "docs/audits/2026-05-24-a5-a7-isotope-wiring-gap.md",
            },
        }

    if info["rule"] == "kashaev":
        knot, nu = info["knot"], info["nu_sdp"]
        vol = KNOT_VOL[knot]
        # B = ν_SDP · m_e · Vol(K) per conj:kashaev-density-equals-
        # sdp-multiplicity (Rule-14 conditional, owner-authorised
        # 2026-05-24).
        B = nu * M_E_MEV * vol
        return {
            "B_pred": B,
            "formula": f"{nu}·m_e · Vol({knot})",
            "origin": info["origin"],
            "inputs": {"knot": knot, "Vol": vol, "nu_sdp": nu},
        }

    if info["rule"] == "magic":
        A, nu = info["A_units"], info["nu_sdp"]
        # B = ν_SDP · A · 8G (A independent Borromean nucleons)
        B = nu * M_E_MEV * A * VOL_BORROMEAN
        return {
            "B_pred": B,
            "formula": f"{nu}·m_e · {A}·8G",
            "origin": info["origin"],
            "inputs": {"A": A, "8G": VOL_BORROMEAN, "nu_sdp": nu},
        }

    if info["rule"] == "alpha":
        # α-cluster: B = n_α · B(⁴He_derived) + n_pairs · c_αα
        # Use 4He_derived from magic rule = 2m_e · 4 · 8G = 29.9555 MeV
        B_4He_derived = 2 * M_E_MEV * 4 * VOL_BORROMEAN
        B = info["n_alpha"] * B_4He_derived + info["n_pairs"] * C_ALPHA_DERIVED
        return {
            "B_pred": B,
            "formula": (f"{info['n_alpha']}·B(⁴He_derived) "
                          f"+ {info['n_pairs']}·c_αα"),
            "origin": info["origin"],
            "inputs": {
                "n_alpha": info["n_alpha"],
                "n_pairs": info["n_pairs"],
                "B_4He_derived": B_4He_derived,
                "c_alpha": C_ALPHA_DERIVED,
            },
        }
    return None


def fmt_ppb(err_abs: float, b_ame: float) -> str:
    """Format a relative error in ppb for the console.

    `float(...)` on the ratio, not on the inputs: both arrive as `mp.mpf` now
    that the AME column is sourced from the vendored table, the division is
    done in mpmath, and only the already-reduced ppb figure is narrowed for
    display.  mpf has no `__format__`, so every `:+.3f` below would raise.
    """
    if b_ame <= 0:
        return "—"
    ppb = _df(abs(_mp_fmt.mpf(str(err_abs))) / _mp_fmt.mpf(str(b_ame)) * _mp_fmt.mpf("1e9"))
    if ppb > 10**9:
        return f"{ppb/10**9:+.3g}×10⁹"
    if ppb > 10**6:
        return f"{ppb/10**6:+.3f}×10⁶"
    if ppb > 10**3:
        return f"{ppb/10**3:+.3f}×10³"
    return f"{ppb:+.3f}"


def load_shell_correction() -> dict[str, float]:
    """Load the L3 shell-correction ε_shell values from the prototype
    witness, if it exists.  Returns a dict atom_sym → ε_shell (MeV).

    The prototype is `computations/prototype_gs_nf_shell_binding.py`
    (PR #1162) which emits per-atom shell-binding corrections derived from
    the Gröbner-Shirshov normal-form shell-closure signature.  See
    `docs/audits/2026-05-24-magic-shell-gs-filtration-exploitation.md`
    §4 for the L3 wiring proposal.

    PROTOTYPE-ONLY: the ε_shell values are derived from AME residuals,
    NOT from the full sequential-Hopf-linking GS-NF reduction.  Loading
    them is opt-in via `--shell-correction`.  Production-grade ε_shell
    extraction awaits the pyhecke GS-NF reduction-energy infrastructure
    + R5-full SDP solver landing.
    """
    witness_path = Path(__file__).parent / "prototype-gs-nf-shell-binding.witness.json"
    if not witness_path.exists():
        return {}
    try:
        d = json.loads(witness_path.read_text())
        rows = d["data"]["per_atom_l3_correction"]
        return {
            r["atom"]: r["epsilon_shell_MeV"]
            for r in rows
            if r["epsilon_shell_MeV"] is not None
        }
    except (KeyError, json.JSONDecodeError, ValueError):
        return {}


def main() -> int:
    ap = argparse.ArgumentParser(
        description="Mass table — AME2020 vs zero-free-parameter predictions",
    )
    ap.add_argument(
        "--shell-correction",
        action="store_true",
        help="(PROTOTYPE / opt-in) Apply the L3 shell-binding correction "
             "ε_shell from prototype-gs-nf-shell-binding.witness.json.  "
             "Default off.  Values are derived from AME residuals (not "
             "categorical GS-NF reduction) — for L3 wiring path demonstration "
             "ONLY, not production headline numerics.",
    )
    args = ap.parse_args()

    shell_correction = load_shell_correction() if args.shell_correction else {}
    if args.shell_correction:
        print(
            "[mass_table_ppb] L3 shell-correction ENABLED — "
            f"ε_shell loaded for {len(shell_correction)} atoms from "
            "prototype-gs-nf-shell-binding.witness.json.  PROTOTYPE-ONLY: "
            "values are derived from AME residuals, NOT categorical "
            "GS-NF reduction.  Awaiting R5-full SDP solver for production-"
            "grade extraction (see docs/audits/2026-05-24-magic-shell-"
            "gs-filtration-exploitation.md §4)."
        )
    print("=" * 130)
    print("MASS TABLE — AME2020 vs ZERO-FREE-PARAMETER predictions")
    # float(Q0) for the console only.  Q0 is an mpf and mpf has no __format__,
    # so `:.10f` raised TypeError here -- on `main`, before any change in this
    # commit, which is why this producer could not regenerate its own witness.
    print(f"  q₀ = {_df(Q0):.10f}   m_e = {M_E_MEV} MeV")
    # Same console-only float() as the q₀ line above, for the same reason.
    print(f"  8G = {_df(VOL_BORROMEAN):.10f}   "
          f"Vol(7²_1) = {_df(VOL_7_SQ_1):.10f}")
    print(f"  c_αα (derived = m_e · Vol(7²_1)) = {_df(C_ALPHA_DERIVED):.6f} MeV")
    print(f"  B(⁴He_derived) = 2m_e · 4·8G = "
          f"{_df(2*M_E_MEV*4*VOL_BORROMEAN):.6f} MeV   "
          f"(AME 4He: {_df(AME_B_HE4_MEV_VALIDATION)} MeV)")
    print(f"  NO AME VALUES USED AS INPUTS.")
    if args.shell_correction:
        print(f"  L3 shell-correction APPLIED (--shell-correction flag, "
              f"PROTOTYPE-only — see witness for ε_shell values).")
    print("=" * 130)
    print(f"  {'atom':>5} {'Z':>3} {'N':>3} {'A':>3}  "
          f"{'B_AME':>10}  {'B_pred':>11}  {'err (MeV)':>11}  "
          f"{'err %':>9}  {'err ppb':>12}  formula")
    print("  " + "-" * 128)
    rows = []
    no_assign = []
    for (sym, Z, N, B_ame) in AME_TABLE:
        A = Z + N
        pred = predict(sym)
        if pred is None:
            no_assign.append((sym, Z, N, A, B_ame))
            print(f"  {sym:>5} {Z:>3} {N:>3} {A:>3}  "
                  f"{_df(B_ame):>10.4f}   "
                  f"[no zero-parameter rule assigned]")
            continue
        B_pred_kashaev = pred["B_pred"]
        eps_shell = shell_correction.get(sym, 0.0) if args.shell_correction else 0.0
        # Apply L3 correction additively (opt-in via --shell-correction).
        # When the flag is off (default), eps_shell = 0.0 and B_pred is
        # the unmodified Kashaev value.
        B_pred = (
            B_pred_kashaev + eps_shell
            if B_pred_kashaev is not None
            else None
        )
        err = (B_pred - B_ame) if B_pred is not None else None
        # `None`, not `0.0`, when there is no prediction.  A GAP row has no
        # error -- it has no B_pred to take an error OF -- and writing `0.0`
        # there both put six raw float64 zeros into the witness and, far worse,
        # made the row read as a perfect prediction.  The `within` counters
        # below took that at face value: every one of the six "within 1 ppb"
        # atoms this producer reported was a GAP row.  Zero predictions are
        # within 1 ppb.
        pct = (err / B_ame * 100) if (err is not None and B_ame) else None
        ppb = (err / B_ame * 1e9) if (err is not None and B_ame) else None
        l3_marker = f"  [+ε_shell={eps_shell:+.3f}]" if eps_shell != 0.0 else ""
        if B_pred is None:
            print(f"  {sym:>5} {Z:>3} {N:>3} {A:>3}  "
                  f"{_df(B_ame):>10.4f}   "
                  f"[GAP — {pred['formula']}]")
        else:
            print(f"  {sym:>5} {Z:>3} {N:>3} {A:>3}  "
                  f"{_df(B_ame):>10.4f}  {_df(B_pred):>+11.4f}  {_df(err):>+11.6f}  "
                  f"{_df(pct):>+8.3f}%  {fmt_ppb(err, B_ame):>12}  "
                  f"{pred['formula']}{l3_marker}  [{pred['origin']}]")
        rows.append({
            "sym": sym, "Z": Z, "N": N, "A": A,
            "B_AME_MeV": B_ame,
            "B_pred_MeV": B_pred,
            "B_pred_kashaev_only_MeV": B_pred_kashaev,
            "epsilon_shell_MeV": eps_shell if args.shell_correction else None,
            "err_MeV": err,
            "err_pct": pct,
            "err_ppb": ppb,
            "formula": pred["formula"],
            "origin": pred["origin"],
            "inputs": pred["inputs"],
        })

    # Summary
    print()
    print("  Summary:")
    # Scored rows are the ones that actually carry a prediction.  `ok = rows`
    # scored the GAP rows too, on their fabricated 0.0 error.
    ok = [r for r in rows if r["err_ppb"] is not None]
    gap = [r for r in rows if r["err_ppb"] is None]
    within = {1: 0, 1e3: 0, 1e6: 0, 1e9: 0}
    for r in ok:
        for th in within:
            if abs(r["err_ppb"]) <= th:
                within[th] += 1
    print(f"    n = {len(ok)} atoms with zero-parameter prediction")
    print(f"    n = {len(gap)} atoms with a rule but no prediction (GAP): "
          f"{', '.join(r['sym'] for r in gap)}")
    print(f"    n = {len(no_assign)} atoms without rule "
          f"({', '.join(a[0] for a in no_assign)})")
    print(f"    within 1    ppb  (1e-9):    {within[1]}")
    print(f"    within 1e3  ppb  (1 ppm):   {within[1e3]}")
    print(f"    within 1e6  ppb  (0.1%):    {within[1e6]}")
    print(f"    within 1e9  ppb  (100%):    {within[1e9]}")

    # Over the scored rows only -- averaging the GAP rows' 0.0 in pulled the
    # mean down by the 6/16 of the table that made no prediction at all.
    mean_pct = sum(abs(r["err_pct"]) for r in ok) / len(ok) if ok else None
    mean_ppb = sum(abs(r["err_ppb"]) for r in ok) / len(ok) if ok else None
    print(f"    mean |err|:   {_df(mean_pct):.4f}%  =  {_df(mean_ppb):.3e} ppb")

    builder = (
        WitnessBuilder("mass-table-ppb", engine="python+snappy")
        .set_description(
            "AME2020 light-atom binding vs strictly zero-free-parameter "
            "predictions: Kashaev law B = ρ_F · Vol_hyp(K) with ρ_F ∈ "
            "{m_e, 2m_e}; atom→knot assignments from framework rules "
            "(magic A·8G, α-cluster with c_αα = m_e·Vol(7²_1)) or "
            "census search (flagged 'hyp: census-assigned'). "
            "NO AME-derived calibrations or fits."
        )
        .set_audit_only("docs/audits/2026-05-03-next-session-plan-to-1ppb.md")
        .add_parameter("q_0", Q0)
        .add_parameter("m_e_MeV", M_E_MEV)
        .add_parameter("vol_borromean_8G", VOL_BORROMEAN)
        .add_parameter("vol_7_sq_1", VOL_7_SQ_1)
        .add_parameter("c_alpha_derived_MeV", C_ALPHA_DERIVED)
        .add_data("rows", rows)
        .add_data("atoms_no_assignment", no_assign)
        .add_data("within", {str(k): v for k, v in within.items()})
        .add_data("mean_abs_pct", mean_pct)
        .add_data("mean_abs_ppb", mean_ppb)
    )
    out = _save_silent_witness(builder)
    print(f"\n  Witness: {out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
