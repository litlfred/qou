import { definition } from "../../schema/builders";

export default definition({
  label: "def:coulomb-cell-fibre-steps",
  renamedFrom: ["conj:coulomb-cell-fibre-steps"],
  title: "The Coulomb cell of the nuclear charge radius",
  lean: { ref: "qou:QOU.Nuclear.CoulombCellFibreSteps.CellFibreSteps" },
  tags: ["coulomb", "nuclear-radius", "mirror-nuclei", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card of 2027-01-01, option tapped \"A Yes, one rule (Recommended)\": a choice of the model becomes a definition. Kind conjecture -> definition; the value c = q^2 is unchanged and its row was already Selected. The choice is cut to one rule by `prop:coulomb-cell-mirror-fork`. Lean: class `CellFibreSteps`, no instance. Bean qou-fcct. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-nuclear-geometry-choices/`." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The value $c = q_0^2$ was ruled by the owner on 2026-12-04 (with $Z(Z-1)$ and unsigned holonomy)\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `CellFibreSteps` and theorems `c_eq_sq`, `c_add_inv`, `c_sub_inv` in [`CoulombCellFibreSteps.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/CoulombCellFibreSteps.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-fcct: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
