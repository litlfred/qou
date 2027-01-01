import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borel-partial-resolution",
  title:
    "Borel's theorem gives the $K$-group ranks of the Bring-natural fields, not the sharpness of the depth correspondence",
  lean: {
    ref: "qou:QOU.AppendixSurreals.BorelPartialResolution.borel_partial_resolution_kGroups",
    validation: "not_checked",
  },
  // rem:k-theory-period-rosetta dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // linked in the .md only as background for why Borel's theorem matters; the proposition records Borel ranks, which do not depend on it. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  uses: ["meqou-geometry-and-mass:prop:bring-natural-field-k-ranks", "thm:borel-rank-theorem"],
  tags: [
    "borel-theorem",
    "k-theory",
    "keystone-discharge",
    "bring-natural-fields",
    "beilinson-conjecture",
    "graded-mikusinski",
    "explicit-dimensions",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Borel's rank formula is no longer cited: it is thm:borel-rank-theorem, proved here (bean qou-g7f9; owner card 2026-12-23, \"Add the theorem and proof\"). `borel_partial_resolution_kGroups` proves the dimensions of $K_3$ and $K_5$ of the four fields and of their indecomposable parts, with the signatures, the irreducibility of the quintic and the unit ranks. The indecomposable part is formalised as the quotient by the values of any family of products that have a factor of positive even degree." },
    {
      kind: "status",
      body: "See [Table 2](#tbl:borel-partial-resolution-table2-data).",
    },
    { kind: "caveat", date: "2026-12-14", body: "Superseded by the status note of 2026-12-23. Borel's rank formula is cited (provedIn borel1974, §12.2, Proposition, checked 2026-12-14 against the Numdam scan; Borel states it for $K_i$ of an order, here $\\mathcal{O}_F$, and rationally $K_{2n-1}(\\mathcal{O}_F)$ and $K_{2n-1}(F)$ agree for $n \\ge 2$ by Quillen's localisation sequence, the K-groups of finite fields being torsion). In the Lean declaration the formula is borelRankPredicted, evaluated at the numbers of real and complex places of each field; the signatures, the irreducibility and degree of the quintic field, the values of the formula on the four fields, and the ranks of their unit groups (Dirichlet, from Mathlib) are proved. That the values are the ranks of the K-groups is Borel's theorem and stays cited. Its formalisation is tracked on bean qou-g7f9." },
    { kind: "note", date: "2026-12-08", body: "Narrowed to Borel's quoted rank formula and the signatures of the four Bring-natural fields, which the Lean declaration borel_partial_resolution_table proves (irreducibility and degree of the quintic field, three real places, cyclotomic place counts). The depth-2 and depth-3 consequences for the depth correspondence are in rem:borel-partial-resolution-depth-rows." },
  ],
});
