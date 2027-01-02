import { example } from "../../schema/builders";

export default example({
  lean: { ref: "qou:QOU.AppendixSurreals.birthday_strata_every_item" },
  label: "ex:birthday-grading-aether",
  renamedFrom: ["ex:birthday-grading-substrate"],
  title:
    "Birthday of the aether deformation parameters $c_q$, $\\hbar_q$, $d_H(q)$ at $q = 1 + \\varepsilon$",
  interprets: "meqou-foundations:def:surreal-birthday-grading",
  tags: [
    "surreal-numbers",
    "birthday",
    "substrate",
    "infinitesimal",
  ],
  uses: [
    "meqou-foundations:def:surreal-birthday-grading",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elyb. Lean: QOU/Transcendental/Observations/SurrealBirthdayStrata.lean and QOU/Observations/SurrealBirthdayOmega.lean, for Conway's surreal numbers. The earlier text said that ε/(1+ε) and d_H(1+ε) are born on day ω, that birthdays of products are bounded by the natural sum, and that the coefficients of birthday at most ω form a sub-category. These statements are false." },
  ],
});
