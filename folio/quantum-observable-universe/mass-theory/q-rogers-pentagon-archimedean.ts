import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-rogers-pentagon-archimedean",
  title:
    "Post-τ pentagon = pre-τ pentagon + q-log² Rogers correction",
  lean: {
    ref: "qou:QOU.Transcendental.MassTheory.QRogersPentagonEstimate.qRogers_pentagon_estimate",
  },
  proofs: ["prf:q-rogers-pentagon-archimedean"],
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
      body: "Restored to a proposition (bean qou-ag98, completed). Lean: QOU.Transcendental.MassTheory.QRogersPentagonEstimate.qRogers_pentagon_estimate (the uniform C (q-1)^2 bound on every compact subset of (0,1)^2, for all q >= 1/2), from SymQIntReciprocalBound.inv_symQInt_bound (|1/[n]_q - 1/n| <= n log^2 q) and LiTwoFiveTermLogForm.liTwo_fiveTerm (the Rogers-Abel relation, from FiveTwoAbelFiveTerm.rogersL_fiveTerm); QRogersSeriesLocatedCut.li2q_logq_convergesTo routes the two q-series through located cuts with a geometric rate. It had been restated as a conjecture by the result-completeness drain earlier the same day because the previous Lean reference was the class QRogersAnalyticContinuation, which formalised none of this.",
    },
    { kind: "caveat", date: "2026-11-29", body: "Resolved 2026-12-11 (see the status note): the former Lean reference `QRogersAnalyticContinuation` was a class whose only content was an unspecified predicate holding at $q = 1$, and its model reads that predicate as $q = 1$; neither the pre-$\\tau$ bare pentagon nor the post-$\\tau$ pentagon with the $\\log_q^2$ correction and $O((q-1)^2)$ remainder was formalised there." },
    {
      kind: "status",
      body: "The $O((q-1)^2)$ statement for real $q > 0$ follows from the classical five-term identity because $1/[n]_q$ is even in $\\log q$.",
    },
  ],
});
