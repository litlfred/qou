import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exterior-square-borromean",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration exterior_square_borromean takes the dimensions 45, 9 and 36 from fields of ExteriorSquareBorromeanContext and checks 45 = 9 + 36; the S_10-decomposition Λ²V_nat ≅ V_(9,1) ⊕ V_(8,1,1) is not formalised." },
  ],
  title: "$45 = \\dim_q \\Lambda^2(V_{\\mathrm{nat}}^{10})$ — Borromean strand-pair representation",
  lean: {
    ref: "qou:QOU.MassTheory.exterior_square_borromean",
    validation: "not_checked",
  },
  uses: [
    "rem:borromean-baryon-interpretation",
    "prop:spectral-sequence-collapse",
  ],
});
