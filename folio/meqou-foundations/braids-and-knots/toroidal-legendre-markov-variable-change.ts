import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:toroidal-legendre-markov-variable-change",
  title: "Algebraic change of variables carrying the half-integer toroidal Legendre equation to the Markov-parameter ODE",
  lean: {
    ref: "qou:QOU.QBeta.toroidal_ode_to_markov_w",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:toroidal-legendre-markov-variable-change"],
  tags: ["toroidal-harmonics", "legendre-equation", "differential-algebra"],
});
