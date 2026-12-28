import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.BarDuality.bar_t_duality_every_item. Axioms propext, Classical.choice, Quot.sound at most. The last paragraph, on the reflection of the parameter, is `MathlibExt.BarDuality.colourF_symmetries` (`MathlibExt/EllipticCurve/DescartesReflectionCubic.lean`), over every commutative ring with 4 ≠ 0. Issue #21300." },
    { kind: "caveat", date: "2026-11-29", body: "(Superseded 2026-12-28.) The Lean declaration `bar_t_duality_substrate` proves that $q \\mapsto q^{-1}$ is an order-reversing involution of $\\mathbb{R}_{>0}$ fixing $1$ and that it carries a zero at $a$ of $f$ to a zero at $a^{-1}$ of $f \\circ \\iota$; the elliptic curves $\\mathcal{E}_q$, the identity $\\iota_*\\mathcal{E}_q = \\mathcal{E}_{q^{-1}}$, the $j$-invariant involution and the confinement band are not formalised." },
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
    ref: "qou:MathlibExt.BarDuality.bar_t_duality_every_item",
    validation: "not_checked",
  },
  uses: [
    "rem:t-duality-elliptic",
    "prop:bar-self-dual-confinement-band",
  ],
});
