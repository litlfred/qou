import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alexander-values-of-closed-three-braids",
  title: "The Alexander polynomial at $t = i$ of a knot that is a closed three-strand braid",
  lean: { ref: "qou:QOU.LinkCarrier.conway_three_braid_knot_cases" },
  proofs: ["prf:alexander-values-of-closed-three-braids"],
  uses: ["prop:jones-polynomial-of-a-knot-near-one", "prop:positive-braid-genus"],
  cites: ["jones1985"],
  tags: ["alexander-polynomial", "jones-polynomial", "braid-index", "burau"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-xlfx, group 1). Lean (HeckeTemperleyLieb/JonesThreeBraidKnot.lean): conway_three_braid_knot_cases is the statement, in every integral domain with s^4 = -1; ne_three_braid_of_norm is the test; jones_eq_burau_trace and jones_three_braid (JonesThreeBraid.lean) are the two formulas; jones_sq_eq_one is V^2 = 1. Lean proves the trace identity by a list of 96 pairs (matrix, permutation), the page by the group S_4. The examples are on this page only; a script checked them." },
  ],
});
