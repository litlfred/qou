import { proof } from "../../schema/builders";

export default proof({
  label: "prf:alexander-bound-on-the-unit-circle",
  of: "prop:alexander-bound-on-the-unit-circle",
  title: "Proof: A bound for the Alexander polynomial on the unit circle from the number of strands",
  uses: ["prop:alexander-bound-on-the-unit-circle", "rem:burau-invariant-form-prior-art"],
  cites: ["squier1984", "stoimenow2006"],
  lean: { ref: "qou:QOU.LinkCarrier.qNat_mul_norm_conway_le" },
});
