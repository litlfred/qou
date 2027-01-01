import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-reeb-exists",
  renamedFrom: ["conj:categorical-reeb-exists"],
  lean: {
    ref: "qou:InvariantConnectionForm.exists_normalised_form",
    validation: "leanok",
  },
  title: "Existence of a normalised invariant one-form",
  uses: ["def:categorical-reeb"],
  proofs: ["prf:categorical-reeb-exists"],
  cites: ["woronowicz1989"],
  tags: ["existence", "reeb", "derivation", "maurer-cartan"],
  authorNotes: [
    { kind: "refined-framing", date: "2027-01-01", body: "Restated from conj:categorical-reeb-exists (bean qou-n2un). The conjecture asked wt_{!=0} o d = iota_xi dTheta for every universe. On SU(2) the right side is zero (ex:reeb-su2) and the left side is not, and the trivial universe A = R has no Theta with Theta(xi) = 1. Lean: InvariantConnectionForm.contract_invariantForm, exists_normalised_form, not_exists_normalised_of_zero. The split-calculus declarations named in the older notes only say that the pair (1, (1, 0)) multiplies to 1." },
    { kind: "status", date: "2026-12-31", body: "Constructive Stage-T2 proof over [CommRing R] (`QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.split_calculus_reeb_exists`, `gradedEuler_leibniz`, `split_calculus_contact_projections`) discharges `CategoricalReebExistsClass` on every Z-graded split differential calculus (including O_q(SU(2)) and Bring's coordinate ring); choosing a canonical split calculus from bare (W0, W1) remains open." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.CategoricalReebExistsClass`, `0` global instances, `fake_retirements = 0`) paired with `categorical_reeb_exists_unique`." },
  
  ],
});
