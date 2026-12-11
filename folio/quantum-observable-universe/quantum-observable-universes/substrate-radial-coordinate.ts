import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration aether_radial_coordinate proves $\\mathcal{L}_\\xi Z = J\\hbar_q Z$ by projecting the field claim_reeb_rotation of the context class SubstrateRadialContext, so it assumes the conclusion; the limits $Z \\to 0$ as $q \\to \\infty$ and $Z \\to \\infty$ as $q \\to 1$ are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:aether-radial-coordinate",
  renamedFrom: ["prop:substrate-radial-coordinate"],
  lean: { ref: "qou:QOU.aether_radial_coordinate",
    validation: "not_checked",
  },
  title: "Aether deformation parameter as the radial coordinate",
  proofs: ["prf:aether-radial-coordinate"],
  tags: ["substrate", "projective", "boson", "fermion"],
  uses: [
    "def:contact-affine-chart",
    "def:fermion-boson-decomposition",
    "def:quantum-planck-constant",
    "ex:q-reeb-flow",
    "prop:reeb-u1-chart-swap",
  ],
});
