import { proposition } from "../../schema/builders";

/**
 * In a monoidal preadditive category, if a crossing commutes with the two-strand coproduct of a
 * skew-primitive element and with the grouplikes, every braid generator on n strands commutes
 * with the n-fold coproduct.
 */
export default proposition({
  label: "prop:skew-primitive-braid-commutation",
  title: "Skew-primitive coproducts commute with braid generators on any number of strands",
  uses: ["meqou-foundations:prop:quantum-schur-weyl-duality"],
  lean: {
    ref: "qou:QOU.StandardModel.BraidedColour.skew_every_item",
  },
  cites: ["jimbo1986", "kassel1995"],
  tags: ["appendix", "standard-model", "color", "braided-monoidal"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.BraidedColour.skew_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21249." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): forward link to the next block, removed from the closing remark (prop:sm-colour-three-strand-action already links back here, in its proof of item 1): \", which is [the three-strand colour action](#prop:sm-colour-three-strand-action) at $n = 3$\"" },
    {
      kind: "status",
      date: "2026-12-13",
      body:
        "Sorry-free (`QOU/StandardModel/ColourBridge.lean`, Part 4; axioms propext, Quot.sound). Stated in " +
        "a general monoidal preadditive category on owner direction 2026-12-13 (\"braided monoidal for " +
        "many\"). Braided corollary `sig_comm_skewPow_braided`. Bean qou-z4wf.",
    },
  ],
});
