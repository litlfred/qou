import { remark } from "../../schema/builders";

export default remark({
  label: "rem:three-level-trace-ratio-scope",
  title: "Trace ratios across quark, nucleon and nuclear levels: the identities and the missing inputs",
  lean: { ref: "qou:QOU.EightfoldWay.WilsonAreaLawMultiLevelRatioAndTauGrading.three_level_character_ratio_telescopes" },
  uses: ["rem:lepton-word-gauge-ledger", "meqou-standard-model:def:borromean-baryon"],
  tags: ["standard-model", "markov-trace", "borromean", "lepton", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 8). Covers Sections 2 and 3 of WilsonAreaLawMultiLevelRatioAndTauGrading. TauWordK5VsK7SelectionPremise has no declared instance. Sorry-free." },
  ],
});
