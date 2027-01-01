import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the Conditional row "binding with layer-spacing Pauli ladder" of the accuracy
 * scorecard (owner, 2026-12-06: "One family row, both instances"). Content-bearing Lean class, no instance.
 */
export default conjecture({
  label: "conj:layer-spacing-law",
  title: "Pauli-ladder spacing law over the tetrahedral fold layers",
  lean: { ref: "qou:QOU.Nuclear.LayerSpacingConjectures.LayerSpacingLaw" },
  tags: ["nuclear-binding", "symmetry-energy", "beta-decay"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): LayerSpacingCrossRatio.lean; hidden U(1) audit sections 21 and 28" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`braid_relation`, `eigenline_cross_ratio`, over any commutative ring) | Lean: class `LayerSpacingLaw` and theorems `family_coeff`, `radius_instance`, `fixed_instance`, `IsAsymCoeff` in [`LayerSpacingConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/LayerSpacingConjectures.lean)." },
    { kind: "note", date: "2026-12-28", body: "Scope paragraph added (owner card 2026-12-28 21:02Z, \"Yes, add the averaged reading\"): a(A) is the coefficient of the layer-averaged ladder. Lean LayerSpacingExactLadder.lean; layer-signature test computations/probes/quartet_count_shape/RESULTS-layer-signature.md; audit docs/audits/2026-12-25-layer-spacing-exact-ladder.md." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-cojh: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
