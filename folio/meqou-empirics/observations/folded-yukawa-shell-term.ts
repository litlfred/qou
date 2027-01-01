import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:folded-yukawa-shell-term",
  title: "Shell term of the folded-Yukawa well at the strand-pair bond range",
  lean: { ref: "qou:QOU.Nuclear.FoldedYukawaShellTerm.ShellTerm" },
  tags: ["nuclear-binding", "shell-structure", "spin-orbit"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): owner-ruled premises in Lean" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`CrossingStrandBondRangeHypothesis`, `pair_range`) | (`RadialSpinOrbitReductionHypothesis`) | Lean: class `ShellTerm` and theorems `range_pair`, `spinOrbit_eq`, `deltaB_swap`, `binding_sub_place` in [`FoldedYukawaShellTerm.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/FoldedYukawaShellTerm.lean); producer `computations/nuclear_shell_term.py`; audit `docs/audits/2026-12-04-finite-surface-and-coulomb-shape.md` (D12 to D14)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-5rnm: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
