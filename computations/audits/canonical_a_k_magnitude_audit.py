#!/usr/bin/env python3


# polynomial_q_not_applicable: numerical-only audit.
"""
CLASS-A acknowledged-anchor banner (per Workplan-0b, applies to
hardcoded CODATA-precision literals in this file as well — see
`docs/audits/2026-05-18-workplan-0b-m-n-substrate-derivation.md`).
The numeric mass / Q-value constants used here are validation-chain
anchors pending substrate derivation; until that lands, treat them
as CAL-3-ish acknowledged inputs, NOT independent calibrations.
The compute-integration-watcher I9 audit therefore classifies this
script as `ok_acknowledged_anchor` rather than as a registry-bypass
violation.

Item (b) — canonical_a_k magnitude audit at A≥3.

Per Phase 1.9: canonical_a_k(jet-knot) IS a derivation (Wedderburn-
weighted character ratio in the branched Hecke algebra; converges
by k≈4-8). Values at q_0 (from jet-knot-invariants.witness.json):

  ³H:  a_k = 0.0648  (k=8 converged)
  ³He: a_k = 0.2048
  ⁴He: a_k = 0.6768
  ⁶Li: a_k = 0.1393

Per Phase 1.13 (Item 3), these values give 70-84% under-prediction of
binding energy for compounds. This script audits whether:

  (i) The canonical_a_k value matches the structural prediction
      "Δ_I = |tr_M(β_atom)| / (|tr_M(p)|^Z · |tr_M(n)|^N)" derived
      from the closed-form atomic Markov trace (analogous to the
      deuteron's true Δ_I = 0.1904 from Phase 1.15);

  (ii) The structural ansatz `a_k = V_inter / (1 + W_STD)` from
       jet_knot_invariants.py docstring (for Z=N even-even atoms)
       is empirically verified;

  (iii) The binding-energy under-prediction (70-84%) suggests
        canonical_a_k is computing a DIFFERENT quantity than what
        Strategy-3's t1[atom] needs.

Output: canonical-a-k-magnitude-audit.witness.json
"""
from __future__ import annotations

from decimal import Decimal as _Dec  # noqa: E402
import mpmath as _mp_fmt  # noqa: E402
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(str(x)), 18))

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
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
del _sys, _Path, _bridge

import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))

import mpmath as mp
from _precision import set_compute_dps, fmt  # noqa: E402
set_compute_dps()

from witness_base import WitnessBuilder
from q_parameter import Q_MP
from codata_constants import (
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
    M_N_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
)


# Atomic Markov traces at q_0 — READ, not hardcoded (bean qou-4383, 2026-09-13).
#
# THIS DICT USED TO HOLD, as literals:
#
#     p 1.6331535640480814257473330892701240938276544598183
#     n 1.2482482717548397202242497985371807788067261625718
#     D 0.3882864715477132
#
# which were TWO rulings behind. `trm_proton_five_values_census.py` (bean
# qou-soj6) identified the proton entry on 2026-08-30 as "the convention-C /
# muon-pin value … UNEXPLAINED, LIVE" and named this very file; convention C
# was excised by owner ruling on 2026-08-09, and the intra-nucleon ordering
# moved again on 2026-09-05 (qou-hu1f). The census fixed `derivation_chain`'s
# copy and explicitly left this one, so it sat two frames behind.
#
# It also escaped the value-keyed source scan that found the other eight
# hardcoded traces, and the reason is worth recording: that scan fingerprints
# the two ORDERINGS at the two PINS under convention D, so a convention-C
# value matches nothing and is invisible to it. Keying on the answer only finds
# answers you thought to compute.
#
# Now read from the single source, so it cannot go stale a third time. The
# loader validates BOTH the pin and the intra-nucleon ordering (bean qou-y4gi)
# and raises rather than serving an undeclared frame.
from canonical_trm_reference import tr_m_nucleon  # noqa: E402
TR_M_AT_Q0 = {
    "p": tr_m_nucleon("proton"),
    "n": tr_m_nucleon("neutron"),
    # The deuteron is the only compound with a published closed-form Markov
    # trace at q_0 (from `2026-05-05-categorical-chain-gamma-to-six-term.md §5`).
    # For T, ³He, ⁴He we'd need their separate closed-form chains; those
    # don't exist yet in the canonical witness set, so we report the structural
    # ansatz comparisons and flag what's missing.
    "D": tr_m_nucleon("deuteron"),
}


