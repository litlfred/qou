import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rank-three-octonion-and-jimbo-three-strand-commutation",
  title: "Jimbo U_q(𝔰𝔩₃) coproducts and the octonionic 𝔰𝔲(3) derivation action commute with three-strand crossings",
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
      date: "2026-12-31",
      body:
        "Pulled up to Volume 0 under bean qou-axp1 (Tranche A2) from Annex C prop:sm-colour-three-strand-action. Proved sorry-free in QOU/StandardModel/ColourBridge.lean (jimbo_three_strand_commutes, qDelta2_classical) and QOU/EightfoldWay/FureyIdealTowerTest.lean:1268 (colour_three_strand).",
    },
  ],
});
