import { remark } from "../../schema/builders";

export default remark({
  label: "rem:confinement-operator-selection-topological",
  interprets: "meqou-geometry-and-mass:prop:confinement-operator-selection",
  title: "Topological selection of the confinement operator",
  uses: [
    "meqou-geometry-and-mass:prop:confinement-operator-selection",
    "meqou-geometry-and-mass:prop:borromean-brunnian-unlinking",
    "meqou-geometry-and-mass:prop:frobenius-gram-matrix",
    "rem:confinement-operator-selection-interpretation",
  ],
  cites: ["kawauchi1996"],
  tags: ["confinement", "borromean", "brunnian", "topological-selection", "gram-matrix"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Lean: `QOU.StandardModel.BraidWordEquality.pure_lkZero_nontrivial`: a pure word on three strands with linking numbers zero that is not the identity of B₃ has at least six letters, and with six letters it is one of the four Borromean cubes. It replaces the use of the link tables." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): after \"This selection uses no physical input\": \"; the comparison of $\\mathrm{net}$ values with physical data is in [Confined-demand beta decay and confinement universality](#rem:confinement-operator-selection-interpretation).\" Reversed: the interpretation remark now links back here." },
    { kind: "note", date: "2026-12-26", body: "The minimality among three-strand braids was read off the Rolfsen table. It is now proved, in the text and in Lean (`QOU.Knots.TL.mk_eq_one_of_length_lt_six`). `QOU.Knots.TL.borromean_crossing_minimal` is checked by the Lean kernel; it used `native_decide` before." },
  ],
});
