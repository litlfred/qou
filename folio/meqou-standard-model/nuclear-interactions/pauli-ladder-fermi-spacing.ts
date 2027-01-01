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
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner, 2026-12-04, for consistency with the lattice the ladder corrects; it was $\\bar\\lambda_\\pi$ before)\" and \"that tension is tracked (bean `qou-fcct`)\"." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `FermiSpacing` and theorem `asymmetry_coefficient` in [`PauliLadderFermiSpacing.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/PauliLadderFermiSpacing.lean); the ladder identities are `sym_energy_even`, `delta3_even_centre` and `delta3_odd_centre` in [`PauliLadderSymmetry.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/PauliLadderSymmetry.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-v0gn: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
