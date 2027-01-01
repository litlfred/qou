import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:gauge-action-groupoid",
  label: "rem:sm-lagrangian-selection-rules",
  title: "The action functional as selection rule",
  tags: ["appendix", "standard-model", "selection-rules", "conservation-laws", "2-group"],
  uses: [
    "meqou-foundations:def:gauge-action-groupoid",
    "meqou-standard-model:def:coulomb-charge",
    "meqou-foundations:rem:self-dual-2group",
    "meqou-foundations:def:categorical-action",
  ],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): `QOU/StandardModel/WritheMarkovInvariance.lean` proves `writhe_conj` (conjugation preserves the writhe) alongside `writhe_stabilize` (the vertical stabilisation move shifts the writhe by ±1)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , which is the structural seed of the truncation picture in [the Standard-Model truncation conjecture](#conj:sm-gauge-truncation): morphisms of large action are suppressed at observable scales" },
  ],
});
