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
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-cojh: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
