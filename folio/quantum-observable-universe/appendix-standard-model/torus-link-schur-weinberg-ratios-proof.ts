import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-link-schur-weinberg-ratios",
  of: "prop:torus-link-schur-weinberg-ratios",
  title: "Proof of convention-D Markov traces of the torus-link carriers: strand-rank invariance and the custodial value of the Weinberg ratio",
  lean: { ref: "qou:QOU.StandardModel.TorusLinkElectroweakSchurRatio.weinbergSinSq_T24_T26_one" },
  uses: ["prop:torus-link-schur-weinberg-ratios"],
});
