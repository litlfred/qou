import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quark-weight-lines-not-subrepresentations",
  of: "prop:quark-weight-lines-not-subrepresentations",
  title: "Proof of neither weight line of the rank-two fibre is a subrepresentation, so a value of T3 is a state of the fibre and not a strand label",
  lean: { ref: "qou:QOU.StandardModel.QuarkWeightStateReading.up_line_not_F_stable" },
  uses: ["prop:quark-weight-lines-not-subrepresentations"],
});
