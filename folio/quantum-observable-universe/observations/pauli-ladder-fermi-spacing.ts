import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:pauli-ladder-fermi-spacing",
  title: "Pauli-ladder spacing at the radius-law Fermi energy",
  lean: { ref: "qou:QOU.Nuclear.PauliLadderFermiSpacing.FermiSpacing" },
  tags: ["nuclear-binding", "symmetry-energy", "beta-decay"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-v0gn: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
