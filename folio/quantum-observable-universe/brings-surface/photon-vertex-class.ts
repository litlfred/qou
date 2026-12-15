import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-vertex-class",
  title: "The five neutral vertex words are one braid class, but the vertex written in a photon is not a conjugation gauge",
  lean: { ref: "qou:QOU.StandardModel.PhotonClass.photon_not_isConj_mirror" },
  uses: ["def:photon", "prop:photon-gauge-blind-readout"],
  cites: ["kassel2008"],
  tags: ["photon", "hecke-algebra", "braid-group", "conjugation", "vertex"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner ruling 2026-12-15, card tap *\"Whole γ, vertex as a result\"* (issue #14688). Lean `QOU.StandardModel.PhotonClass`: `vertex_isConj_commutator` (item 1, with `PhotonVertexConjugacyGauge.vertex_isConj_flip`, `vertex_isConj_mirror`, `vertex_isConj_rotate`), `rho_quad0`, `rho_quad1`, `rho_braid`, `det_photon_sub_det_mirror`, `photon_not_isConj_mirror` (item 2); traces from `PhotonGaugeBlindReadout.trace_photon_vertex_gauge`.",
      see: "https://github.com/litlfred/qou/issues/14688",
    },
  ],
  proofs: ["prf:photon-vertex-class"],
});
