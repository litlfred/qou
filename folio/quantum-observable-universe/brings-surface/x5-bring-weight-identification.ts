import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Formalised on the coordinate rings (owner ruling 2026-12-11, formalise now). Over any field $K$ with a primitive fifth root of unity $\\zeta$, the Lean sibling builds $\\mathcal{O}(\\mathcal{X}_5) = K[x][y]/(y^2 - x^5 + 1)$ and $S(\\mathcal{B}_{\\mathrm{Br}}) = K[x_0,\\dots,x_4]/(p_1, p_2, p_3)$ with the two $\\mathbb{Z}_5$-actions, and `x5_bring_weight_identification` proves $\\sigma\\cdot x = \\zeta^4 x$, $\\sigma(w_1) = \\zeta^4 w_1$ ($\\zeta^4 = \\zeta^{-1}$), the linear independence of the powers of $x$ and of $w_1$, and the $\\sigma$-equivariant linear isomorphism of their spans with $x^k \\mapsto w_1^k$. The earlier `bring_weight_match` ($\\zeta_5^4 = \\zeta_5^{-1}$ in $\\mathbb{C}$) is kept." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration bring_weight_match proves only $\\zeta_5^4 = \\zeta_5^{-1}$; the eigenvector statements for $w_1$ and $x$ and the $\\mathbb{Z}_5$-equivariant linear isomorphism of the spans of their powers are not formalised. (Superseded 2026-12-11: see the note of that date.)" },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:x5-bring-weight-identification",
  lean: { ref: "qou:QOU.HyperellipticQuintic.Genuine.x5_bring_weight_identification", validation: "not_checked" },
  title: "$\\mathbb{Z}_5$-weight identification: $x$ on $\\mathcal{X}_5$ matches $w_1$ on Bring",
  tags: ["lagrange-resolvent", "z5", "weight-grading", "bring", "hyperelliptic"],
  uses: ["prop:x5-z5-automorphism"],
});
