import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strong-scale-one-free-number",
  of: "prop:strong-scale-one-free-number",
  title: "Proof: The anchor of the strong coupling and its scheme are one number, which the running law leaves free",
  uses: ["prop:strong-scale-one-free-number"],
  lean: { ref: "qou:QOU.StandardModel.StrongScaleOneNumber.anchor_and_reading_one_free_number" },
});
