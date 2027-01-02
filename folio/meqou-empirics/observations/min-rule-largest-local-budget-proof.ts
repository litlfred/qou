import { proof } from "../../schema/builders";

export default proof({
  label: "prf:min-rule-largest-local-budget",
  title: "Proof that the min rule is the largest local bond rule that keeps a budget",
  uses: ["prop:min-rule-largest-local-budget"],
  lean: { ref: "qou:QOU.Nuclear.LocalBondRuleBudget.minRule_isGreatest" },
});
