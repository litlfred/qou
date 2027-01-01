import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jet-filtered-knot-factor",
  renamedFrom: ["conj:jet-filtered-knot-factor"],
  title: "The pairs of nucleons do not determine a link",
  lean: { ref: "qou:QOU.BraidKnot.PairOrderJones.pairs_do_not_determine_link", validation: "leanok" },
  uses: ["meqou-geometry-and-mass:prop:pair-counts-do-not-determine-link", ],
  cites: ["jones1987"],
  tags: ["tier:S", "knot-factor", "jones-polynomial", "nuclear-quotient-braid", "counterexample"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Was the conjecture that the knot factor a(Z,N) is the Jones polynomial of a braid given only by its pairs; refuted for A = 3 on owner card 2026-12-27. The former text is in the Recycle Bin, fsh-guts/retired-blocks/six-conjecture-classes." },
  ],
});
