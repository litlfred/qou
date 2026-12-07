import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "J-5 restated (owner card, group B statement fixes): conjugation-invariant elements of H^(n)(q) are central, not scalar. The inline proof moved to `prf:vertex-algebra-jet-relations`. The Lean sibling has no observability declaration to update." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:vertex-algebra-jet-relations",
  lean: { ref: "qou:QOU.VertexAlgebra.JetRelations.euler_level_stable",
    validation: "not_checked",
  },
  title: "QU/QUO and cohomological relations on the jet bundle",
  tags: [
    "vertex-operator", "jet-prolongation", "brane-tower",
    "hecke-algebra", "knot-coordinates", "relations",
  ],
  uses: [
    "prop:vertex-algebra-relations",
    "rem:prolongation-categorical",
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  proofs: ["prf:vertex-algebra-jet-relations"],
});
