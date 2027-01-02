import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-gauge-blind-readout",
  title: "Trace readouts of a photon do not see its conjugation gauge",
  lean: { ref: "qou:QOU.StandardModel.PhotonGaugeBlindReadout.photon_gauge_blind" },
  uses: ["def:photon", "meqou-foundations:prop:hecke-relations-from-braiding", "prop:photon-response-determines-q"],
  cites: ["kassel2008"],
  tags: ["photon", "hecke-algebra", "trace", "conjugation", "tangent-space"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.PhotonGaugeBlindReadout.photon_gauge_blind. Axioms propext, Classical.choice, Quot.sound at most. Issue #21145." },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Owner card 2026-12-14 (\"All six, including Lean closure\", issue #14247, item 3). Lean module `QOU.StandardModel.PhotonGaugeBlindReadout`: `delta_conj_photon`, `trace_s0_eq_s1`, `trace_vertex_gauge`, `trace_photon_swap`, `trace_photon_vertex_gauge`; with `QOU.StandardModel.PhotonVertexConjugacyGauge` (conjugacy of the four vertices) and `QOU.HeckeH3Model.mirror_not_mem_W` (the mirror vertex is not in W). Sorry-free, lean-direct exit 0, axioms propext and Quot.sound.",
    },
  ],
});
