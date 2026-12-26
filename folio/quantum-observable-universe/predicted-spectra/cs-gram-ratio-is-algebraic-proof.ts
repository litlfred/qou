import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cs-gram-ratio-is-algebraic",
  of: "prop:cs-gram-ratio-is-algebraic",
  title: "Proof of the Chern-Simons Gram ratio is pi-free: it equals 605/972 divided by a rational function of the quantum integers",
  lean: { ref: "qou:QOU.StandardModel.CSGramKappa.detA_classical" },
  uses: ["prop:cs-gram-ratio-is-algebraic"],
});
