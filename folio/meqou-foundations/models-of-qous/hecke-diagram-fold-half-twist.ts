import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-diagram-fold-half-twist",
  renamedFrom: ["prop:type-b-folding-half-twist"],
  title: "The diagram fold of the Hecke algebra on $n$ generators is conjugation by the positive half twist",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.HalfTwist.half_twist_every_item",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:hecke-diagram-fold-half-twist"],
  cites: ["garside1969"],
  tags: ["type-b-folding", "half-twist", "garside", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.BraidsAndKnots.HalfTwist.half_twist_every_item (QOU/BraidsAndKnots/HalfTwistEveryItem.lean); before, it named halfTwist_mul_eq_fold_mul only. Item 1 is stated for every monoid with the braid relations and far commutation. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
  ],
});
