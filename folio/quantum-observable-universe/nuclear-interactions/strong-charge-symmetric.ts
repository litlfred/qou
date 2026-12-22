import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the mirror rule of the production strong binding (owner card answers
 * 2026-12-05 09:54Z "Test it as a probe first" and 10:06Z "Wire it as a Conditional row";
 * PR #11776, bean qou-ymc9). Axiomatised as a content-bearing Lean class with no instance on the
 * production evaluator.
 */
export default conjecture({
  label: "conj:strong-charge-symmetric",
  title: "The strong part of the binding is charge symmetric",
  lean: { ref: "qou:QOU.Nuclear.MirrorPlacement.StrongChargeSymmetric" },
  uses: [],
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `StrongChargeSymmetric` and theorems `mirrorSym_comm`, `eq_mirrorSym_of_symm_of_agree`, `mirrorSym_ne_of_not_symm` in [`MirrorPlacementSymmetry.lean`](../lean/QOU/Nuclear/MirrorPlacementSymmetry.lean)." },
  ],
});
