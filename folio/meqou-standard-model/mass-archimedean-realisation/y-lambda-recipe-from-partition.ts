import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:y-lambda-recipe-from-partition",
  title:
    "Recipe: $\\lambda \\mapsto y_\\lambda(q)$ — explicit q-rational construction over $\\mathbb{Q}(q)$",
  lean: {
    ref: "qou:QOU.SchurWeyl.MarkovWeights.y_lambda_recipe",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:prop:wenzl-level-two-markov-weight-formula", "prop:y-lambda-cyclotomic-factorization"],
  proofs: ["prf:y-lambda-recipe-from-partition"],
  cites: ["wenzl1988", "macdonald1995"],
  tracking: ["qou-lby1"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Sibling `.lean`: the class `WenzlRecipeSpec` and the constant-zero `JonesMarkovCoefficient` are removed (bean qou-ptah). `yLambdaRecipe_eq_schurTwo` identifies the recipe value with the block weight $s_\\lambda(q, q^{-1})/(q + q^{-1})^n$, and `y_lambda_recipe_correct` proves that every Markov trace at $z = q^3/(q^2+1)$ is $\\sum_\\lambda y_\\lambda(q)\\,\\chi^\\lambda$ when $q^{2k} \\neq 1$ for $1 \\le k \\le n$ and $q^2 \\neq -1$, so roots of unity of higher order are allowed." },
    { kind: "status", date: "2026-12-22", body: "Proved instead of cited (`qou-cw7h`). `QOU.SchurWeyl.MarkovWeights.y_lambda_recipe` (`BraidKnotOctonion/SchurTwoBranching.lean`), over any commutative ring with $q$ not a root of unity (`GenericUnits`): every Markov trace at $z = q^3/(q^2+1)$ is $\\sum_\\lambda S_\\lambda/(1+q^2)^n\\, \\chi^\\lambda$ with $S_\\lambda = Q^{n(\\lambda)} \\prod (1 - Q^{2+c})/(1 - Q^h)$, $Q = q^2$; the normaliser is $\\sum_\\mu f^\\mu S_\\mu = (1+q^2)^n$; and $S_\\lambda = 0$ beyond two rows. The cyclotomic denominator of step 5 is `prop:y-lambda-cyclotomic-factorization`. The level computation of step 2 and the worked example are checked in the text only. `yLambdaRecipe_eq_ocneanuWeight` (sibling `.lean`) stays as the finite-$n$ companion." },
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
