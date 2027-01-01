import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:color-tube-extensive-channel-and-spectral-pair-weight",
  lean: {
    ref: "qou:QOU.Nuclear.ColorTubeExtensiveChannelAndSpectralPairWeight.colorTube_extensive_and_spectralPairWeight_package",
    validation: "leanok",
  },
  title:
    "Two-endpoint pivotal spectral pair weight $q\\mathcal{M}_1(q^{-1})$, $\\Lambda_{\\mathrm{FCC}}$ tetrahedral--octahedral Hodge-$2$ and Euler void identities, four-hinge polar triangulation, and flavor-blind $Q_{\\beta^-}$ invariance",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:prop:spectral-loop-current-scale-bridge",
    "conj:inter-nucleon-channel-color-tube",
    "meqou-foundations:prop:sl3-web-port-budget-and-polylog-moment",
  ],
  cites: [
    "woronowicz1987",
    "eckmann1944",
    "horak-jost2013",
    "turaev-viro1992",
    "balsam2010",
  ],
  proofs: ["prf:color-tube-extensive-channel-and-spectral-pair-weight"],
  tags: [
    "nuclear-binding",
    "color-tube",
    "spectral-measure",
    "pivotal-framing",
    "simplicial-hodge",
    "turaev-viro",
    "beta-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved at Stage T2 (`pre-transcription-audit.py --check` -> Stage `T2`, `0` violations: `0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports, `0` `[Field]` binders, `0` `field_simp`, `0` `classical`, `0` `Matrix`/`ModuleCat`) in `QOU/Nuclear/ColorTubeExtensiveChannelAndSpectralPairWeight.lean` (`pivotalMarkovEndpointRatio_cleared`, `pivotalFramedModeWeight`, `pivotal_spectral_series_eq_q_mul_casimir`, `TwoEndpointPivotalClosedLoopUnit`, `twoEndpointPivotalClosedLoopUnit_iff_cleared`, `pivotal_bridge_discharges_linearSpectralMeasure`, `fcc_bipartite_delaunay_face_balance`, `polyhedral_euler_void_identity`, `octahedra_empty_of_card_le_five`, `octahedron_polar_equator_four_edges`, `InterNucleonColorTubeExtensiveChannel`, `octahedralCellTerm_of_colorTube`, `colorTube_vanishes_le_five`, `colorTube_extensive_bounds`, `colorTube_flavorBlind_preserves_isobaric_qbeta`, and `colorTube_extensive_and_spectralPairWeight_package`). Companion 85-dps witness: `computations/probes/color-tube-extensive-channel-binding-mass.witness.json` (bean `qou-ac3b`, addressing `qou-0c19` and `qou-h1e0`).",
    },
  ],
});
