import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration emergence_to_quantum_flat returns the isomorphism with $\\mathrm{INN}(G_q)$ from fields of the context class EmergenceToQuantumFlatContext, so it assumes the conclusion; the Baez–Lauda and Baez–Schreiber constructions are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:emergence-to-quantum-flat",
  lean: { ref: "qou:QOU.Core.emergence_to_quantum_flat",
    validation: "not_checked",
  },
  title: "From Tannakian emergence to 2-group quantum flatness",
  tags: ["tannaka-krein", "2-group", "instanton"],
  uses: ["rem:self-dual-2group", "def:quantum-flatness"],
  cites: ["baez2004", "baez-schreiber2007"],
  proofs: ["prf:emergence-to-quantum-flat"],
});
