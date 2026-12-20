import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:y-lambda-recipe-from-partition",
  title:
    "Recipe: $\\lambda \\mapsto y_\\lambda(q)$ — explicit q-rational construction over $\\mathbb{Q}(q)$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.yLambdaRecipe_eq_ocneanuWeight",
    validation: "not_checked",
  },
  uses: ["prop:y-lambda-cyclotomic-factorization"],
  proofs: ["prf:y-lambda-recipe-from-partition"],
  cites: ["wenzl1988", "macdonald1995"],
  tracking: ["qou-lby1"],
  provedIn: {
    cite: "wenzl1988",
    locator:
      "Thm. 3.4 and Cor. 3.6 (closed-form Markov trace weights y_λ on H_n(q) at level r via Schur principal specialisation s_λ(1,…,Q^{r-1})/[r]_Q^n; hook-content product in macdonald1995, Ch. I, §3, Ex. 1)",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "`lean.ref` now points at `yLambdaRecipe_eq_ocneanuWeight` (sibling `.lean`): for $\\lambda \\vdash n$, $q \\neq 0$, $q^2 + 1 \\neq 0$ and $q^{2k} \\neq 1$ for $1 \\le k \\le n$, the recipe value $s_{\\lambda,2}(q^2)/Z_n$ equals the Ocneanu weight at $z = q^3/(q^2+1)$, which is the Markov-trace coefficient by `QOU.SchurWeyl.SeminormalRep.eq_wtrace_of_markov` when $q^2$ is not a root of unity at any order (that link needs more than this theorem's $q^{2k} \\neq 1$ for $k \\le n$). Steps 5 and 6 of the recipe (cyclotomic factoring, two-row vanishing) are not covered by this `lean.ref`. The previous `lean.ref` projected a class field, and the class `WenzlRecipeSpec` had no instance (`JonesMarkovCoefficient` was the constant 0); both are marked superseded (independent review 2026-12-15)." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "The $q$-rational hook-content / Schur principal-specialisation formula for $y_\\lambda(q)$ on $H_n(q)$ is cited (`provedIn`) to Wenzl Thm. 3.4 and Cor. 3.6 together with Macdonald Ch. I, §3, Ex. 1.",
    },
  ],
  tags: [
    "y-lambda",
    "recipe",
    "algorithm",
    "wenzl-bridge",
    "schur-element",
    "cyclotomic",
    "closed-form",
    "principal-specialization",
  ],
});
