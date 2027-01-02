import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-relation-for-closed-four-braids",
  title: "A relation between $V(t)$, $V(1/t)$ and the Alexander polynomial for closed four-strand braids",
  lean: { ref: "qou:QOU.LinkCarrier.jones_four_braid" },
  proofs: ["prf:jones-relation-for-closed-four-braids"],
  uses: ["prop:jones-polynomial-of-a-knot-near-one", "prop:positive-braid-genus", "prop:alexander-values-of-closed-three-braids"],
  cites: ["jones1985"],
  tags: ["jones-polynomial", "alexander-polynomial", "braid-index"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 2). Lean (HeckeTemperleyLieb/JonesFourBraid.lean): jones_four_braid is the first relation, over every commutative ring, and jones_four_braid_knot the one for knots. The reduction in step 2 is BraidSkein.eq_zero_of_increasing (SkeinTraceValues.lean). A script compared both sides for random braids on four strands." },
  ],
});
