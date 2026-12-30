import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Torsion.torus_knot_generators_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21254." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:torus-knot-generators",
  title: "Finiteness of the $T_{m,n}$ generator set",
  tags: [
    "torus-knot",
    "generator",
    "euler-characteristic",
    "genus",
    "finiteness",
  ],
  lean: { ref: "qou:QOU.Torsion.torus_knot_generators_every_item",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:prop:euler-char-stability",
    "prop:s5-equivariant-torus-knots",
  ],
  proofs: ["prf:torus-knot-generators"],
});
