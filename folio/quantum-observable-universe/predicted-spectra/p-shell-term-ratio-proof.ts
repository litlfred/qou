import { proof } from "../../schema/builders";

export default proof({
  label: "prf:p-shell-term-ratio",
  title: "Proof of the p-shell term ratio statement",
  uses: ["prop:p-shell-term-ratio"],
  lean: {
    ref: "qou:QOU.Observations.PShellTermRatio.p_shell_term_ratio_statement",
    validation: "not_checked",
  },
});
