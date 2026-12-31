import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-reeb-unique",
  lean: {
    ref: "qou:QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.split_calculus_reeb_unique_given_torus_speed",
    validation: "leanok",
  },
  title: "Uniqueness of the categorical Reeb derivation",
  uses: ["conj:categorical-reeb-exists"],
  tracking: ["qou-n2un"],
  tags: ["uniqueness", "reeb", "derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Constructive Stage-T2 proof over [CommRing R] (`QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.split_calculus_reeb_unique_given_torus_speed`, `split_calculus_reeb_unique_given_mc_form`, `split_calculus_reeb_gauge_rigidity`) discharges `CategoricalReebUniqueClass` on every Z-graded split differential calculus; uniqueness of the split calculus from bare (W0, W1) remains open." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalReebUniqueClass`, `0` global instances, `fake_retirements = 0`) paired with `categorical_reeb_exists_unique`." },
  ],
});
