import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-h2-h3-bratteli-branching-weights",
  renamedFrom: ["prop:branching-identity-isospin-weights"],
  title: "Bratteli branching sums for the $H_2(q) \\subset H_3(q)$ symmetric and exclusion channel weights and radical vanishing at $z(q^2 + 1) = q^3$",
  lean: {
    ref: "qou:QOU.QBeta.GramSignature.branching_identity_isospin_weights_package",
    validation: "leanok",
  },
  cites: ["jones1987", "wenzl1988"],
  proofs: ["prf:hecke-h2-h3-bratteli-branching-weights"],
  tags: ["hecke-algebra", "bratteli-diagram", "wedderburn-weights", "temperley-lieb", "markov-trace"],
});
