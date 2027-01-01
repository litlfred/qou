import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alexander-bound-on-the-unit-circle",
  title: "A bound for the Alexander polynomial on the unit circle from the number of strands",
  lean: { ref: "qou:QOU.LinkCarrier.qNat_mul_norm_conway_le" },
  proofs: ["prf:alexander-bound-on-the-unit-circle"],
  uses: ["prop:alexander-values-of-closed-three-braids", "prop:positive-braid-genus"],
  cites: ["jones1985"],
  tags: ["alexander-polynomial", "burau", "unitary", "braid-index"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-xlfx, group 1). Lean (HeckeTemperleyLieb/BurauUnitary.lean): qNat_mul_norm_conway_le is the first display, for every complex s of absolute value one for which [1], ..., [n] are positive; there [n] is given by its recursion. Lean works with the n by n Burau matrix and the same form on the vectors with sum of t^a x_a equal to zero; herm_burauOp and form_ne_zero are steps 1 and 2. The knot on four strands is corollary_24_counterexample in JonesFourBraidExample.lean, and ne_four_braid_of_norm there is the case n = 4 with the bound 8. The value at the angle pi/(n+1) for other n and the sum of figure-eight knots are on this page only. A script compared both sides for 1500 random braids on two to five strands." },
  ],
});
