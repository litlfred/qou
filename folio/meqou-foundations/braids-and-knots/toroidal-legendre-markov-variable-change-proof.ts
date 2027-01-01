import { proof } from "../../schema/builders";

export default proof({
  label: "prf:toroidal-legendre-markov-variable-change",
  title: "Proof of prop:toroidal-legendre-markov-variable-change",
  proves: "prop:toroidal-legendre-markov-variable-change",
  uses: ["prop:toroidal-legendre-markov-variable-change"],
  lean: { ref: "qou:QOU.QBeta.toroidal_ode_to_markov_w" },
  tags: ["toroidal-harmonics", "legendre-equation", "differential-algebra"],
});
