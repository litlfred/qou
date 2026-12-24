import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shadow-price-continuity",
  title: "Continuity of shadow prices on the generic locus",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.ShadowPriceContinuity.shadow_price_continuity" },
  uses: ["def:local-shadow-ordering"],
  proofs: ["prf:shadow-price-continuity"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2, 3 and 4). New lean.ref QOU.Transcendental.MassTheory.ShadowPriceContinuity.shadow_price_continuity (was QOU.BraidKnot.ShadowPriceContinuity, an R-only theorem that assumed continuity of w, d and cl and did not resolve as a lean.ref). The new theorem proves (1) over any CommRing, with unit witnesses for [k]_q! and d_lambda, the common-denominator identity and uniqueness of the quotient (the F_p well-definedness claim), and (2) over any NormedField (R, Q_p), continuity at q0 of a quotient of polynomials with nonvanishing denominator, and the local ordering: strict |y1(q0)| < |y2(q0)| gives an open U containing q0 with |y1| <= |y2| on U. Hidden hypothesis now stated: the shadow prices are quotients of polynomials in q (rule 2). Smoothness over R, the rationality of w_lambda, d_lambda via the hook-length formula, and the F_p neighbourhood {q} moved to rem:shadow-price-rationality (rule 3). The module lives behind the transcendental boundary (it uses continuity); Archimedean step tag T3. Axioms: propext, Classical.choice, Quot.sound.",
    },
  ],
  tags: [
    "shadow-price",
    "continuity",
    "rational-function",
    "generic-locus",
  ],
});
