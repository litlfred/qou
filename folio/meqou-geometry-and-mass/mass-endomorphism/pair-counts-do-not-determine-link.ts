import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pair-counts-do-not-determine-link",
  renamedFrom: ["prop:jet-filtered-knot-factor", "conj:jet-filtered-knot-factor"],
  title: "Distinct three-strand pair orderings with equal pair counts have distinct Jones polynomials",
  lean: {
    ref: "qou:QOU.BraidKnot.PairOrderJones.pairs_do_not_determine_link",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:pair-counts-do-not-determine-link"],
  tags: ["jones-polynomial", "braid-closure", "link-obstruction"],
});
