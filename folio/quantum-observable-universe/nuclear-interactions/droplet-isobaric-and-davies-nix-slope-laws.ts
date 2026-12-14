import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:droplet-isobaric-and-davies-nix-slope-laws",
  lean: {
    ref: "qou:QOU.Nuclear.DropletIsobaricAndSlopeLaws.droplet_isobaric_and_davies_nix_slope_stage_t2_bundle",
  },
  title:
    "Four-nucleon Wigner--Casimir invariance, Myers--\\'Swi\\k{a}tecki--Danielewicz droplet stiffening, Davies--Nix Yukawa-folded Maxwell $1/r$ sum-of-squares softening, and the actinide deformation sign-trap law",
  uses: [
    "thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
    "conj:prolate-fcc-quadrupole-wkb",
  ],
  cites: [
    "davies-nix1976",
    "myers-swiatecki1969",
    "danielewicz2003",
    "wigner1937",
    "bohr-wheeler1939",
  ],
  proofs: ["prf:droplet-isobaric-and-davies-nix-slope-laws"],
  tags: [
    "nuclear-binding",
    "alpha-decay",
    "q-value",
    "coulomb-energy",
    "droplet-model",
    "symmetry-energy",
    "quadrupole-deformation",
    "actinides",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 (`pre-transcription-audit.py --check` stage `T2`, `0` `t3_hits`, `0` `t4_hits`, `0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`) in `QOU/Nuclear/DropletIsobaricAndSlopeLaws.lean`: `alpha_step_neutron_excess_invariant`, `wignerCasimirCleared4_eq_sq_add_two_abs_and_alpha_invariant`, `droplet_effective_symmetry_stiffens_with_A`, `cube_root_witness_prod_strict_mono`, `droplet_alpha_step_denominator_grows`, `fccDropletRatioCleared4_mul_q`, `davies_nix_coulomb_preserves_bulk_order_xi`, `daviesNixDoubleFoldPolyCleared8_deficit_factored`, `daviesNixDoubleFoldPolyCleared8_strict_softening`, `coulomb_pair_alpha_step_and_pb_to_u_diff`, `prolateRelaxation_cleared_nonneg`, `deformation_sign_trap_and_unscreened_resolution`, `mid_shell_arch_concavity_and_qalpha_lowering`, `fcc_octahedral_alpha_slope_lowers_qalpha_preserving_he4`, `DropletIsobaricAndDaviesNixSlopeClass`, and `droplet_isobaric_and_davies_nix_slope_stage_t2_bundle`. Companion 85-dps witness: `computations/nuclear/davies-nix-droplet-qalpha-slope.witness.json` (bean `qou-w5n1`).",
    },
  ],
});
