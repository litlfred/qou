import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:baryon-product-from-alt",
  renamedFrom: ["conj:baryon-product-from-alt"],
  proofs: ["prf:baryon-product-from-alt"],
  title: "The Vandermonde of the colour-sheet velocities",
  uses: ["meqou-geometry-and-mass:rem:color-tube-cubic"],
  defines: [],
  tags: [
    "schur-weyl",
    "alternating-representation",
    "wedderburn",
    "frobenius-pairing",
    "color-tube",
    "vandermonde",
    "baryon",
    "categorical",
    "archimedean-universe",
  ],
  lean: {
    ref: "qou:QOU.BringsSurface.BaryonIntegrand.baryon_integrand",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Promoted from conjecture to proposition (bean qou-skf0). The statement now gives the explicit formula E^2 lambda = s V(a,b,c), proved over every commutative ring, and replaces the monodromy computation by the Galois group over K(z), proved for every unique factorisation domain K of characteristic 0. That the baryon has sign type is stated as the definition of the integrand. Nothing here uses `conj:atom-word-mass-derivation`, which was the reason for the cascade demotion of 2026-11-20. The notes below describe the earlier versions." },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "Conjecture audit 2026-11-28 (chunk C): **KNOWN-THEOREM (math part).** Every alternating polynomial is the Vandermonde times a symmetric one (classical, any domain of characteristic ≠ 2). The S₃ monodromy is a computation. The identification with a baryon integrand is a definition. Lean proves the Vandermonde expansion. Audit table: docs/audits/2026-11-28-conjecture-audit-C.md.",
    },
    {
      kind: "refined-framing",
      date: "2026-11-20",
      body: "Owner ruling 2026-11-20 (bean `qou-w8cg`): the statement said the product $\\prod_k dc_k/dz$ is the sign-isotype projection. That product is symmetric under sheet exchange, so it lies in the trivial isotype; the sign only appears on $e_1 \\wedge e_2 \\wedge e_3$ before the non-equivariant identification with $R$. Restated with $\\lambda_{\\mathrm{baryon}}$ the Vandermonde in the velocities, which is what the Lean proves. Also removed: the claim that $\\sum_{k \\neq l} (dc_k/dz)(c_l + z)$ projects onto the standard isotype (that sum is symmetric too), and, in the proof sketch, the step $\\prod_k dc_k/dz = \\pm V_3/\\Delta$ with its corollary $(\\prod_k dc_k/dz)^2 = 1/\\Delta$, which do not follow. Whether the physical baryon occupies $\\mathrm{Alt}^3$ remains an input.",
    },
    {
      kind: "status",
      date: "2026-11-20",
      body: "**Demoted to `conjecture` (owner, 2026-11-20, bean `qou-6qbv`; W8, full cascade).** `terms-2-6-higher-operations` and `spectral-sequence-h3-explicit` (formerly `prop:`) state open research claims (the Term 2/6 Wedderburn/residue identifications; the explicit $d_1, d_2$ on $H_3$) whose Lean siblings carried them on context-class fields any instance could satisfy. Both were demoted, and by the conjectural-propagation rule (AGENTS.md §3b) so was every provable block whose `uses[]` cone reaches them. The owner chose the full cascade over dropping citational edges. Label prefix changed to `conj:`. Nothing in the mathematics or the Lean of this block changed.",
    },
  ],
});
