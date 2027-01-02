import { remark } from "../../schema/builders";

export default remark({
  label: "rem:standard-part-classical-limit",
  title: "The standard part of the Jackson derivative and of rational functions",
  tags: [
    "archimedean-bridge",
    "surreal-numbers",
    "standard-part",
    "classical-limit",
    "jackson-derivative",
    "archimedean",
  ],
  interprets: "meqou-foundations:def:surreal-standard-part-functor",
  uses: ["meqou-foundations:def:surreal-birthday-grading", "meqou-foundations:def:surreal-standard-part-functor", "rem:birthday-grading-remark"],
  lean: { ref: "qou:QOU.AppendixSurreals.difference_quotient_every_item" },
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elyb. Lean: QOU/Observations/SurrealDifferenceQuotient.lean, for every ordered field that contains the real numbers and an infinite element. The birthday of 4 + 2ε is in birthday_strata_every_item. The earlier text bounded the birthday of the Jackson derivative by ω + 1, and said that the standard part at q = 1 + ε recovers the values at q₀. Both statements were wrong." },
  ],
});
