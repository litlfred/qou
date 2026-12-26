import { proof } from "../../schema/builders";

export default proof({
  label: "prf:balanced-vertex-acts-trivially-on-vacuum-quotient",
  of: "prop:balanced-vertex-acts-trivially-on-vacuum-quotient",
  title: "Proof of a vertex with as many positive as negative letters acts as one on the cup-free quotient, and its first-order cup coefficient is minus one under the Markov value",
  lean: { ref: "qou:QOU.StandardModel.VacuumMagneticVertex.cupCoeff_V" },
  uses: ["prop:balanced-vertex-acts-trivially-on-vacuum-quotient"],
});
