import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "def:knot-particle-generation",
  defines: ["torus-knot-generators"],
  title: "Torus knot generators and linking operations",
  tags: [
    "knot",
    "particle",
    "generation",
    "torus-knot",
    "hopf-link",
    "color-tube",
    "skein",
    "exceptional-divisor",
  ],
  lean: { ref: "qou:QOU.Torsion.KnotParticleGeneration",
    validation: "leanok",
  },
  uses: [
    "def:standard-model",
    "prop:skein-generation",
    "meqou-geometry-and-mass:prop:torus-knot-generators",
    "meqou-geometry-and-mass:rem:color-tube-interpretation",
  ],
});
