import { proposition } from "../../schema/builders";

/**
 * Conditional: if strand relabellings are Bring's symmetries (S5), there are five
 * strands; with three colour strands, two are isospin. Agrees with oddness.
 */
export default proposition({
  label: "prop:strand-count-from-bring",
  title: "Five strands if strand relabellings are Bring's symmetries (conditional)",
  uses: ["prop:odd-strands-force-chirality", "meqou-geometry-and-mass:def:color-tube-coordinates", "meqou-geometry-and-mass:lem:bring-map-euler-characteristic"],
  lean: {
    ref: "qou:QOU.StandardModel.StrandCount.strand_count_every_item",
  },
  tags: ["appendix", "standard-model", "brings-surface"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.StrandCount.strand_count_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21242." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`StrandCountFromBring.lean`), conditional on the hypothesis " +
        "that strand relabellings are Bring's S5 symmetries; that hypothesis and the " +
        "three colour strands are not derived. Bean qou-h0zz.",
    },
  ],
});
