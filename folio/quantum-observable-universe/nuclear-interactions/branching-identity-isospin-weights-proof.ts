import { proof } from "../../schema/builders";

export default proof({
  label: "prf:branching-identity-isospin-weights",
  of: "prop:branching-identity-isospin-weights",
  title: "Proof of the branching identities for the isospin weights",
  uses: ["prop:branching-identity-isospin-weights", "prop:markov-branching-three-term"],
  lean: { ref: "qou:QOU.QBeta.GramSignature.branching_identity_isospin_weights_package" },
});
