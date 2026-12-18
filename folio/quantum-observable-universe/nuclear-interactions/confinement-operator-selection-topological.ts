import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-operator-selection-topological",
  interprets: "prop:confinement-operator-selection",
  title: "Topological selection of the confinement operator",
  uses: [
    "prop:confinement-operator-selection",
    "prop:brunnian-property-of-borromean",
    "prop:frobenius-gram-matrix",
    "rem:confinement-operator-selection-interpretation",
  ],
  cites: ["kawauchi1996", "rolfsen"],
  tags: ["confinement", "borromean", "brunnian", "topological-selection", "gram-matrix"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): after \"This selection uses no physical input\": \"; the comparison of $\\mathrm{net}$ values with physical data is in [Confined-demand beta decay and confinement universality](#rem:confinement-operator-selection-interpretation).\" Reversed: the interpretation remark now links back here." },
  ],
});
