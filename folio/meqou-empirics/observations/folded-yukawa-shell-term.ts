import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:folded-yukawa-shell-term",
  title: "Shell term of the folded-Yukawa well at the strand-pair bond range",
  lean: { ref: "qou:QOU.Nuclear.FoldedYukawaShellTerm.ShellTerm" },
  tags: ["nuclear-binding", "shell-structure", "spin-orbit"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Subtraction repaired: the empty box now carries the spin-orbit shift of the well, so the term no longer grows with the box. Values with A >= 16 change. Owner card tap 17:50:23Z 2027-01-01, verbatim option \"Fix it and open the PR\" on \"Fix the box-size fault in the shell term of the main mass table?\"." },
    { kind: "status", date: "2027-01-01", body: "Strutinsky order 4 and width 6/5 hbar*omega named as two selected parameters, not derived from QOU; rows resting on this conjecture stay Conditional and name them. Owner card tap 17:26:52Z 2027-01-01, verbatim option \"Keep Conditional, say so\" on \"Does your Dec 15 ruling apply to the shell term in the main nuclear mass table?\". No value changed." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): owner-ruled premises in Lean" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`CrossingStrandBondRangeHypothesis`, `pair_range`) | (`RadialSpinOrbitReductionHypothesis`) | Lean: class `ShellTerm` and theorems `range_pair`, `spinOrbit_eq`, `deltaB_swap`, `binding_sub_place` in [`FoldedYukawaShellTerm.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/FoldedYukawaShellTerm.lean); producer `computations/nuclear_shell_term.py`; audit `docs/audits/2026-12-04-finite-surface-and-coulomb-shape.md` (D12 to D14)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-5rnm: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
