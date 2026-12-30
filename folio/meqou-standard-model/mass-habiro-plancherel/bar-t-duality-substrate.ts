import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.BarDuality.bar_t_duality_every_item. Axioms propext, Classical.choice, Quot.sound at most. The last paragraph, on the reflection of the parameter, is `MathlibExt.BarDuality.colourF_symmetries` (`MathlibExt/EllipticCurve/DescartesReflectionCubic.lean`), over every commutative ring with 4 ≠ 0. Issue #21300." },
    { kind: "caveat", date: "2026-12-29", body: "The Lean `bar_t_duality_descartes` proves elementary polynomial facts about the parametrised family: `zOf (s⁻¹) = −zOf s`, the coefficient `r` vanishes exactly at `z = −1` (so its reflection exactly at `z = 1`), `p > 0`, and the discriminant `−4p³ − 27r²` is negative; the T-duality reading is not derived. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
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
    validation: "trivial",
  },
  uses: [
    "meqou-geometry-and-mass:rem:t-duality-elliptic",
    "prop:bar-self-dual-confinement-band",
  ],
});
