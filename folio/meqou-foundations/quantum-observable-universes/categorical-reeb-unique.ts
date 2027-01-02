import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-reeb-unique",
  renamedFrom: ["conj:categorical-reeb-unique"],
  lean: {
    ref: "qou:InvariantConnectionForm.normalised_unique_iff",
    validation: "leanok",
  },
  title: "When the normalised one-form is unique",
  uses: ["prop:categorical-reeb-exists", "def:categorical-reeb"],
  proofs: ["prf:categorical-reeb-unique"],
  tags: ["uniqueness", "reeb", "derivation"],
  authorNotes: [
    { kind: "refined-framing", date: "2027-01-01", body: "Restated from conj:categorical-reeb-unique (bean qou-n2un). Uniqueness fails as it was conjectured: on SU(2) both omega_3 and omega_3 + omega_1 are left-invariant and normalised. Lean: InvariantConnectionForm.normalised_unique_iff. The weight argument for SU(2) is in the proof text, not in Lean." },
    { kind: "status", date: "2026-12-31", body: "Constructive Stage-T2 proof over [CommRing R] (`QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.split_calculus_reeb_unique_given_torus_speed`, `split_calculus_reeb_unique_given_mc_form`, `split_calculus_reeb_gauge_rigidity`) discharges `CategoricalReebUniqueClass` on every Z-graded split differential calculus; uniqueness of the split calculus from bare (W0, W1) remains open." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalReebUniqueClass`, `0` global instances, `fake_retirements = 0`) paired with `categorical_reeb_exists_unique`." },
  
  ],
});
