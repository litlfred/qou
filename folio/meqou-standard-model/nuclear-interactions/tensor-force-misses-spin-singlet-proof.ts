import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tensor-force-misses-spin-singlet",
  of: "prop:tensor-force-misses-spin-singlet",
  title: "Proof: The tensor force does not act on the spin singlet and lowers the lowest triplet state",
  uses: ["prop:tensor-force-misses-spin-singlet"],
  lean: { ref: "qou:QOU.QBeta.TensorCouplingSinglet.tensorOp_mulVec_singlet" },
});
