import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-h2-h3-bratteli-branching-weights",
  title: "Proof of prop:hecke-h2-h3-bratteli-branching-weights",
  proves: "prop:hecke-h2-h3-bratteli-branching-weights",
  tags: ["hecke-algebra", "bratteli-diagram", "wedderburn-weights", "temperley-lieb", "markov-trace"],
  lean: { ref: "qou:QOU.QBeta.GramSignature.branching_identity_isospin_weights_package", validation: "leanok" },
  uses: ["prop:hecke-h2-h3-bratteli-branching-weights"],
});
