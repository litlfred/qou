import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-vertex-cubic-and-trace-signs",
  title: "The cubic relation of the photon vertex and the signs of its power traces",
  lean: { ref: "qou:QOU.Confinement.photonVertex_trace_pow_nonneg_iff",
    validation: "not_checked",
  },
  uses: ["def:photon", "def:electron-knot", "prop:photon-vertex-sl2", "prop:photon-vertex-cube-commutator"],
  cites: ["jones1987", "kassel2008"],
  proofs: ["prf:photon-vertex-cubic-and-trace-signs"],
  tags: ["photon", "hecke-algebra", "vertex", "cayley-hamilton", "chebyshev", "trace", "ordered-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Confinement Lean module with no block (bean qou-luez, epic qou-qm2d). Module: lean/QOU/Confinement/PhotonVertexSiteRule.lean (with PhotonVertexCubic.lean and ElectronHalfTwistDressing.lean), no sorry and no axiom. The Lean letters σ₁, σ₂ and tlE₁, tlE₂ are σ₀, σ₁ and E₀, E₁ here; qi is q⁻¹ with hypothesis q * qi = 1. Part 1 is QOU.Confinement.photonVertex_cubic (with photonVertex_eq, photonVertex_det, photonVertex_trace). Part 2 is photonVertex_trace_pow_add_two, photonVertex_trace_pow_eq_chebTrace and chebTrace_neg_one_add_one … _six. Part 3 is photonVertex_trace_pow_nonneg_iff (lean.ref), over [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] with hypothesis 6 * (q - qi)^2 < 1. Part 4 is QOU.Confinement.electron_dressed_trace (with electronRho_eq). W2 and W3 of the triage merged into one block." },
  ],
});
