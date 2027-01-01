import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sl3-web-port-budget-and-polylog-moment",
  renamedFrom: ["prop:ckm-web-port-cap-and-mode-sum"],
  title: "Cautis--Kamnitzer--Morrison $\\mathfrak{sl}_3$ web port budgets, elliptic meridian reductions, and the division-free $\\mathrm{Li}_{-2}$ moment sum",
  lean: {
    ref: "qou:QOU.Nuclear.CKMWebPortCapAndModeSum.ckm_discharges_three_strand_port_cap",
    validation: "leanok",
  },
  uses: ["def:aether-parameter"],
  cites: ["cautis-kamnitzer-morrison2014", "morrison-peters-snyder2017", "bressler-nest-tsygan2002a"],
  proofs: ["prf:sl3-web-port-budget-and-polylog-moment"],
  tags: ["sl3-webs", "port-cap", "permutation-invariance", "polylogarithm", "commutative-ring"],
});
