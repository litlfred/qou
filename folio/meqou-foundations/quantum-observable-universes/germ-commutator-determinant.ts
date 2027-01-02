import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:germ-commutator-determinant",
  renamedFrom: ["conj:germ-commutator-q-curvature-conjecture"],
  lean: {
    ref: "qou:QOU.HeckeH3Model.germ_commutator_determinant",
    validation: "leanok",
  },
  title: "When two observations at a point disagree",
  uses: ["prop:germ-commutator-q-curvature", "def:probe-increment", "rem:two-observer-parallelogram", "rem:observation-photon-probe"],
  proofs: ["prf:germ-commutator-determinant"],
  tags: ["observation", "q-connection", "curvature", "fermion", "hecke-algebra"],
  authorNotes: [
    { kind: "refined-framing", date: "2027-01-01", body: "Restated from conj:germ-commutator-q-curvature-conjecture (bean qou-a0bs). Independence of the two directions does not force a non-zero commutator: sigma_1^2 and sigma_2 sigma_1^2 sigma_2 are independent and commute for every q. Lean: CommutingBraidPairs.probe_commutator and probes_commute_iff (item 1, in the algebra, given the two-dimensional representation), jucysMurphy_commute and jucysMurphy_independent_of_hom (item 2), QOU.HeckeH3Model.probes_commute_iff_dependent (item 3, in the left regular representation). germ_commutator_determinant holds all three items in that representation, which is faithful; there item 2 needs only h != 0. Item 3 keeps the old conjecture for electromagnetic observation." },
    { kind: "status", date: "2026-12-31", body: "Constructive Stage-T2 proof over [CommRing R] (`QOU.Foundations.Vol0ReebFourierGermCurvatureAndFibreGrowthClosureBridge.fermionic_germ_curvature_class_of_independent_probes`, `specht_probe_commutator_exact`, `specht_braid_relation`, `specht_symmetric_iff_h_zero`, `hecke_commuting_braid_collapse`) unconditionally discharges `GermCommutatorQCurvatureClass` on H_3(R, q) whenever h^2 (a1 b2 - a2 b1) != 0 and q != 1; extension to arbitrary non-Hecke probe embeddings remains open." },
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.GermCommutatorQCurvatureClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `germ_commutator_reverse_ne_zero`." },
  
  ],
});
