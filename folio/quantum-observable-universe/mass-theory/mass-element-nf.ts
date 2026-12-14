import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:mass-element-nf",
  lean: { ref: "qou:QOU.MassTheory.Backing.MassElementNF.mass_element_nf" },
  title: "Normal form of the Hecke mass element",
  uses: ["conj:mass-endomorphism", "def:hecke-mass-element", "prop:descent-eigenspaces"],
  proofs: ["prf:mass-element-nf"],
  tags: [
    "mass",
    "hecke-algebra",
    "normal-form",
    "degree-filtration",
    "brane-tower",
    "photon-massless",
  ],
});
