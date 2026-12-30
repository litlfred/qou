import { proof } from "../../schema/builders";

export default proof({
  label: "prf:toroidal-harmonics-delta-lambda",
  title: "Proof of the toroidal-harmonic change of variables",
  of: "prop:toroidal-harmonics-delta-lambda",
  lean: { ref: "qou:QOU.QBeta.toroidal_ode_to_markov_w" },
  uses: ["prop:toroidal-harmonics-delta-lambda"],
});
