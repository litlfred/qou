import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-bundle-five-unique",
  renamedFrom: ["prop:colour-strand-count"],
  title: "Unique $(3, 2)$ split of a five-strand bundle with one complex-type and one non-abelian block",
  lean: {
    ref: "qou:QOU.StandardModel.ColourCount.colour_strand_count_every_item",
  },
  uses: [],
  tags: ["split-bundle", "exterior-algebra", "combinatorics", "key-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref names one theorem that states every item of the block: QOU.StandardModel.ColourCount.colour_strand_count_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21205." },
    { kind: "status", date: "2026-11-28", body: "Sorry-free (`ColourStrandCount.lean`), conditional on two labelled inputs (C) and (W): the first block is non-abelian of complex type and the second block has rank at least 2. Neither input is derived from the braid or Bring structure yet." },
  ],
});
