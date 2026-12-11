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
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `FermiSpacing` and theorem `asymmetry_coefficient` in [`PauliLadderFermiSpacing.lean`](../lean/QOU/Nuclear/PauliLadderFermiSpacing.lean); the ladder identities are `sym_energy_even`, `delta3_even_centre` and `delta3_odd_centre` in [`PauliLadderSymmetry.lean`](../lean/QOU/Nuclear/PauliLadderSymmetry.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-v0gn: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
