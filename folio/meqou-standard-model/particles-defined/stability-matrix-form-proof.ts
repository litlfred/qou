import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stability-matrix-form",
  of: "prop:stability-matrix-form",
  title: "Proof: a matrix computes stability",
  uses: ["prop:stability-matrix-form", "def:lp-stable"],
  lean: { ref: "qou:QOU.BraidKnot.stability_matrix_form" },
});
