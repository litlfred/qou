import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-reeb-exists",
  lean: {
    ref: "qou:QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.split_calculus_reeb_exists",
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
    { kind: "status", date: "2026-12-31", body: "Constructive Stage-T2 proof over [CommRing R] (`QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.split_calculus_reeb_exists`, `gradedEuler_leibniz`, `split_calculus_contact_projections`) discharges `CategoricalReebExistsClass` on every Z-graded split differential calculus (including O_q(SU(2)) and Bring's coordinate ring); choosing a canonical split calculus from bare (W0, W1) remains open." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalReebExistsClass`, `0` global instances, `fake_retirements = 0`) paired with `categorical_reeb_exists_unique`." },
  ],
});
