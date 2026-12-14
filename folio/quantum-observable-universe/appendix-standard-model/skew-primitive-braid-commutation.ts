import { proposition } from "../../schema/builders";

/**
 * In a monoidal preadditive category, if a crossing commutes with the two-strand coproduct of a
 * skew-primitive element and with the grouplikes, every braid generator on n strands commutes
 * with the n-fold coproduct.
 */
export default proposition({
  label: "prop:skew-primitive-braid-commutation",
  title: "Skew-primitive coproducts commute with braid generators on any number of strands",
  uses: [],
  lean: {
    ref: "qou:QOU.StandardModel.BraidedColour.sig_comm_skewPow",
  },
  cites: ["jimbo1986", "kassel1995"],
  tags: ["appendix", "standard-model", "color", "braided-monoidal"],
  authorNotes: [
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
