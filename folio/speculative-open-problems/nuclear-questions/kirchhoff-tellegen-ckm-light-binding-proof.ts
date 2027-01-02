import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kirchhoff-tellegen-ckm-light-binding",
  renamedFrom: ["meqou-standard-model:prf:kirchhoff-tellegen-ckm-light-binding"],
  of: "prop:kirchhoff-tellegen-ckm-light-binding",
  title: "Proof of the Kirchhoff--Tellegen port-determinant light-binding proposition",
  uses: [
    "prop:kirchhoff-tellegen-ckm-light-binding",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.KirchhoffTellegenLightBinding.kirchhoff_tellegen_light_binding_items",
    validation: "not_checked",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Machine-checked in `QOU/Nuclear/KirchhoffTellegenLightBinding.lean` (`0` `sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]` only): Item 1 via `twoQ_sub_two_mul_eq_sq`, `two_lt_twoQ`, `chiNn_pos_and_lt_one`, `deltaChiNn_eq_neg_sq_div`, `det_dineutronLaplacianMat`, and `gershgorin_fcc_deg12_pos_def_of_twoQ_lt`; Item 2 via `deuteronGyrator_transpose`, `deuteronGyrator_zero_work`, `det_one_add_deuteronGyrator`, `one_lt_det_deuteronGyrator`, and `det_deuteronLaplacianGyratorMat`; Item 3 via `det_one_add_openChainP3Gyrator`, `openChainP3_submultiplicative_deficit`, `det_openChainP3LaplacianGyrator_sub_sq`, `det_closedTriangleK3LaplacianGyratorMat`, `quadrature_cheek_k3_excess`, `three_body_residual_sign_dichotomy`, and `det_one_add_tetrahedralK4Gyrator`; Item 4 via `kirchhoff_tellegen_conditional_light_signs`.",
    },
  ],
});
