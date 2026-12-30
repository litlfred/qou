import { proof } from "../../schema/builders";

export default proof({
  label: "prf:color-tube-extensive-channel-and-spectral-pair-weight",
  of: "thm:color-tube-extensive-channel-and-spectral-pair-weight",
  title:
    "Two-endpoint pivotal Markov clearing, closed-loop Rayleigh cancellation, bipartite face-incidence double counting, and isobaric mass-number cancellation",
  uses: [
    "thm:color-tube-extensive-channel-and-spectral-pair-weight",
    "meqou-foundations:prop:spectral-loop-current-scale-bridge",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.ColorTubeExtensiveChannelAndSpectralPairWeight.colorTube_extensive_and_spectralPairWeight_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Machine-checked item-by-item in `QOU/Nuclear/ColorTubeExtensiveChannelAndSpectralPairWeight.lean` (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, `0` `Matrix`/`ModuleCat`, standard axioms `[propext, Classical.choice, Quot.sound]` only): Item 1 via `pivotalMarkovEndpointRatio_cleared` and `pivotal_spectral_series_eq_q_mul_casimir`; Item 2 via `twoEndpointPivotalClosedLoopUnit_iff_cleared` and `pivotal_bridge_discharges_linearSpectralMeasure`; Item 3 via `fcc_bipartite_delaunay_face_balance`, `polyhedral_euler_void_identity`, and `octahedron_polar_equator_four_edges`; Item 4 via `octahedra_empty_of_card_le_five`, `colorTube_vanishes_le_five`, `colorTube_extensive_bounds`, and `colorTube_flavorBlind_preserves_isobaric_qbeta`.",
    },
  ],
});
