import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:type-b-folding-half-twist",
  title: "The diagram fold of the Hecke algebra on $n$ generators is conjugation by the half twist",
  proofs: ["prf:type-b-folding-half-twist"],
  cites: ["garside1969"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.HalfTwist.halfTwist_folding_complete",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:hecke-diagram-fold-half-twist"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "New block (owner card \"All six as proposed\", 2026-12-15; issue #14952). Lean, sorry-free, axioms propext, Classical.choice, Quot.sound: garside_mul_gen, halfTwist_mul_eq_fold_mul, halfTwist_sq_commute, halfTwist_isUnit, fold_fixed_iff_commute in lean/QOU/BraidsAndKnots/HeckeFoldHalfTwist.lean; applied to heckeFold in type-b-folding-cpt.lean.",
    },
  ],
  tags: ["type-b-folding", "half-twist", "garside", "hecke-algebra", "cpt"],
});
