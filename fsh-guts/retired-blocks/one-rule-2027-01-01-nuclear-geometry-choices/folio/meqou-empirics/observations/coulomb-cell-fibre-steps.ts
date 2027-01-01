import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:coulomb-cell-fibre-steps",
  title: "The Coulomb cell is two meridian steps",
  lean: { ref: "qou:QOU.Nuclear.CoulombCellFibreSteps.CellFibreSteps" },
  tags: ["coulomb", "nuclear-radius", "mirror-nuclei"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The value $c = q_0^2$ was ruled by the owner on 2026-12-04 (with $Z(Z-1)$ and unsigned holonomy)\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `CellFibreSteps` and theorems `c_eq_sq`, `c_add_inv`, `c_sub_inv` in [`CoulombCellFibreSteps.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/CoulombCellFibreSteps.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-fcct: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
