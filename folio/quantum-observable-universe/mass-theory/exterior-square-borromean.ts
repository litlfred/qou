import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exterior-square-borromean",
  tracking: ["qou-zeta"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in fulton-harris1991 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref `QOU.MassTheory.exterior_square_borromean` checks $45 = 9 + 36$ on dimensions supplied by a context; it is a wrapper and does not prove the decomposition. Formalising the cited theorem in Lean is bean qou-zeta." },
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
  provedIn: {
    cite: "fulton-harris1991",
    locator:
      "Lecture 3, §3.2, Prop. 3.12 (each exterior power Λ^k V of the standard representation V = V_{(n-1,1)} of S_n is irreducible) and Lecture 4, Ex. 4.6 (Λ^k V is the hook representation V_{(n-k,1^k)}); with C^{10} = 1 ⊕ V_{(9,1)} this gives Λ²C^{10} ≅ V_{(9,1)} ⊕ V_{(8,1,1)}, 45 = 9 + 36",
  },
  uses: [
    "rem:borromean-baryon-interpretation",
    "prop:spectral-sequence-collapse",
  ],
});
