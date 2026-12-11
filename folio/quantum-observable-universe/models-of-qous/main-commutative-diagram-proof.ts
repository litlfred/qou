import { proof } from "../../schema/builders";

export default proof({
  label: "prf:main-commutative-diagram",
  title: "Proof of Main Commutative Diagram",
  uses: [
    "prop:main-commutative-diagram",
    "rem:schrodinger-jet-coaction",
    "prop:variational-equations",
    "def:frobenius-pairing",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([GR substrate geometry](#rem:gr-aether-geometry))" },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration `QOU.Core.Propositions.main_commutative_diagram` takes commutativity as the field `commutes` of its input structure over opaque maps, and the sibling `QOU.diagram_commutes` derives the square over $\\mathbb{Z}[q, q^{-1}]$ from three edge equations that are themselves fields of its input; in both, the edges enter as hypotheses, as they do in the statement." },
  ],
  lean: { ref: "qou:QOU.Core.Propositions.main_commutative_diagram",
    validation: "not_checked",
  },
});
