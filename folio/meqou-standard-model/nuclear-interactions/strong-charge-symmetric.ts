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
  uses: ["meqou-foundations:prop:quantum-schur-weyl-duality"],
  tags: ["nuclear-binding"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card 2027-01-01 (20:19Z) \"Yes, use the better-bound side\": the choice of side is gone. The production strong part takes the better-bound of the two placements; `StrongPlacementMirror.lean` (`better_side_comm`, `better_side_unique`) proves that this is symmetric and the only such function. The identification of the strong part with a readout stays." },
    { kind: "status", date: "2026-12-13", body: "Owner card 2026-12-13 (13:03Z) \"Relabel (Recommended)\": the premise is recorded as an identification (the strong part is a weight-space readout) plus one named choice (the neutron-rich side of the placement). Charge symmetry of a readout is proved in `QOU/Nuclear/StrongChargeSymmetryFromWeightMirror.lean`; audit docs/audits/2026-12-13-g4-production-binding-identification-vs-choice.md." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `StrongChargeSymmetric` and theorems `mirrorSym_comm`, `eq_mirrorSym_of_symm_of_agree`, `mirrorSym_ne_of_not_symm` in [`MirrorPlacementSymmetry.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/MirrorPlacementSymmetry.lean)." },
  ],
});
