import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-area-law-trace-inputs",
  of: "prop:colour-area-law-trace-inputs",
  title: "Proof of every input of the leading-order area law comes from the paper's sl₃ trace",
  lean: { ref: "qou:QOU.StandardModel.ColourAreaLawTraceInputs.balanced_fund" },
  uses: ["prop:colour-area-law-trace-inputs"],
});
