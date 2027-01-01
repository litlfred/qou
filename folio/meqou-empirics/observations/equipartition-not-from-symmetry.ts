import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:equipartition-not-from-symmetry",
  title: "The symmetry of the generations does not give equipartition",
  lean: { ref: "qou:QOU.MassTheory.EquipartitionScaling.symmetry_does_not_give_equipartition" },
  proofs: ["prf:equipartition-not-from-symmetry"],
  tags: ["koide", "tau-lepton", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 20:15Z, \"Yes, add both to PR 22591\". Items 1 to 3 are the three conjuncts of `symmetry_does_not_give_equipartition` in `QOU/MassTheory/EquipartitionScaling.lean`. Compiled on Lean 4.35, sorry-free, axioms propext, Classical.choice, Quot.sound. No measured value enters. Bean qou-kbeq." },
  ],
});
