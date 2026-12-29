import { remark } from "../../schema/builders";

export default remark({
  lean: { ref: "qou:QOU.AppendixSurreals.birthday_strata_every_item" },
  label: "rem:birthday-grading-archimedean",
  title: "Birthday grading as a depth gauge and the rings of coefficients that replace it",
  interprets: "def:birthday-grading",
  tags: [
    "surreal-numbers",
    "birthday",
    "archimedean",
    "grading",
    "filtration",
  ],
  uses: [
    "def:birthday-grading",
    "rem:birthday-grading-remark",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elyb. Lean: QOU/Transcendental/Observations/SurrealBirthdayStrata.lean and QOU/Observations/SurrealBirthdayOmega.lean, for Conway's surreal numbers. The earlier text said that ε/(1+ε) and d_H(1+ε) are born on day ω, that birthdays of products are bounded by the natural sum, and that the coefficients of birthday at most ω form a sub-category. These statements are false." },
    { kind: "note", date: "2026-11-20", body: "(Superseded 2026-12-29.) Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The relaxed axioms ([infinitesimal Frobenius](#conj:infinitesimal-frobenius)) allow corrections of the form $\\mathrm{id} + O(\\varepsilon)$. These corrections live at birthday $\\leq \\omega$ but are distinguished from the classical $\\mathrm{id}$ by having a non-zero standard part for the $\\varepsilon$-coefficient." },
  ],
});
