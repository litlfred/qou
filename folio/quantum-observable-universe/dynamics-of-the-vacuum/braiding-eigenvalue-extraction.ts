import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Moved to Dynamics of the Vacuum (owner \"go. implement\" 2026-12-18). The statement assumes a two-dimensional End(V ⊗ V) as a hypothesis, so it never used SU(2) emergence; the uses edge now names the fundamental object and the aether deformation parameter. Whether the qou braiding meets the hypothesis stays in conj:braiding-eigenvalue-extraction-conjecture in the QOU chapter." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:braiding-eigenvalue-extraction",
  title:
    "Extraction of $q$ from the braiding eigenvalues",
  cites: ["kassel1995", "woronowicz1988"],
  tags: [
    "braiding",
    "eigenvalue",
    "substrate-parameter",
    "hecke-algebra",
    "categorical",
  ],
  proofs: ["prf:braiding-eigenvalue-extraction"],
  lean: { ref: "qou:QOU.BraidingHecke.braiding_hecke_extraction",
    validation: "not_checked",
  },
  uses: ["def:fundamental-object", "def:aether-parameter"],
});
