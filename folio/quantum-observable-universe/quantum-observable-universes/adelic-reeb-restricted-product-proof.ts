import { proof } from "../../schema/builders";

export default proof({
  label: "prf:adelic-reeb-restricted-product",
  title: "Proof of Restricted-product structure of the Reeb $\\omega$-order: additivity over places and local--global squeeze",
  of: "prop:adelic-reeb-restricted-product",
  uses: ["prop:adelic-reeb-restricted-product"],
  lean: { ref: "qou:QOU.AlgebraicSubstrate.adelic_reeb_squeeze_local_to_global" },
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Proof.** Both parts are proved formally over the abstract value group\n$\\Gamma$ in\n[`adelic-reeb-restricted-product.lean`](adelic-reeb-restricted-product.lean).\n\nThe squeeze\n is `Finset.sum_lt_sum`: a finite sum of\n\n(formalised in Lean as a linearly ordered abelian group:\n`AddCommGroup` $+$ `LinearOrder` $+$ `IsOrderedCancelAddMonoid`)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): promotes the single global $\\varepsilon$-squeeze of\n[surreal squeeze](#lem:surreal-squeeze) to a *separate squeeze at each prime*,\nwhich is the local–global content used by\n[adelic–Tate surreal squeeze](#rem:adelic-tate-squeeze)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): : it is what makes the two dual archimedean reductions of\n[adelic–Tate surreal squeeze](#rem:adelic-tate-squeeze) — the fibre functor\n$\\tau_{\\mathrm{arch}} = \\pi_\\infty$ across places, and the standard part\n$\\mathrm{St} : \\mathbf{No} \\to \\mathbb{R}$ along the filtration — land in the\nsame ordered target, and it is the natural place to look for further exploitable\nrigidity (e.g. the automorphic generalisation flagged in the outlook of\n[adelic–Tate surreal squeeze](#rem:adelic-tate-squeeze))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): **Downstream.** This proposition supplies the local–global skeleton consumed by\n[adelic–Tate surreal squeeze](#rem:adelic-tate-squeeze) and, through it, the\nleading-coefficient reduction of [BSD surreal bound](#rem:bsd-surreal-bound).\nThe squeeze content is purely structural: it takes the per-place inequalities\nas hypotheses and is therefore independent of the q-NS conjecture cone behind\n[surreal squeeze](#lem:surreal-squeeze)." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «In Lean, `QOU.AlgebraicSubstrate` defines the global order as the finite sum `globalOrd` over the active set; Step 2 is `adelic_reeb_order_additive` and Step 3 is `adelic_reeb_squeeze_local_to_global`, both over an arbitrary linearly ordered abelian group.»" },
  ],
});
