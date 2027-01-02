import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:min-rule-largest-local-budget",
  title: "The min rule is the largest local bond rule that keeps a budget",
  lean: { ref: "qou:QOU.Nuclear.LocalBondRuleBudget.minRule_isGreatest" },
  proofs: ["prf:min-rule-largest-local-budget"],
  tags: ["binding", "port-cap", "graph"],
});
