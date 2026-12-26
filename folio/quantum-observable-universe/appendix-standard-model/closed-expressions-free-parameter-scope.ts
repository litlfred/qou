import { remark } from "../../schema/builders";

export default remark({
  label: "rem:closed-expressions-free-parameter-scope",
  title: "What counting free parameters can and cannot show",
  lean: { ref: "qou:QOU.EightfoldWay.GaugeTruncationNoFreeParamAndExcitationGsWords.theta_channel_two_anchors_three_unknowns_underdetermined" },
  uses: ["prose:sm-open-problems"],
  tags: ["standard-model", "free-parameters", "identifiability", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 2 of GaugeTruncationNoFreeParamAndExcitationGsWords (qou-s16e). Sorry-free; CommRing." },
  ],
});
