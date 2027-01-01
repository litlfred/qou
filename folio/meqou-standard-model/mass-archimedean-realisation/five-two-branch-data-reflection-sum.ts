import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:five-two-branch-data-reflection-sum",
  title:
    "Branch data of the $5_2$ cubic, and the reflection sum over its three roots",
  tags: ["five-two", "dilogarithm", "reflection", "branch-data", "saddle"],
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoComplexPentagon.branch_data_and_reflection_sum",
    validation: "leanok",
  },
  uses: ["meqou-geometry-and-mass:prop:five-two-cubic-branch-reflection", "meqou-geometry-and-mass:lem:rogers-dilogarithm-reflection"],
  cites: ["garoufalidis-gu-marino2023peacock"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"[sum rule for the $5_2$ saddle values](#prop:fivetwo-saddle-sum-rule); that rule is proved elsewhere from the complex five-term identity\" (link to the appendix proposition)." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"and the instantiation is not formalised here.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"The formalisation proves only that such integers exist, not their values, and takes the equivalence of the cubic with $y^2 = (1-y)^3$ from a separate algebraic lemma.\"" },
  ],
});
