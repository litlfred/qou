import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rank-three-octonion-and-jimbo-three-strand-commutation",
  renamedFrom: ["prop:sm-colour-three-strand-action"],
  title: "Jimbo $U_q(\\mathfrak{sl}_3)$ coproducts and the octonionic $\\mathfrak{su}(3)$ derivation action commute with three-strand crossings",
  proofs: ["prf:rank-three-octonion-and-jimbo-three-strand-commutation"],
  uses: ["prop:skew-primitive-coproduct-braid-commutation"],
  lean: {
    ref: "qou:QOU.Eightfold.FureyIdeal.colour_three_strand",
  },
  cites: ["jimbo1986", "furey2016"],
  tags: ["hecke-algebra", "octonion", "schur-weyl", "three-strand"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body: "Sorry-free (`QOU/StandardModel/ColourBridge.lean` Part 3: `jimbo_three_strand_commutes`, `qDelta2_classical`, `lie3End`, `lie3End_injective`, `lie3End_commutes_of_mem_slEnd`; `QOU/EightfoldWay/FureyIdealTowerTest.lean`: `colour_three_strand`). Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
});
