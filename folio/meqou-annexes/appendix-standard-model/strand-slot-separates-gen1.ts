import { proposition } from "../../schema/builders";

/**
 * Supplies the label that ChiralityIndependentOfCrossing (V9, bean qou-wqto)
 * leaves open: the strand slot of 5bar + Lambda^2 5, plus a dual flag,
 * separates the eight first-generation quark states and reproduces their
 * charges. The slot assignment is the Georgi-Glashow embedding, an input.
 */
export default proposition({
  label: "prop:strand-slot-separates-gen1",
  title: "The strand slot separates the first-generation quark states",
  uses: ["meqou-foundations:prop:exclusion-channel-exterior-square"],
  cites: ["baez-huerta2010"],
  lean: {
    ref: "qou:QOU.EightfoldWay.StrandSlotSeparatesGen1.strand_slot_separates_gen1",
  },
  tags: ["appendix", "standard-model", "chirality", "charge-quantisation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.EightfoldWay.StrandSlotSeparatesGen1.strand_slot_separates_gen1. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    {
      kind: "status",
      date: "2026-11-27",
      body:
        "Sorry-free (`StrandSlotSeparatesGen1.lean`). The slot assignment is " +
        "the Georgi-Glashow embedding, stated as a definition here; it is " +
        "forced by the charges via prop:slot-from-even-shape. " +
        "Closes the open label of V9 (bean qou-wqto) conditionally. Bean qou-h0zz.",
    },
  ],
});
