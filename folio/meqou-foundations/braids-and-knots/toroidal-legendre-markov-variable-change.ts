import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:toroidal-legendre-markov-variable-change",
  renamedFrom: ["prop:toroidal-harmonics-delta-lambda"],
  title: "Algebraic change of variables carrying the half-integer toroidal Legendre equation to the Markov-parameter ODE",
  meta: { is_mathematics: true },
  lean: {
    ref: "qou:QOU.QBeta.toroidal_ode_to_markov_w",
    validation: "leanok",
  },
  computation: {
    engine: "sympy",
    script: "computations/qbeta/toroidal_harmonics.py",
    status: "verified",
  },
  uses: ["prop:markov-loop-bar-product"],
  proofs: ["prf:toroidal-legendre-markov-variable-change"],
  tags: ["toroidal-harmonics", "legendre-equation", "differential-algebra"],
});
