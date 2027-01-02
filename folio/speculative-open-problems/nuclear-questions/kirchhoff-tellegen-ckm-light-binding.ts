import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kirchhoff-tellegen-ckm-light-binding",
  renamedFrom: ["meqou-standard-model:prop:kirchhoff-tellegen-ckm-light-binding"],
  lean: {
    ref: "qou:QOU.Nuclear.KirchhoffTellegenLightBinding.kirchhoff_tellegen_light_binding_items",
    validation: "not_checked",
  },
  title:
    "Kirchhoff--Tellegen port determinants for $A \\in \\{2, 3, 4\\}$: dineutron unbinding, deuteron gyrator boost, $P_3$ versus $K_3$ three-body residual dichotomy, and FCC Gershgorin positivity",
  cites: [
    "foster1924",
    "weyl1923",
    "cautis-kamnitzer-morrison2014",
  ],
  computation: {
    engine: "python",
    script:
      "computations/probes/kirchhoff_tellegen_ckm_light_binding_probe.py",
    witness:
      "computations/probes/kirchhoff-tellegen-ckm-light-binding-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:kirchhoff-tellegen-ckm-light-binding"],
  tags: [
    "kirchhoff-networks",
    "tellegen-gyrator",
    "dineutron",
    "deuteron",
    "triton",
    "three-body-force",
    "nuclear-binding",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Standing rule 3: item 4 (light-binding signs conditional on conj:kirchhoff-tellegen-port-reduction-hypothesis), whose Lean class encodes a simplified reduction that does not match the conjecture, moves with the q0 evaluation and the comparison with experiment to rem:kirchhoff-tellegen-light-binding-signs. lean.ref is the new bundle kirchhoff_tellegen_light_binding_items for items 1-3." },
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the q0-window theorems queued on 2026-12-07 are retired to fsh-guts (retired-lean/q0-windows-2026-12-11); the evaluation at the input q_0 stays in prose with no Lean." },
    { kind: "note", date: "2026-12-07", body: "Owner card 2026-12-07 (q0 window): item 1's Gershgorin bound is now stated for every q with q + q^{-1} < 48/23 (Lean gershgorin_fcc_deg12_pos_def_of_twoQ_lt, symbolic in q); the chi_nn enclosure on 1109978/10^6 <= q <= 1109979/10^6 is now the paragraph 'Evaluation at the input q_0', with no Lean. chiNn_proton_bracket and gershgorin_fcc_deg12_pos_def are no longer cited by the block and are queued for the Recycle Bin with the other q0-only theorems. The non-vacuity witness ratPortReductionModel now uses q = 11/10 instead of a q0 enclosure value." },
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Proved over `[CommRing R]` and strict ordered fields `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/KirchhoffTellegenLightBinding.lean`: `chiNn_pos_and_lt_one`, `dineutron_binding_neg`, `deuteronGyrator_zero_work`, `det_one_add_deuteronGyrator`, `one_lt_det_deuteronGyrator`, `det_one_add_openChainP3Gyrator`, `openChainP3_submultiplicative_deficit`, `det_one_add_closedTriangleK3Coupling`, `quadrature_cheek_k3_excess`, `three_body_residual_sign_dichotomy`, `det_one_add_tetrahedralK4Gyrator`, `kirchhoff_tellegen_conditional_light_signs`, `det_openChainP3LaplacianGyrator_sub_sq`, `det_closedTriangleK3LaplacianGyratorMat`, and `gershgorin_fcc_deg12_pos_def_of_twoQ_lt`. Certified at 85 dps (`0` float64) in `computations/probes/kirchhoff-tellegen-ckm-light-binding-probe.witness.json`.",
    },
  ],
});
