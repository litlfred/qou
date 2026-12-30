import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-vertex-sl2",
  title: "On the two-dimensional Hecke block the photon vertex lies in SL2",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.photon_vertex_sl2_every_item" },
  uses: ["def:photon"],
  cites: ["iwahori1964", "kassel2008"],
  tags: ["photon", "hecke-algebra", "sl2", "vertex", "golden-ratio"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Transcendental.MassTheory.photon_vertex_sl2_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21302." },
    {
      kind: "status",
      date: "2026-11-28",
      body: "(Superseded 2026-12-28.) Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Lean: `QOU.QBeta.PhotonVertexEigenphase.det_vertex`, `trace_vertex` (proved earlier, not previously in the paper) and `QOU.TransferMatrixLie.vertex_trace_classification`, `vertex_trace_le`, `h_lt_one_iff` (sorry-free). The statement that an elliptic element of SL2(R) is exp of an element of sl2(R), and that an element of trace below -2 is not, is standard Lie theory and is not formalised.",
    },
  ],
});
