import { proof } from "../../schema/builders";

export default proof({
  label: "prf:degree-max-plus-homomorphism",
  lean: { ref: "qou:QOU.LeastAction.DegreeMaxPlus.degree_max_plus_homomorphism" },
  title: "Proof that the degree is a max-plus homomorphism",
  uses: ["lem:degree-max-plus-homomorphism"],
});
