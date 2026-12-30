import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:electroweak-unitarity-triangle-and-weinberg-rg",
  lean: {
    ref: "qou:QOU.StandardModel.ElectroweakTriangleAndWeinbergRG.electroweak_triangle_and_weinberg_rg_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre $3 \\times 3$ skew-Cayley CKM unitarity, correlated $(\\mathcal{F}t, \\tau_n)$ coupling cancellation, and projective two-coupling Georgi--Quinn--Weinberg running",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "prop:meson-octet-decomposition",
    "def:constituent-magnetic-moment",
    "prop:magnetic-axial-joint-closure",
  ],
  cites: [
    "kobayashi-maskawa1973",
    "georgi-quinn-weinberg1974",
    "marciano-sirlin2006",
    "hardy-towner2020",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/electroweak_unitarity_triangle_probe.py",
    witness:
      "computations/standard_model/electroweak-unitarity-triangle.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:electroweak-unitarity-triangle-and-weinberg-rg"],
  tags: [
    "ckm-unitarity",
    "cayley-transform",
    "weinberg-angle",
    "renormalization-group",
    "beta-decay",
    "electroweak",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`, `outside boundary: 0`) in `QOU/StandardModel/ElectroweakTriangleAndWeinbergRG.lean` (`three_gen_cayley_first_row_unitarity`, `three_gen_cayley_full_orthogonality_and_det`, `three_gen_cayley_adjacent_cascade_and_two_gen_limit`, `three_gen_cayley_homogeneous_unitarity`, `correlated_ft_tau_n_coupling_cancellation`, `correlated_tau_n_simultaneous_update_decomposition`, `gqw_beta_diff_generation_independent`, `gqw_projective_two_coupling_identity`, `gqw_routeA_routeB_and_triangle_invariant`, `gqw_minimal_sm_desert_undershoot`, `electroweakTriangleAndWeinbergRG_consequences`, `electroweakTriangleAndWeinbergRG_consistent`, and bundled package `electroweak_triangle_and_weinberg_rg_package`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/standard_model/electroweak-unitarity-triangle.witness.json` for Wave-4 Phase 1A bean `qou-w4e2` (`RT-02` & `RT-03`).",
    },
  ],
});
