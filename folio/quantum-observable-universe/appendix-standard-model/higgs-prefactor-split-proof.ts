import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-prefactor-split",
  of: "prop:higgs-prefactor-split",
  title: "Proof of the 1/6 in 6 m_H = [3]_q v splits into a spin-one mean and a classical-point premise",
  lean: { ref: "qou:QOU.StandardModel.HiggsPrefactorDecomposition.spinOne_ne_doublet_reading" },
  uses: ["prop:higgs-prefactor-split"],
});
