import { remark } from "../../schema/builders";

export default remark({
  label: "rem:vertex-localisation-model-scope",
  renamedFrom: ["meqou-foundations:rem:vertex-localisation-model-scope"],
  title: "A model for vertices on the exceptional divisor",
  interprets: "conj:vertex-is-exceptional-divisor",
  lean: { ref: "qou:QOU.EightfoldWay.ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.refutes_base_shift_and_unrestricted_noninjective_completeness" },
  uses: ["conj:vertex-is-exceptional-divisor"],
  cites: ["hartshorne-1977"],
  tags: ["vertex-operator", "exceptional-divisor", "hecke-algebra", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 11). Section 2 of ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog (qou-qb7u). The divisor paragraph is exceptionalDivisor_self_intersection_and_blowdown. Sorry-free; CommRing." },
  ],
});
