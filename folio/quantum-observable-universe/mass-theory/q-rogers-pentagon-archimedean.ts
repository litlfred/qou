import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-rogers-pentagon-archimedean",
  tracking: ["qou-ag98"],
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
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-ag98. The Lean QRogersAnalyticContinuation is a class whose predicate is read as q = 1; the series, the uniform O((q-1)^2) estimate and the Rogers-Abel identity are not formalised. The narrative proof appears complete given the classical identity at q = 1; the bean asks for the formalisation, after which the block returns to a proposition.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean reference `QRogersAnalyticContinuation` is a class whose only content is an unspecified predicate holding at $q = 1$, and its model reads that predicate as $q = 1$; neither the pre-$\\tau$ bare pentagon nor the post-$\\tau$ pentagon with the $\\log_q^2$ correction and $O((q-1)^2)$ remainder is formalised." },
    {
      kind: "status",
      body: "The $O((q-1)^2)$ statement for real $q > 0$ follows from the classical five-term identity because $1/[n]_q$ is even in $\\log q$.",
    },
  ],
});
