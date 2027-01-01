import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-gauge-truncation-numerical-test",
  title: "Numerical conditions for the Standard-Model truncation",
  interprets: "conj:sm-gauge-truncation",
  lean: { ref: "qou:QOU.EightfoldWay.GaugeTruncationNoFreeParamAndExcitationGsWords.sm_truncation_carrier_nonvacuous_refutable_and_satisfiable" },
  uses: ["conj:sm-gauge-truncation", "meqou-foundations:prop:levi-grading-fermat-cubic", "meqou-foundations:thm:su2-emergence"],
  cites: ["geng-marshak1989", "tong2017"],
  tags: ["standard-model", "gauge-groups", "anomalies", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 1 of GaugeTruncationNoFreeParamAndExcitationGsWords. Sorry-free; CommRing." },
  ],
});
