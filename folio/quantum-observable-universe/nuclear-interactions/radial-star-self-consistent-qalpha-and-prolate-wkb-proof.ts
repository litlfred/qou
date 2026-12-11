import { proof } from "../../schema/builders";

export default proof({
  label: "prf:radial-star-self-consistent-qalpha-and-prolate-wkb",
  of: "thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
  title:
    "Modulo-$2$ $\\alpha$-line parity reduction, cleared radial-star polynomial telescoping, inertia trace elimination, and quartic sum-of-squares Jensen decomposition",
  uses: [
    "thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb.radial_star_qalpha_and_prolate_wkb_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked item-by-item at Stage T2 in `QOU/Nuclear/RadialStarSelfConsistentQAlphaAndProlateWkb.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`, standard axioms `[propext, Classical.choice, Quot.sound]`, `outside boundary: 0`): Item 1 via `unpairedNucleons_alpha_invariant`, `kramersSign_alpha_invariant`, `kramersPairing_const_alpha_cancel`, and `kramersPairing_alpha_envelope_vs_beta_stagger`; Item 2 via `radialStarPoly4_two_step_cleared`, `pionSphereKinetic_alpha_slope_cleared`, `selfConsistentQAlpha_step_artifact_cancellation`, `selfConsistentQAlpha_five_channel_decomposition`, and `radialStar_kinetic_stabilization_and_magic_hoop_kink`; Item 3 via `clusterInertia_quadrupole_identity`, `centralK4_quadrupole_zero`, and `polarValencePair_prolate_pos`; Item 4 via `froman_jet2_solid_angle_excess_pos`, `froman_jet4_solid_angle_sos_pos`, and `froman_prolate_shortens_halflife_and_unblocks_seniority`.",
    },
  ],
});
