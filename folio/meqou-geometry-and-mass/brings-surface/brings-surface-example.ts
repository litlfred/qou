import { example } from "../../schema/builders";

export default example({
  label: "ex:brings-surface-concrete",
  title: "Bring's surface as a concrete genus-4 curve",
  interprets: "meqou-foundations:def:brings-surface",
  uses: ["meqou-foundations:def:brings-surface", "def:archimedean-condition", "thm:descartes", "rem:brings-is-qou-passage"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([the $\\chi_{\\mathrm{eu}}(M_0) = -6$ chain](#ex:chi-minus-six-derivation))" },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain, fix round 2 (vol3): the paragraph that called Bring's surface the terminal genus-4 object on the strength of its automorphism group, and said this establishes the Descartes theorem, is replaced. The group-order argument is not a proof; the example now points to item 1 of thm:descartes and says that terminality (item 2) is conditional on rem:brings-is-qou-passage and the lifting hypothesis." },
  ],
  tags: ["brings-surface", "genus-4", "example"],
});
