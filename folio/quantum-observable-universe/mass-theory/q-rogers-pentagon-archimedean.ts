import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-rogers-pentagon-archimedean",
  title:
    "Post-τ pentagon = pre-τ pentagon + q-log² Rogers correction",
  lean: {
    ref: "qou:QOU.BraidKnot.QRogersAnalyticContinuation",
    validation: "not_checked",
  },
  uses: [
    "def:q-dilogarithm",
    "rem:pre-tau-vs-post-tau",
  ],
  cites: ["rogers1907", "abel1826", "lewin1981"],
  computation: {
    engine: "python",
    script:
      "computations/pentagon_reduction_li2q.py",
    witness:
      "computations/pentagon-reduction-li2q.witness.json",
    status: "verified",
  },
  tags: [
    "pentagon",
    "rogers-five-term",
    "archimedean-wall",
    "q-logarithm",
    "log-squared-correction",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean reference `QRogersAnalyticContinuation` is a class whose only content is an unspecified predicate holding at $q = 1$, and its model reads that predicate as $q = 1$; neither the pre-$\\tau$ bare pentagon nor the post-$\\tau$ pentagon with the $\\log_q^2$ correction and $O((q-1)^2)$ remainder is formalised." },
    {
      kind: "status",
      body: "The $O((q-1)^2)$ statement for real $q > 0$ follows from the classical five-term identity because $1/[n]_q$ is even in $\\log q$.",
    },
  ],
});
