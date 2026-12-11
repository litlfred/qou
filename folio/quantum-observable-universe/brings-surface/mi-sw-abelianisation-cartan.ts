import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2 and 3). The triviality of the bundle over $\\mathcal{S}_c$ is now a stated hypothesis (its classification argument via $\\pi_1(\\mathrm{SU}(2)) = 0$ had no proof or checked source here); former item 3, whose conclusion $A^0 = X\\,dz$ restated its own hypothesis and whose Lean was transitivity of class fields, moved to `rem:mi-sw-cartan-seiberg-witten`. `lean.ref` moved from `mi_sw_cartan_reduction` to `mi_sw_cartan_weight_split` (sibling `.lean`), which proves item 2 pointwise. Supersedes the caveats below." },
    {
      kind: "note",
      date: "2026-12-11",
      body: "Formalised on $\\mathfrak{sl}_2$-valued forms (owner ruling 2026-12-11, formalise now), in `QOU/MassTheory/mi_sw_cartan_reduction.lean`. The connection form is a traceless $2\\times 2$ matrix of scalar $1$-forms over any commutative ring; `sl2_weight_decomposition` and `sl2_weight_decomposition_unique` prove item 2 (existence and uniqueness of $A = A^0\\otimes H + A^+\\otimes E_+ + A^-\\otimes E_-$), `lambdaSW` defines $\\lambda_{\\mathrm{SW}} = X\\,dz$, and `mi_sw_cartan_reduction_sl2` proves item 3 under its stated hypothesis. Not formalised: item 1, the triviality of every principal $\\mathrm{SU}(2)$-bundle over $S^2$ (Mathlib has no classification of principal bundles; bean qou-jh7o), and the remark that $A^0$ is purely imaginary when $A$ comes from $\\mathfrak{su}(2)$. The class-based `mi_sw_cartan_reduction` is kept.",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration mi_sw_cartan_reduction derives $A = \\mathrm{cartanEmbed}(X\\,dz)$ and $A^0 = \\lambda_{\\mathrm{SW}}$ from hypotheses that the off-diagonal components vanish and that the Cartan component equals $X\\,dz$; the trivialisation of the bundle over $\\mathcal{S}_c$ and the identification of the Cartan component with $X\\,dz$ are assumed, not formalised.",
    },
    { kind: "caveat", date: "2026-11-21", body: "The Lean derives the conclusion by composing two local identities carried as hypotheses (`cartan_local_form`, `sw_eq_local_form`), so $A^0 = \\lambda_{\\mathrm{SW}}$ is assumed piecewise rather than derived (round-trip audit pass 2, C18). $H, E_\\pm$ span $\\mathfrak{sl}_2(\\mathbb{C})$, not $\\mathfrak{su}(2)$; the narrative is corrected. The Cartan component of a connection form is gauge-dependent, so its equality with $\\lambda_{\\mathrm{SW}}$ holds only in a chosen gauge." },
  ],
  label: "lem:mi-sw-abelianisation-cartan",
  title: "Cartan reduction: weight split of the SU(2) connection on the exceptional divisor",
  lean: {
    ref: "qou:QOU.ArchimedeanUniverse.CartanSplit.mi_sw_cartan_weight_split",
    validation: "not_checked",
  },
  uses: [
    "rem:brings-smoothness",
    "rem:weight-space-decomposition",
    "rem:color-bundles",
  ],
  proofs: ["prf:mi-sw-abelianisation-cartan"],
  tags: [
    "seiberg-witten",
    "abelianisation",
    "cartan-reduction",
    "exceptional-divisor",
    "spectral-curve",
  ],
});
