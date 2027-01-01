import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-quotient-genus",
  title: "The quotients of Bring's surface: genus and holomorphic differentials",
  lean: { ref: "qou:RiemannSurfaceField.bring_quotient_genus_complete" },
  uses: ["rem:brings-curve", "prop:bring-holomorphic-differentials", "prop:bring-orbifold-signatures"],
  cites: ["chevalley-weil1934"],
  tags: ["brings-surface", "riemann-surface", "holomorphic-differentials", "quotient", "genus"],
  proofs: ["prf:bring-quotient-genus"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-qinv`. Lean, sorry-free. (i) is `RiemannSurfaceField.invariant_forms` in `QOU/Transcendental/MathlibExt/RiemannSurfaceQuotient/InvariantForms.lean`, for every compact Riemann surface; the quotient itself is `riemann_hurwitz_quotient`. (ii) is `bring_quotient_genus` in `QOU/Transcendental/BringsSurface/BringForms/QuotientGenus.lean`; the sums over the 19 subgroups are `sum_psi` in `QOU/BringsSurface/PsiOfCycleType.lean`, and the list is complete by `SubgroupsS5.existsUnique_conj_rep`. (iii) is `strand_forms` in `QOU/Transcendental/BringsSurface/BringForms/StrandForms.lean`; its zeros are read off from (ii) of prop:bring-holomorphic-differentials.",
    },
  ],
});