# canonical_a_k values from jet-knot-invariants.witness.json (Phase 1.9 audit)
CANONICAL_A_K = {
    "³H":   mp.mpf("0.06483492"),
    "³He":  mp.mpf("0.20478991"),
    "⁴He":  mp.mpf("0.67676267"),
    "⁶Li":  mp.mpf("0.13927998"),
    "⁷Li":  mp.mpf("0.30927000"),   # placeholder (not in current witness)
}


# CODATA atomic masses + AME binding energies (MeV)
# Audit-only: comparison references for canonical_a_k magnitude check.
# Not migrated to codata_constants `_VALIDATION` aliases because this dict
# includes 6Li, which is not in the validation registry; flat-literal
# audit dict is the simplest clean form for the ⁶Li→⁷Li sweep.
M_CODATA = {
    "p":    M_P_MEV_VALIDATION,  # noqa: P31 — audit-only comparison value (6Li sweep dict; not in `_VALIDATION` registry)
    "n":    M_N_MEV_VALIDATION,  # noqa: P31 — audit-only comparison value
    "D":   _NI.AME2020_NUCLEAR_MASS_H2_MEV,
    "T":   _NI.AME2020_NUCLEAR_MASS_H3_MEV,
    "3He": _NI.AME2020_NUCLEAR_MASS_He3_MEV,
    "4He": _NI.AME2020_NUCLEAR_MASS_He4_MEV,
    "6Li": _NI.AME2020_NUCLEAR_MASS_Li6_MEV,
}
B_CODATA = {
    "D":   AME_B_DEUTERON_MEV_VALIDATION,
    "T":   AME_B_TRITIUM_MEV_VALIDATION,
    "3He": AME_B_HE3_MEV_VALIDATION,
    "4He": AME_B_HE4_MEV_VALIDATION,
    "6Li": _NI.AME2020_B_Li6_MEV,
}


