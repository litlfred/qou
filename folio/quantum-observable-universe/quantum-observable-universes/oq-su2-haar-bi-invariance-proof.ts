import { proof } from "../../schema/builders";

export default proof({
  label: "prf:oq-su2-haar-bi-invariance",
  of: "prop:oq-su2-haar-bi-invariance",
  title: "Proof: Invariance and uniqueness of the Haar functional of O_q(SU(2)), and its failure at roots of unity",
  uses: ["prop:oq-su2-haar-bi-invariance"],
  lean: { ref: "qou:QOU.FluidDynamics.HaarCoproductInvariance.haarState_leftInvOp" },
});
