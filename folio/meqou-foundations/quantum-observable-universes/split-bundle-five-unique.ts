import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-bundle-five-unique",
  title: "Unique $(3, 2)$ split of a five-strand bundle with one complex-type and one non-abelian block",
  lean: {
    ref: "qou:QOU.StandardModel.ColourCount.colour_strand_count_every_item",
    validation: "leanok",
  },
  uses: [],
  tags: ["split-bundle", "exterior-algebra", "combinatorics"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Promoted from Annex C (`prop:colour-strand-count`) under bean `qou-axp1` Tranche A4; particle-free combinatorial statement backed directly by `QOU.StandardModel.ColourCount.colour_strand_count_every_item`.",
    },
  ],
});
