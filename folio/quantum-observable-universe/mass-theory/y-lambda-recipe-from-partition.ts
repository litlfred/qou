import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:y-lambda-recipe-from-partition",
  title:
    "Recipe: $\\lambda \\mapsto y_\\lambda(q)$ — explicit q-rational construction over $\\mathbb{Q}(q)$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.y_lambda_recipe_from_partition",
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
