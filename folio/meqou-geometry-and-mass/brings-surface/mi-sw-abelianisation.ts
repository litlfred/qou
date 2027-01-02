import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mi-sw-abelianisation",
  renamedFrom: ["conj:mi-sw-abelianisation"],
  proofs: ["prf:mi-sw-abelianisation"],
  lean: { ref: "qou:QOU.Transcendental.BringsSurface.cartan_abelianisation", validation: "leanok" },
  title: "The multiplicative integral of a Cartan-valued connection is the exponential of its period",
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "The class `MISWAbelianisation` now has instances (bean qou-xpmj): for ordered products in any monoid (`QOU.BringsSurface.miswAbelianisation_orderedProd`) and for the multiplicative integrals of Cartan-valued connections along paths (`QOU.Transcendental.BringsSurface.misw_abelianisation_path`)." },
    { kind: "status", date: "2026-12-28", body: "Restated and proved (bean qou-skf0, qou-mgbh). The conjecture equated the multiplicative integral over the closed surface S_c with exp(a_D^(n) H) for a period over a chosen cycle. The left side does not depend on the cycle, so the equation could hold for every cycle only with integer residues (item 3). What is true, and proved, is the statement for the path-ordered integral along the cycle. The class `MISWAbelianisation` of the old statement is no longer the reference of this block." },
    { kind: "status", date: "2026-12-22", body: "Restated by owner card 2026-12-22 (\"Compare the group elements\" on \"Restate the conjecture on the exceptional sphere?\"): the multiplicative integral equals exp(a_D^(n) H). The former display equated a Killing-form norm of the integral with |a_D^(n)|, which no function of the integral can satisfy: residue sums 0 and 1 give the same group element (`QOU.Transcendental.BringsSurface.no_period_norm_of_holonomy`). For the path-ordered integral around a circle the new identity is proved, granted the Cartan hypothesis (`QOU.Transcendental.BringsSurface.tendsto_orderedProd_circle`). The surface-ordered integral and the Cartan hypothesis stay open; the class `MISWAbelianisation` states the new identity with no instance." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-mgbh. The proof sketch reduces the claim to the commuting case of the multiplicative integral and a Killing-form norm identity, neither of which is proved; the Lean projects a class field equal to the conclusion." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration mi_sw_abelianisation proves the equality of the two sequences only by projecting the field abelianises of the hypothesis class MISWAbelianisation, so it assumes the conclusion; the abelianisation of the multiplicative integral on the exceptional divisor is not formalised." },
    {
      kind: "note",
      date: "2026-11-28",
      body:
        "**Bring tessellation, WKB Stokes flips, and non-abelian surface Stokes provenance (`docs/audits/2026-11-28-torsion-reeb-stokes-evidence-and-relevancy.md`).** (1) Weber (2005, Theorem 1.1, Proposition 2.2, Corollary 5.5) and Riera and Rodr\u00edguez (1992, \u00a72, Lemma 1) construct Bring's genus-$4$ curve $\\Sigma_4$ from the hyperbolic $(2,4,5)$ / $\\{5,4\\}$ tessellation of Kepler's small stellated dodecahedron with $\\mathrm{Aut}(\\Sigma_4) = S_5$ and $\\mathrm{Jac}(\\Sigma_4) \\sim E^4$. (2) Gaiotto, Moore, and Neitzke (2013, Adv. Math. 234, \u00a75--7 and \u00a711; Ann. Henri Poincar\u00e9 14, \u00a75, \u00a710) construct WKB triangulations and spectral-network abelianisation whose flips across BPS walls act by Kontsevich--Soibelman / quantum-dilogarithm Stokes symplectomorphisms. (3) Brali\u0107 (1980, \u00a7II, eqs. (2.11)--(2.19)) gives the gauge-physics surface-ordered non-abelian Stokes theorem in $2$d Yang--Mills theory that Yekutieli (2015, Ch. 6--7) axiomatises via crossed modules and multiplicative surface integrals. **Claim boundary:** none of these external theorems discharges `MISWAbelianisation` automatically; transporting spectral-network or Seiberg--Witten abelianisation onto $\\mathcal{S}_c$ still requires exhibiting the spectral cover and fake-flatness hypotheses noted in the prose.",
    },
    { kind: "note", date: "2026-11-24", body: "Relocated from the block prose by the reading-order drain (qou-d4kh): of the ([mass identity](#def:mass-identity))" },
    {
      kind: "status",
      date: "2026-08-08",
      body:
        "Lean status corrected from `not_checked` to `trivial` (bean qou-slpd). " +
        "The file builds and is sorry-free — that part was never in doubt, it " +
        "had simply not been checked. What checking it showed is that the " +
        "declaration carries NO mathematical content: " +
        "`theorem mi_sw_abelianisation (_bs) (n) (sw_period mi_integral : ℕ → ℝ) " +
        "(fake_flat_abelian : ∀ k, mi_integral k = sw_period k) : " +
        "mi_integral n = sw_period n := fake_flat_abelian n`. The hypothesis IS " +
        "the conclusion, universally quantified; the proof is a projection. The " +
        "entire claim — that fake-flatness forces abelianisation on the " +
        "exceptional divisor, so the MI integral reduces to the SW period — is " +
        "ASSUMED as `fake_flat_abelian`, not derived. Per the schema, `trivial` " +
        "is the enum value for a trivially-true lemma, so that is now what the " +
        "field says. This matters because the block sits upstream of the " +
        "keystone `conj:qdifference-kernel-prolongation-symbol` via its `uses[]`; " +
        "the keystone's premises should not read as Lean-backed when one of them " +
        "is a restatement. Discharging it means proving the abelianisation, i.e. " +
        "steps (1)-(3) of the proof outline in `QOU/BringsSurface.lean`, not " +
        "assuming their conclusion.",
    },
    {
      kind: "status",
      date: "2026-08-08",
      body:
        "**Restated as a class with no instance** (bean qou-kyst; owner said " +
        "proceed). `QOU/BringsSurface.lean` now declares " +
        "`class MISWAbelianisation (sw_period mi_integral) : Prop` with the " +
        "abelianisation as its single field, and `mi_sw_abelianisation` derives " +
        "the conclusion from `[K : MISWAbelianisation …]`. This is how the " +
        "corpus already carries its other open content-bearing claims (§3b-tax, " +
        "cf. `QDifferenceKernelIsProlongationSymbol`). The difference from the " +
        "old form is not cosmetic: the previous theorem could be discharged by " +
        "handing it its own conclusion, whereas an instance must now exhibit " +
        "the abelianisation. The open state is in the type. `validation` moved " +
        "`trivial` → `stub`, which is the enum value for a declaration whose " +
        "content is not supplied. Mathlib cannot support a real instance — " +
        "principal bundles over S², nonabelian gauge theory, Yekutieli " +
        "multiplicative integration — so no-instance is expected to persist; " +
        "what has changed is that it is now stated rather than disguised.",
    },
    {
      kind: "note",
      date: "2026-08-23",
      body:
        "**The block was never actually wired to that restatement** (bean " +
        "`qou-lo1t`). The note above describes `QOU/BringsSurface.lean`, but " +
        "`lean.ref` read `qou:QOU.Brings.mi_sw_abelianisation` while the " +
        "declaration lives in namespace `QOU.BringsSurface` — `QOU.Brings` is a " +
        "different, real namespace, so the ref named a declaration that exists " +
        "nowhere. Resolution therefore fell to the sibling " +
        "`mi-sw-abelianisation.lean`, which carried neither `mi_sw_abelianisation` " +
        "nor any content: a `structure MISWAbelianisation` — colliding by name " +
        "with the honest library `class` — plus `mi_sw_nonneg` and " +
        "`sw_determines_mi`, each returning one of its own fields verbatim. The " +
        "sibling is deleted (§0a forbids a stub shadowing a real library " +
        "declaration; its three declarations had no reference anywhere) and the " +
        "ref now names the class-with-no-instance the notes above describe. " +
        "`validation: \"stub\"` is unchanged and still accurate.",
    },
  ],
  cites: [
    "seiberg-witten1994b",
    "donagi1997",
    "arxiv-1204.4824v2",
    "gaiotto-moore-neitzke2013",
    "yekutieli2015",
    "bralic1980",
    "weber2005",
    "riera-rodriguez-1992",
    "blanes-casas-oteo-ros2009",
  ],
  uses: [
    "rem:brings-smoothness",
  ],

});
