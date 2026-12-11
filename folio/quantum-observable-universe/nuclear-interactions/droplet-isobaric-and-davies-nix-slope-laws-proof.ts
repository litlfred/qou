import { proof } from "../../schema/builders";

export default proof({
  label: "prf:droplet-isobaric-and-davies-nix-slope-laws",
  of: "thm:droplet-isobaric-and-davies-nix-slope-laws",
  title:
    "Radical-free cube-root witness elimination, cubic sum-of-squares Davies--Nix deficit factorization, and Rayleigh--Ritz quadrupole sign decomposition",
  uses: [
    "thm:droplet-isobaric-and-davies-nix-slope-laws",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.DropletIsobaricAndSlopeLaws.droplet_isobaric_and_davies_nix_slope_stage_t2_bundle",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked item-by-item at Stage T2 in `QOU/Nuclear/DropletIsobaricAndSlopeLaws.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`): Item 1 via `alpha_step_neutron_excess_invariant`, `wignerCasimirCleared4_eq_sq_add_two_abs_and_alpha_invariant`, `droplet_effective_symmetry_stiffens_with_A`, `fccDropletRatioCleared4_mul_q`, `cube_root_witness_prod_strict_mono`, and `droplet_alpha_step_denominator_grows`; Item 2 via `davies_nix_coulomb_preserves_bulk_order_xi`, `daviesNixDoubleFoldPolyCleared8_deficit_factored`, `daviesNixDoubleFoldPolyCleared8_strict_softening`, and `coulomb_pair_alpha_step_and_pb_to_u_diff`; Item 3 via `prolateRelaxation_cleared_nonneg`, `deformation_sign_trap_and_unscreened_resolution`, `mid_shell_arch_concavity_and_qalpha_lowering`, and `fcc_octahedral_alpha_slope_lowers_qalpha_preserving_he4`; Item 4 via `droplet_isobaric_and_davies_nix_slope_stage_t2_bundle`.",
    },
  ],
});
