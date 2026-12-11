import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-rogers-pentagon-archimedean",
  renamedFrom: ["conj:q-rogers-pentagon-archimedean"],
  provedIn: { cite: "lewin1981", locator: "§1.6, the classical Rogers–Abel five-term identity, used as the input at q = 1 (bean qou-ag98)" },
  title:
    "Post-τ pentagon = pre-τ pentagon + q-log² Rogers correction",
  lean: {
    ref: "qou:QOU.BraidKnot.QRogersGenuine.q_rogers_pentagon_archimedean",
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
    { kind: "status", date: "2026-12-11", body: "Returned to a proposition (owner card tap 2026-12-11, verbatim option \"All 9 (Recommended)\"; docs/coordination/owner-rulings.md). Label conj:q-rogers-pentagon-archimedean becomes prop:q-rogers-pentagon-archimedean (renamedFrom added; references in the proof, rem:q-rogers-pentagon-archimedean-comparison and pachner-pentagon-borromean updated). provedIn cites the classical Rogers–Abel five-term identity (Lewin §1.6; rogers1907, abel1826), bean qou-ag98. The statement now says exactly what `QRogersGenuine.q_rogers_pentagon_archimedean` proves: for $0 \\le r < 1$, $|h| \\le 1$ ($q = e^h$), the five dilogarithm arguments in $(0, r]$ and $|A-1|, |B-1| \\le r$, the deviation is at most $(5r/(1-r) + 3S(r)^2)h^2$; the Lean takes the Rogers–Abel identity at $(u,v)$ as a hypothesis, which the statement marks as cited. The step to $4K(q-1)^2$ for $q \\in [1/2, 2]$ is `log_q_bounds`; the compactness step from a compact subset of $(0,1)^2$ to one radius $r$ is explained in the proof and not formalised. The `tracking` field is dropped with the conjecture kind; bean qou-ag98 still tracks a Lean proof of the classical identity (Mathlib has no dilogarithm)." },
    { kind: "note", date: "2026-12-11", body: "Formalised (owner ruling 2026-12-11, formalise now), except the classical identity. The Lean sibling defines $[n]_q$ at $q = e^h$, $\\mathrm{Li}_2^q$, $\\mathrm{Li}_2$ and $\\log_q$ by their series and proves: $|1/[n]_q - 1/n| \\le n h^2$ for all $n \\ge 1$ and real $h$ (`inv_qIntE_sub_inv_le`); the series bounds `li2q_sub_li2_le` and `logq_sub_log_le`; for $0 < u, v < 1$ all seven arguments lie in $(0,1)$ (`rogers_args_mem`); and `q_rogers_pentagon_archimedean`, the bound $(5r/(1-r) + 3S(r)^2)h^2$ on the deviation, uniform for arguments in $[-r, r]$. `log_q_bounds` turns $h^2$ into $4(q-1)^2$ for $q \\in [1/2, 2]$. Still a hypothesis in the Lean: the classical Rogers–Abel identity at $q = 1$ (cited to Lewin §1.6; Mathlib has no dilogarithm; bean qou-7xvp). The step from a compact subset of $(0,1)^2$ to one radius $r < 1$ is the compactness argument of the proof and is not formalised. `QRogersAnalyticContinuation` is kept. lean.ref names `q_rogers_pentagon_archimedean` (2026-12-11 merge review: it proves the statement given the classical identity at $q = 1$, which is cited in the proof; whether the block returns to a proposition with that identity cited is the owner's decision under bean qou-ag98)." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean reference `QRogersAnalyticContinuation` is a class whose only content is an unspecified predicate holding at $q = 1$, and its model reads that predicate as $q = 1$; neither the pre-$\\tau$ bare pentagon nor the post-$\\tau$ pentagon with the $\\log_q^2$ correction and $O((q-1)^2)$ remainder is formalised. (Superseded 2026-12-11: see the note of that date.)" },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-ag98. The Lean QRogersAnalyticContinuation is a class whose predicate is read as q = 1; the series, the uniform O((q-1)^2) estimate and the Rogers-Abel identity are not formalised. The narrative proof appears complete given the classical identity at q = 1; the bean asks for the formalisation, after which the block returns to a proposition. (Partly superseded 2026-12-11: the series and the uniform estimate are now in Lean, see the note of that date; the Rogers-Abel identity at q = 1 is still a hypothesis there.)",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean reference `QRogersAnalyticContinuation` is a class whose only content is an unspecified predicate holding at $q = 1$, and its model reads that predicate as $q = 1$; neither the pre-$\\tau$ bare pentagon nor the post-$\\tau$ pentagon with the $\\log_q^2$ correction and $O((q-1)^2)$ remainder is formalised." },
    {
      kind: "status",
      body: "The $O((q-1)^2)$ statement for real $q > 0$ follows from the classical five-term identity because $1/[n]_q$ is even in $\\log q$.",
    },
  ],
});
