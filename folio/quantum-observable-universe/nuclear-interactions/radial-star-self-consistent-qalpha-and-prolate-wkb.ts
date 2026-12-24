import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
  lean: {
    ref: "qou:QOU.Nuclear.RadialStarSelfConsistentQAlphaAndProlateWkb.radial_star_qalpha_and_prolate_wkb_package",
  },
  title:
    "Self-consistent radial-star $Q_\\alpha^\\star$ step cancellation, Kramers pairing invariance, $\\Lambda_{\\mathrm{FCC}}$ inertia quadrupole, and Fr\\\"oman--Jensen prolate barrier thinning",
  uses: [
    "prop:seniority-alpha-preformation-and-qalpha-split",
    "thm:equatorial-polar-kinetic-and-simplicial-hodge",
    "conj:star-homogenized-one-cell-kinetic-binding",
  ],
  cites: [
    "gamow1928",
    "mayer1949",
    "nilsson1955",
    "rasmussen-segall1956",
    "froman1957",
  ],
  proofs: ["prf:radial-star-self-consistent-qalpha-and-prolate-wkb"],
  tags: [
    "alpha-decay",
    "q-value",
    "radial-star",
    "pairing",
    "quadrupole",
    "wkb",
    "prolate-deformation",
    "actinides",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Proved at Stage T2 (`pre-transcription-audit.py --check` stage `T2`, `0` `t3_hits`, `0` `t4_hits`, `0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`, `0` `ModuleCat`, `0` `classical`, `outside boundary: 0`) in `QOU/Nuclear/RadialStarSelfConsistentQAlphaAndProlateWkb.lean`: `unpairedNucleons_alpha_invariant`, `kramersSign_alpha_invariant`, `kramersPairing_const_alpha_cancel`, `kramersPairing_alpha_envelope_vs_beta_stagger`, `radialStarPoly4_two_step_cleared`, `pionSphereKinetic_alpha_slope_cleared`, `selfConsistentQAlpha_step_artifact_cancellation`, `selfConsistentQAlpha_five_channel_decomposition`, `radialStar_kinetic_stabilization_and_magic_hoop_kink`, `clusterInertia_quadrupole_identity`, `centralK4_quadrupole_zero`, `polarValencePair_prolate_pos`, `froman_jet2_solid_angle_excess_pos`, `froman_jet4_solid_angle_sos_pos`, `froman_prolate_shortens_halflife_and_unblocks_seniority`, `ProlateFccQuadrupoleWkbClass`, and `radial_star_qalpha_and_prolate_wkb_package`. Companion 85-dps witness: `computations/probes/radial-star-qalpha-and-prolate-wkb.witness.json` (bean `qou-ac5a`).",
    },
  ],
});
