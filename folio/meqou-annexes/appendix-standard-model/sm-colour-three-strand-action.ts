import { proposition } from "../../schema/builders";

/**
 * The octonion colour algebra acts faithfully on the three-strand space (K^3)^{⊗3}, commuting with
 * both strand crossings at q = 1; at every q, Jimbo's iterated coproducts commute with them.
 */
export default proposition({
  label: "prop:sm-colour-three-strand-action",
  title: "The colour action on the tensor cube of the colour triplet commutes with the crossings",
  uses: [
    "meqou-foundations:prop:rank-three-octonion-and-jimbo-three-strand-commutation",
    "prop:skew-primitive-braid-commutation",
  ],
  lean: {
    ref: "qou:QOU.Eightfold.FureyIdeal.colour_three_strand",
  },
  cites: ["jimbo1986", "furey2016"],
  tags: ["appendix", "standard-model", "color", "octonion"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Sorry-free (`QOU/StandardModel/ColourBridge.lean` Part 3: `jimbo_three_strand_commutes`, " +
        "`qDelta2_classical`, `lie3End`, `lie3End_injective`, `lie3End_commutes_of_mem_slEnd`; " +
        "`QOU/EightfoldWay/FureyIdealTowerTest.lean`: `colour_three_strand`). Axioms propext, " +
        "Classical.choice, Quot.sound. Owner 'work it' 2026-12-13. Whether this closes " +
        "conj:sm-colour-stabilizer-action depends on reading the three-strand Hecke state space as the " +
        "tensor cube of the colour triplet; that reading is an owner decision. Bean qou-z4wf.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «**Formal statements.** Item (1) is `jimbo_three_strand_commutes`, item (2) is `qDelta2_classical` (both in `QOU.StandardModel.JimboColour`), and item (3) is the cited declaration.»" },
  ],
});
