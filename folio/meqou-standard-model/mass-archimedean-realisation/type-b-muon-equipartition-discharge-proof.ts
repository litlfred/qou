import { proof } from "../../schema/builders";

export default proof({
  label: "prf:type-b-muon-equipartition-discharge",
  of: "thm:type-b-muon-equipartition-discharge",
  title:
    "Proof of the two-dimensional $(2,1)$ Type-B reflection defect trace, pure-$(2,1)$ $H_3(R,q)$ Borromean Markov factorization, $\\mathbb{Z}/3\\mathbb{Z}$ color-singlet equipartition, and first-order jet pole-order-two and Koide propagation",
  uses: [
    "thm:type-b-muon-equipartition-discharge",
    "thm:muon-n5-connector-and-frechet",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.TypeBMuonEquipartitionDischarge.type_b_muon_equipartition_discharge_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` in `QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean` (`0` `sorry`, `0` `Matrix`, `0` `ModuleCat`/`LinearMap`, `0` `[Field]`, standard axioms only): Item 1 via `typeBSpinorT0_properties`, `typeB_defect_equals_balanced_skein`, and `color_singlet_equipartition_forces_third_shift`; Item 2 via `H3NF.borromeanCoreV3_sub_one_eq`, `H3NF.rho21_hom`, `H3NF.chi21_formula`, and `H3NF.borromeanCore_pure_21_and_wedderburn`; Item 3 via `trM4_typeB_factored_through_defect_and_chi21` and `borromean_color_singlet_equipartition_cleared`; Item 4 via `homogeneous_hbar_inv_ratio_cancels`, `euler_jet_promotes_simple_pole_to_double_pole`, and `koide_cleared_quadratic_and_jet_propagation`.",
    },
  ],
});
