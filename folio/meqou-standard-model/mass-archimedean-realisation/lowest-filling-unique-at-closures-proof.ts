import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lowest-filling-unique-at-closures",
  title: "Proof: The lowest filling is unique exactly when the shells are full",
  uses: ["prop:lowest-filling-unique-at-closures"],
  lean: { ref: "qou:QOU.Nuclear.LowestFilling.lowest_filling" },
});
