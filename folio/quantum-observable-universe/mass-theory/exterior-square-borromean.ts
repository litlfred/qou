import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exterior-square-borromean",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "The $S_{10}$-decomposition $\\Lambda^2(\\mathbf{1} \\oplus V_{(9,1)}) \\cong V_{(9,1)} \\oplus V_{(8,1,1)}$ ($45 = 9 + 36$) via exterior powers of the standard representation is cited (`provedIn`) to Fulton–Harris Lecture 4, §4.1, Prop. 4.12 and Ex. 4.6.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration exterior_square_borromean takes the dimensions 45, 9 and 36 from fields of ExteriorSquareBorromeanContext and checks 45 = 9 + 36; the S_10-decomposition Λ²V_nat ≅ V_(9,1) ⊕ V_(8,1,1) is not formalised." },
  ],
  title: "$45 = \\dim_q \\Lambda^2(V_{\\mathrm{nat}}^{10})$ — Borromean strand-pair representation",
  lean: {
    ref: "qou:QOU.MassTheory.exterior_square_borromean",
    validation: "not_checked",
  },
  cites: ["fulton-harris1991"],
  tracking: ["qou-oarv"],
  provedIn: {
    cite: "fulton-harris1991",
    locator:
      "Lecture 4, §4.1, Prop. 4.12 and Ex. 4.6 (exterior powers Λ^k V_{(n-1,1)} of the standard representation of S_n are the hook Specht modules V_{(n-k,1^k)}, giving Λ²(1 ⊕ V_{(9,1)}) ≅ V_{(9,1)} ⊕ V_{(8,1,1)} of dimension 9 + 36 = 45)",
  },
  uses: [
    "rem:borromean-baryon-interpretation",
    "prop:spectral-sequence-collapse",
  ],
});
