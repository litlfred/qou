import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-reeb-exists",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalReebExistsClass",
    validation: "leanok",
  },
  title: "Existence of the categorical Reeb derivation",
  uses: ["def:categorical-reeb"],
  tracking: ["qou-n2un"],
  tags: ["existence", "reeb", "derivation"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/categorical-reeb-exists-0.svg", blockIndex: 0, hash: "01f437f5b6ef" },
  ],

  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalReebExistsClass`, `0` global instances, `fake_retirements = 0`) paired with `categorical_reeb_exists_unique`." },
  ],
});
