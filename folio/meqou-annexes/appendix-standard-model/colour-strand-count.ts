import { proposition } from "../../schema/builders";

/**
 * With five strands, a complex non-abelian colour block and a non-abelian weak block
 * force the split 3 + 2.
 */
export default proposition({
  label: "prop:colour-strand-count",
  title: "Three colour strands from complex colour and a weak doublet",
  uses: ["meqou-foundations:prop:split-bundle-five-unique", "prop:strand-count-from-bring", "prop:hypercharge-sign-is-bring-orientation"],
  lean: {
    ref: "qou:QOU.StandardModel.ColourCount.colour_strand_count_every_item",
  },
  tags: ["appendix", "standard-model", "key-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.ColourCount.colour_strand_count_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21205." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`ColourStrandCount.lean`), conditional on two labelled inputs: colour " +
        "is non-abelian and complex type, and the weak block carries a doublet. Neither " +
        "input is derived from the braid or Bring structure yet. Bean qou-h0zz.",
    },
  ],
});
