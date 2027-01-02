import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:surreal-birthday-grading",
  label: "rem:birthday-grading-remark",
  title: "Birthdays as sign-sequence lengths, and properties of the grading",
  uses: ["meqou-foundations:def:surreal-birthday-grading"],
  lean: { ref: "qou:QOU.AppendixSurreals.birthday_strata_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elyb. Lean: QOU/Transcendental/Observations/SurrealBirthdayStrata.lean and QOU/Observations/SurrealBirthdayOmega.lean, for Conway's surreal numbers. The earlier text said that ε/(1+ε) and d_H(1+ε) are born on day ω, that birthdays of products are bounded by the natural sum, and that the coefficients of birthday at most ω form a sub-category. These statements are false." },
  ],
});
