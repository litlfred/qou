import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:deuteron-and-hall-post-three-body",
  renamedFrom: ["meqou-standard-model:prop:deuteron-and-hall-post-three-body"],
  lean: {
    ref: "qou:QOU.Nuclear.DeuteronAndHallPostThreeBody.deuteron_and_hall_post_three_body_package",
    validation: "leanok",
  },
  title:
    "Radical-free $G = \\mathrm{diag}(8, 1)$ coupled ${}^3S_1\\text{--}{}^3D_1$ tensor self-adjointness, dipole-regularized one-pion-exchange origin pole cancellation, discrete Reeb $q$-grid Sturm--Liouville symmetry, and Hall--Post $K_3$ three-body kinetic decomposition",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-standard-model:prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
    "meqou-standard-model:prop:jucys-murphy-four-row-wigner-cusp",
  ],
  cites: [
    "hall-post1967",
    "machleidt-holinde-elster1987",
    "ericson-weise1988",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/deuteron_triton_coupled_tensor_probe.py",
    witness: "computations/nuclear/deuteron-triton-coupled-tensor.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:deuteron-and-hall-post-three-body"],
  tags: [
    "deuteron",
    "triton",
    "tensor-force",
    "one-pion-exchange",
    "sturm-liouville",
    "hall-post",
    "few-body",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked at Stage T2 over arbitrary `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/DeuteronAndHallPostThreeBody.lean`: `tensor_s12_gram81_self_adjoint`, `tensor_s12_cayley_hamilton`, `tensor_s12_eigenmodes_and_orthogonality`, `deuteron_local_gram81_self_adjoint`, `gram81_d_state_density_bounds`, `quadrupoleIntegrandCleared160_zero_of_no_d_wave`, `dipole_ope_partial_fraction_cleared`, `dipole_y2_origin_four_order_pole_cancellation`, `dipole_y0_origin_pole_and_slope_cancellation`, `bare_compton_core_and_dipole_scale_relations`, `sturm_liouville_summation_by_parts`, `sturm_liouville_dirichlet_self_adjoint`, `sturm_liouville_dirichlet_nonneg`, `reeb_q_grid_step_conductance_cleared`, `naive_nonuniform_diff_asymmetry_defect`, `coupled_deuteron_grid_gram81_self_adjoint`, `hall_post_k3_kinetic_decomposition`, `hall_post_k3_3d_kinetic_decomposition`, `hall_post_jacobi_equivalence`, `hall_post_three_body_lower_bound_cleared`, `hall_post_su4_channel_split_lower_bound`, `triton_helion_mirror_coulomb_isolation`, and bundled package `deuteron_and_hall_post_three_body_package`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/nuclear/deuteron-triton-coupled-tensor.witness.json` for bean `qou-w4d5`.",
    },
  ],
});
