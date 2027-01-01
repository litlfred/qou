import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sl3-web-port-budget-and-polylog-moment",
  title: "Proof of prop:sl3-web-port-budget-and-polylog-moment",
  proves: "prop:sl3-web-port-budget-and-polylog-moment",
  tags: ["sl3-webs", "port-cap", "permutation-invariance", "polylogarithm", "commutative-ring"],
  lean: { ref: "qou:QOU.Nuclear.CKMWebPortCapAndModeSum.ckm_discharges_three_strand_port_cap", validation: "leanok" },
  uses: ["prop:sl3-web-port-budget-and-polylog-moment", "def:aether-parameter"],
});
