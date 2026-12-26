import { proof } from "../../schema/builders";

export default proof({
  label: "prf:euler-weight-forced-by-sewing",
  of: "prop:euler-weight-forced-by-sewing",
  title: "Proof of a surface amplitude that is one on the cylinder and D on the pair of pants is D to the minus Euler characteristic on every surface",
  lean: { ref: "qou:QOU.StandardModel.EulerWeightSewing.conditions_iff" },
  uses: ["prop:euler-weight-forced-by-sewing"],
});
