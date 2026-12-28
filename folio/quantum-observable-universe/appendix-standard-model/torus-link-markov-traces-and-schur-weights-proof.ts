import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-link-markov-traces-and-schur-weights",
  of: "prop:torus-link-markov-traces-and-schur-weights",
  title: "Proof of markov traces of the two strand torus words, two step Markov stabilisation, the Schur partition of unity on the four strand Hecke algebra, and the dependence of the Weinberg ratio on the trace convention",
  lean: { ref: "qou:QOU.StandardModel.TorusLinkElectroweakSchurRatio.h4_schur_plancherel_sum_eq_one" },
  uses: ["prop:torus-link-markov-traces-and-schur-weights"],
});
