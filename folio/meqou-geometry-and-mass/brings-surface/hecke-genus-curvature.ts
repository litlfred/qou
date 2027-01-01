import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:hecke-genus-curvature",
  title: "The curvature of the Hecke coefficient of $T_{2,p}$, level by level",
  lean: { ref: "qou:FibonacciCurvature.genus_curvature", validation: "leanok" },
  uses: ["lem:chebyshev-degree-genus", "meqou-foundations:prop:categorical-dq-squared-curvature", "meqou-foundations:def:brings-surface"],
  proofs: ["prf:hecke-genus-curvature"],
  tags: ["chebyshev", "hecke-recurrence", "torus-knot", "genus", "categorical-dq-squared", "obstruction"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Replaces `lem:yekutieli-leading-coefficient` (bean qou-sn2q). That lemma assumed that the genus generating polynomial of an obstruction class is the raw curvature times a monic Chebyshev polynomial, and under that assumption equated the level-5 obstruction with the leading coefficient for every prime $p \\ge 11$. The class itself was never constructed. Here the coefficients and the curvature terms are computed, with no assumed expansion." },
    { kind: "caveat", date: "2026-12-27", body: "The lemma computes terms of a form. It does not construct a class in $H^2$ and does not say that these terms obstruct a lift along a gerbe extension." },
  ],
});
