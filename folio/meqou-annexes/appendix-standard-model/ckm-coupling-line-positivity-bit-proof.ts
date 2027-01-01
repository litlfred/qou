import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ckm-coupling-line-positivity-bit",
  of: "prop:ckm-coupling-line-positivity-bit",
  title: "Proof that a positivity bit, an orientation and labelled weak strands mark one coupling line",
  uses: [
    "prop:ckm-coupling-line-positivity-bit",
    "rem:ckm-coupling-line-stabiliser",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.CkmCouplingLinePositivity.marks_one_line",
    validation: "leanok",
  },
});
