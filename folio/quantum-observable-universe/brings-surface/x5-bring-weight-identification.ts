import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration bring_weight_match proves only $\\zeta_5^4 = \\zeta_5^{-1}$; the eigenvector statements for $w_1$ and $x$ and the $\\mathbb{Z}_5$-equivariant identification of isotypic components and graded rings are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:x5-bring-weight-identification",
  lean: { ref: "qou:QOU.HyperellipticQuintic.bring_weight_match", validation: "not_checked" },
  title: "$\\mathbb{Z}_5$-weight identification: $x$ on $\\mathcal{X}_5$ matches $w_1$ on Bring",
  tags: ["lagrange-resolvent", "z5", "weight-grading", "bring", "hyperelliptic"],
  uses: ["prop:x5-z5-automorphism"],
});
