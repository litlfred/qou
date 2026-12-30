import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnotOctonion.QuinticBringWeight.weight_match_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21259." },
    { kind: "note", date: "2026-12-11", body: "lean.ref moved from bring_weight_match (only $\\zeta_5^4 = \\zeta_5^{-1}$) to weight_match_iso: for transcendental eigenvectors $x$, $w$ of algebra maps with the same eigenvalue, $f(x) \\mapsto f(w)$ is an isomorphism of the spans of powers (in fact of the generated subalgebras), and both actions are the substitution $f \\mapsto f(\\mu X)$, so it is equivariant. The two eigenvalue facts are lagrangeResolvent_shift_eigenvalue and the sibling prop:x5-z5-automorphism; the transcendence of $x$ on $\\mathcal{X}_5$ and of $w_1$ on Bring's surface is the linear-independence step of the narrative proof, a hypothesis of the Lean. The statement is unchanged." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration bring_weight_match proves only $\\zeta_5^4 = \\zeta_5^{-1}$; the eigenvector statements for $w_1$ and $x$ and the $\\mathbb{Z}_5$-equivariant linear isomorphism of the spans of their powers are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:x5-bring-weight-identification",
  lean: { ref: "qou:QOU.BraidKnotOctonion.QuinticBringWeight.weight_match_every_item", validation: "not_checked" },
  title: "$\\mathbb{Z}_5$-weight identification: $x$ on $\\mathcal{X}_5$ matches $w_1$ on Bring",
  tags: ["lagrange-resolvent", "z5", "weight-grading", "bring", "hyperelliptic"],
  uses: ["prop:x5-z5-automorphism"],
});
