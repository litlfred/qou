import { proof } from "../../schema/builders";

export default proof({
  label: "prf:max-plus-composition",
  lean: { ref: "qou:QOU.LeastAction.MaxPlusComposition.max_plus_composition" },
  title: "Proof that the degree turns composition into max-plus composition",
  uses: ["prop:max-plus-composition", "lem:degree-max-plus-homomorphism"],
});
