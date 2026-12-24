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
    { kind: "note", date: "2026-12-11", body: "The proof follows the Lean declaration `QOU.main_commutative_diagram_square`, which derives the membership of the left-bottom image in the selected solution space from hypotheses 1 and 2. The variational paragraph explains where the two equations come from; the derivation itself uses only the two hypotheses." },
  ],
  lean: { ref: "qou:QOU.main_commutative_diagram_square",
    validation: "not_checked",
  },
});