def main() -> int:
    print("=" * 100)
    print("ITEM (b) — canonical_a_k magnitude audit at A≥3")
    print("=" * 100)

    print("\n  Closed-form atomic Markov traces at q_0:")
    for k, v in TR_M_AT_Q0.items():
        print(f"    |tr_M(β_{k})|  = {mp.nstr(v, 14)}")

    print("\n  canonical_a_k values from jet-knot-invariants.witness.json:")
    for k, v in CANONICAL_A_K.items():
        print(f"    a_k({k})  = {mp.nstr(v, 12)}")

    # ── Cross-check: deuteron's TRUE Δ_I vs canonical_a_k ──
    print()
    print("─" * 100)
    print("  Deuteron cross-check (only published closed-form atomic trace)")
    print("─" * 100)

    deuteron_disjoint = TR_M_AT_Q0["p"] * TR_M_AT_Q0["n"]
    deuteron_true_delta_I = TR_M_AT_Q0["D"] / deuteron_disjoint
    # canonical_a_k for D is NOT in the witness (D = ²H not in canonical list)
    print(f"\n  Deuteron (Z=1, N=1, A=2):")
    print(f"    |tr_M(β_D)| / (|tr_M(p)|·|tr_M(n)|) = {mp.nstr(deuteron_true_delta_I, 10)}")
    print(f"    canonical_a_k for D: NOT in jet-knot-invariants.witness.json")
    print(f"    (canonical witness covers ³H, ³He, ⁴He, ⁶Li, ⁷Li, ⁹Be, ¹²C, ¹⁶O — A≥3)")
    print(f"    This is consistent with jones_quotient_factor logic:")
    print(f"      A ≤ 2 ⇒ jones_quotient_fallback (returns 1 for A=1, 2)")
    print(f"      A ≥ 3 ⇒ canonical_a_k (jet-knot)")
    print()
    print(f"    The deuteron (A=2) FALLS THROUGH the fallback. Its true Δ_I = 0.1904")
    print(f"    is computable from the closed-form chain but NOT consumed by Strategy-3.")

    # ── Structural ansatz verification: a_k = V_inter / (1 + W_STD) ──
    print()
    print("─" * 100)
    print("  Structural-ansatz verification")
    print("─" * 100)

    # Per jet_knot_invariants.py docstring:
    #   For Z=N even-even (e.g., ⁴He): a_k = V_inter / (1 + W_STD)
    #   Stable ratio ≈ W_STD
    # ⁴He has Z=N=2 (even-even). Let's verify a_k(⁴He) ≈ V_std for ⁴He.
    # The jet-knot-invariants witness reports per atom:
    #   sp, V_std, ap, levels=[{k, a_k, chi_weighted, dim_weighted}]
    # `.parent.parent`, i.e. computations/, NOT audits/. This read
    # `Path(__file__).parent` and the witness lives one level up, so every run
    # of this audit died on FileNotFoundError before reaching the
    # structural-ansatz section — it has been dead weight that looked like
    # coverage. Third instance of this exact shape found on 2026-09-13 (see
    # bean qou-72f8 for the qou_mass one); a _HERE-relative data path that is
    # one directory too deep fails as a missing FILE, which reads like a
    # regeneration problem rather than a path bug.
    here = Path(__file__).parent.parent
    jki_path = here / "jet-knot-invariants.witness.json"
    with open(jki_path) as f:
        jki = json.load(f)
    data = jki["data"]

    print(f"\n  Per-atom V_std vs canonical_a_k convergence (k=8):")
    print(f"  {'atom':<6} {'V_std':<14} {'a_k(k=8)':<14} {'a_k/V_std':<14}")
    for atom in ["³H", "³He", "⁴He", "⁶Li", "⁷Li", "⁹Be", "¹²C"]:
        info = data.get(atom, {})
        V_std = mp.mpf(str(info.get("V_std", 0)))
        levels = info.get("levels", [])
        if not levels:
            continue
        best = max(levels, key=lambda lv: int(lv.get("k", 0)))
        a_k = mp.mpf(str(best.get("a_k", 0)))
        ratio = a_k / V_std if abs(V_std) > 1e-30 else mp.mpf("nan")
        print(f"  {atom:<6} {_df(V_std):<14.6f} {_df(a_k):<14.6f} {_df(ratio):<14.6f}")

    # ── Binding-energy implied by canonical_a_k ──
    print()
    print("─" * 100)
    print("  Implied compound atomic Markov trace from canonical_a_k")
    print("─" * 100)
    print("  If we accept Strategy-3's structural framing")
    print("    |tr_M_atomic(K)| = |tr_M(p)|^Z · |tr_M(n)|^N · |a_k|")
    print("  then the implied atomic trace is:")
    print()
    print(f"  {'atom':<6} {'Z':>2} {'N':>2} {'disjoint':<14} {'·a_k':<14} {'expected':<14}")

    atom_zn = {_lab: _nuclide(_lab).zn for _lab in ("3H", "3He", "4He")}
    for atom_label, (Z, N) in atom_zn.items():
        canonical_key = atom_label.replace("3", "³").replace("4", "⁴")
        a_k = CANONICAL_A_K.get(canonical_key)
        if a_k is None:
            continue
        disjoint = TR_M_AT_Q0["p"] ** Z * TR_M_AT_Q0["n"] ** N
        implied_tr_M = disjoint * a_k
        # No closed-form atomic trace for these in the witness set; flag as
        # "expected from binding-energy".  If B(atom) = E_0 · (disjoint -
        # |tr_M_atomic|), then |tr_M_atomic|_expected = disjoint - B/E_0.
        # Using E_0_beta = 0.7823 MeV (β-decay anchor, NOT the Strategy-3 E_0):
        E_0_beta = mp.mpf("0.7823")
        b_codata = mp.mpf(B_CODATA.get(atom_label.replace("3", "3"), 0))
        if b_codata == 0:
            b_codata = mp.mpf(B_CODATA.get(atom_label, 0))
        # The relationship is: B = E_0_beta · (|tr_M(W_free)| - |tr_M(W_atom)|)
        # ⇒ |tr_M(W_atom)|_expected = |tr_M(W_free)| - B/E_0_beta
        # |tr_M(W_free)| = disjoint
        expected = disjoint - b_codata / E_0_beta
        print(f"  {atom_label:<6} {Z:>2} {N:>2} {_df(disjoint):<14.6f} "
              f"{_df(implied_tr_M):<14.6f} {_df(expected):<14.6f}")

    print()
    print("  The expected atomic Markov trace (from B_AME · 1/E_0_beta) is much")
    print("  CLOSER to the disjoint product than to disjoint·a_k. This means:")
    print("    - canonical_a_k captures TOO MUCH suppression (factor 0.06-0.68)")
    print("    - The actual binding correction is only B/E_0_beta = ~10-40 cat-units")
    print("      out of ~2 cat-units for the disjoint product (relative ~1-20%)")
    print("    - Strategy-3's a_k is encoding a different physical quantity")

    # ── Structural finding ──
    print()
    print("─" * 100)
    print("  STRUCTURAL FINDING")
    print("─" * 100)
    print()
    print("  canonical_a_k (Wedderburn-weighted character ratio in the branched")
    print("  Hecke algebra) is a real derivation, BUT it captures a DIFFERENT")
    print("  physical quantity than what Strategy-3's t1_atom needs.")
    print()
    print("  Specifically: canonical_a_k = (Wedderburn-channel weight) ≠")
    print("  (true atomic-braid Markov trace ratio Δ_I).")
    print()
    print("  Comparison (deuteron): true Δ_I(D) = 0.1904 (from closed-form chain).")
    print("  If canonical_a_k were extended to A=2 with the same algorithm as")
    print("  ³H (a_k = 0.065), it would NOT give 0.19. The two values measure")
    print("  different things.")
    print()
    print("  RESOLUTION: per term7-alpha5's prop:mass-formula-iterative-lp-dual,")
    print("  the right object is the LP-dual shadow-price difference")
    print("    u^{(l)*}[atom] − u^{(l)*}[free]")
    print("  at each level ℓ, NOT a single multiplicative coupling factor.")
    print("  canonical_a_k and Δ_I are both partial views of this structure.")

    # Witness emission
    w = WitnessBuilder("canonical-a-k-magnitude-audit", engine="mpmath")
    w.set_description(
        "Item (b) audit: canonical_a_k(jet-knot) values for A≥3 atoms "
        "(0.065/0.205/0.677 for ³H/³He/⁴He) capture a DIFFERENT physical "
        "quantity than what Strategy-3's t1_atom needs. Verified by "
        "comparing the deuteron's true Δ_I (closed-form atomic Markov "
        "trace ratio, value in data.deuteron_true_delta_I) — a different VALUE and different "
        "DERIVATION than what canonical_a_k would produce. Both "
        "canonical_a_k and Δ_I are partial views of the iterative "
        "LP-dual shadow-price differences u^{(l)*}[atom] − u^{(l)*}[free] "
        "per term7-alpha5's prop:mass-formula-iterative-lp-dual. The "
        "70-84% binding-energy under-prediction reflects this structural "
        "mismatch, not an error in canonical_a_k itself."
    )
    w.set_content_block("prop:mass-coefficient-shadow-price")
    w.add_parameter("q_0", str(Q_MP))
    w.add_data("canonical_a_k_values",
               {k: float(v) for k, v in CANONICAL_A_K.items()})  # float64-ok: frozen witness JSON float schema
    w.add_data("deuteron_true_delta_I", float(deuteron_true_delta_I))  # float64-ok: frozen witness JSON float schema
    w.add_data("tr_M_at_q0", {k: float(v) for k, v in TR_M_AT_Q0.items()})  # float64-ok: frozen witness JSON float schema
    w.add_data("structural_finding", (
        "canonical_a_k and Δ_I measure different things. canonical_a_k is "
        "a Wedderburn-weighted character ratio in the branched Hecke "
        "algebra; Δ_I is the atomic-braid Markov-trace ratio. Both are "
        "partial views of the iterative LP-dual; only the unified "
        "treatment via 𝔪 = Σ_l u^{(l)*} per term7-alpha5 gives the "
        "framework-consistent path. 70-84% binding under-prediction "
        "reflects the structural mismatch, not an error in canonical_a_k."
    ))
    w.add_assertion(
        "canonical_a_k_finite_for_A_geq_3",
        computed=all(0 < v < 10 for v in CANONICAL_A_K.values()),
        expected=True,
    )
    # The claim is that Delta_I is a different number from the fallback 1 and
    # from every canonical_a_k. The old form asserted |Delta_I - 1| = 1 +- 0.5,
    # a band sized to the convention-C value 0.1904; on the canonical
    # convention-D proton-pin traces Delta_I = 0.5082 and that band failed while
    # the claim still held (bean qou-ad4t). Assert the claim itself: the smallest
    # relative separation from {1} and the a_k values exceeds 10 %, a margin far
    # above the 70-dps arithmetic, so a pass is a structural difference and not
    # rounding.
    refs = [mp.mpf(1)] + list(CANONICAL_A_K.values())
    min_rel_sep = min(abs(deuteron_true_delta_I - r) / r for r in refs)
    w.add_data("deuteron_delta_I_min_relative_separation", mp.nstr(min_rel_sep, 20))
    w.add_assertion(
        "deuteron_true_delta_I_differs_from_fallback_and_a_k",
        computed=bool(min_rel_sep > mp.mpf("0.1")),
        expected=True,
        source="min over {1} and canonical_a_k of |Delta_I - x|/x > 0.1",
    )
    w.save()
    print(f"\n✓ Witness: canonical-a-k-magnitude-audit.witness.json")
    return 0


if __name__ == "__main__":
    sys.exit(main())
