import { proof } from "../../schema/builders";

export default proof({
  label: "prf:isobaric-line-with-wigner-term",
  of: "prop:isobaric-line-with-wigner-term",
  title: "Proof: Binding along an isobar with an isospin factor $4ZN/A^2$ is strictly concave, and $\\beta^-$ decay is allowed below one threshold in $Z$",
  uses: ["prop:isobaric-line-with-wigner-term"],
  lean: { ref: "qou:QOU.Nuclear.isobaric_beta_exothermic_iff" },
});
