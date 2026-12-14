import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borel-partial-resolution",
  title:
    "Borel's theorem partially discharges the depth correspondence's sharpness target — explicit dimensions",
  lean: {
    ref: "qou:QOU.AppendixSurreals.BorelPartialResolution.borel_partial_resolution_table",
    validation: "not_checked",
  },
  // rem:k-theory-period-rosetta dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // linked in the .md only as background for why Borel's theorem matters; the proposition records Borel ranks, which do not depend on it. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: [],
  cites: ["borel1974"],
  tags: [
    "borel-theorem",
    "k-theory",
    "keystone-discharge",
    "bring-natural-fields",
    "beilinson-conjecture",
    "graded-mikusinski",
    "explicit-dimensions",
  ],
  authorNotes: [
    {
      kind: "status",
      body: "See [Table 2](#tbl:borel-partial-resolution-table2-data).",
    },
    { kind: "note", date: "2026-12-08", body: "Narrowed to Borel's quoted rank formula and the signatures of the four Bring-natural fields, which the Lean declaration borel_partial_resolution_table proves (irreducibility and degree of the quintic field, three real places, cyclotomic place counts). The depth-2 and depth-3 consequences for the depth correspondence are in rem:borel-partial-resolution-depth-rows." },
  ],
});
