import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Item 1 is now proved in Lean, not only stated: `SU2Sphere.connection_split` gives the bijection between connection forms and `1`-forms in a smooth trivialisation, the gauge rule, the equivalence of smoothness, and the identification of the Lie algebra of SU(2) with su(2), for any principal SU(2)-bundle of class C^n, n >= 1, over a smooth manifold homeomorphic to the sphere. Supersedes the 2026-12-22 note below. The pointwise matrix split `mi_sw_cartan_weight_split` stays in the sibling `.lean`." },
    { kind: "status", date: "2026-12-23", body: "The smooth trivialisation is no longer a hypothesis: it exists by `prop:su2-bundle-sphere-trivial`, now proved for smooth bundles." },
    { kind: "status", date: "2026-12-22", body: "The hypothesis is now a smooth trivialisation; a continuous one exists by `prop:su2-bundle-sphere-trivial` (Lean). The Lean of this block covers item 2 pointwise; item 1 is the definition of a connection form in a trivialisation and is not in Lean." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2 and 3). The triviality of the bundle over $\\mathcal{S}_c$ is now a stated hypothesis (its classification argument via $\\pi_1(\\mathrm{SU}(2)) = 0$ had no proof or checked source here); former item 3, whose conclusion $A^0 = X\\,dz$ restated its own hypothesis and whose Lean was transitivity of class fields, moved to `rem:mi-sw-cartan-seiberg-witten`. `lean.ref` moved from `mi_sw_cartan_reduction` to `mi_sw_cartan_weight_split` (sibling `.lean`), which proves item 2 pointwise. Supersedes the caveats below." },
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
    ref: "qou:SU2Sphere.connection_split",
    validation: "not_checked",
  },
  uses: [
    "prop:su2-bundle-sphere-trivial",
    "rem:brings-smoothness",
    "meqou-foundations:rem:weight-space-decomposition",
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
