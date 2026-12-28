import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-prefactor-one-sixth-decomposition",
  of: "prop:higgs-prefactor-one-sixth-decomposition",
  title: "Proof of the relation six times the Higgs mass equals the quantum three times the vev is a mean over the spin one module times one half, and it differs from the doublet reading off two values of the quantum two",
  lean: { ref: "qou:QOU.StandardModel.HiggsPrefactorDecomposition.six_mH_iff_half_mean" },
  uses: ["prop:higgs-prefactor-one-sixth-decomposition"],
});
