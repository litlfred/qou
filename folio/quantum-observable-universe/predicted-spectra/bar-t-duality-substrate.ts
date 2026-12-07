import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Wording fixed (owner card 2026-12-07, 'Draft all fixes as PRs'): the Z/2 x Z/2 sentence was unproved (the reflection (X, z) -> (X, -z) does not preserve F(X, z), so no common space for the two involutions is given); it is now stated as open." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `bar_t_duality_substrate` proves that $q \\mapsto q^{-1}$ is an order-reversing involution of $\\mathbb{R}_{>0}$ fixing $1$ and that it carries a zero at $a$ of $f$ to a zero at $a^{-1}$ of $f \\circ \\iota$; the elliptic curves $\\mathcal{E}_q$, the identity $\\iota_*\\mathcal{E}_q = \\mathcal{E}_{q^{-1}}$, the $j$-invariant involution and the confinement band are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:bar-t-duality-aether",
  renamedFrom: ["prop:bar-t-duality-substrate"],
  title:
    "Aether-level bar T-duality: $\\mathcal{E}_q \\leftrightarrow \\mathcal{E}_{1/q}$",
  tags: [
    "t-duality",
    "bar-involution",
    "skew-symmetry",
    "elliptic-curve",
    "substrate-parameter",
    "hecke-bar",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.BarTDualitySubstrate.bar_t_duality_substrate",
    validation: "not_checked",
  },
  uses: [
    "rem:t-duality-elliptic",
    "prop:bar-self-dual-confinement-band",
  ],
});
