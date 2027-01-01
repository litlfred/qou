import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:type-b-muon-equipartition-discharge",
  lean: {
    ref: "qou:QOU.StandardModel.TypeBMuonEquipartitionDischarge.type_b_muon_equipartition_discharge_package",
    validation: "leanok",
  },
  title:
    "Two-dimensional $(2,1)$ Type-B reflection defect trace, pure-$(2,1)$ $H_3(R,q)$ Borromean Markov factorization, $\\mathbb{Z}/3\\mathbb{Z}$ color-singlet valence equipartition, and first-order jet pole-order-two and Koide propagation",
  uses: [
    "thm:muon-n5-connector-and-frechet",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
  ],
  cites: [
    "martin-saleur1994",
    "ariki1996",
    "hoefsmit1974",
    "wenzl1988",
    "koide1983prd",
    "jantzen2003",
    "kassel1995",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/probes/muon_type_b_discharge_verify.py",
    witness: "computations/probes/muon-type-b-discharge-verify.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:type-b-muon-equipartition-discharge"],
  tags: [
    "type-b-hecke",
    "blob-algebra",
    "borromean",
    "muon-mass",
    "color-singlet",
    "koide-relation",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at strict Stage T2 over `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`/`LinearMap`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`) in `QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean` (`typeBReflectionDefectTrace`, `typeB_defect_equals_balanced_skein`, `color_singlet_equipartition_forces_third_shift`, `typeBSpinorT0_properties`, `cleared_blob_orthogonal_projections`, `H3NF.algebra_laws`, `H3NF.rho21_hom`, `H3NF.borromeanCore_pure_21_and_wedderburn`, `trM4_typeB_factored_through_defect_and_chi21`, `borromean_color_singlet_equipartition_cleared`, `typeBHiggsPoleSplitClass_of_equipartition`, `equipartition_discharges_negative_muon_shift`, `homogeneous_hbar_inv_ratio_cancels`, `euler_jet_promotes_simple_pole_to_double_pole`, `koide_cleared_quadratic_and_jet_propagation`, `typeB_equipartition_discharge_nonvacuous_rat`, and bundled `type_b_muon_equipartition_discharge_package`). Certified at 85 decimal places (`0` float64, `|ppm_err| < 0.002`) in `computations/probes/muon-type-b-discharge-verify.witness.json` for bean `qou-w5l6`.",
    },
  ],
});
