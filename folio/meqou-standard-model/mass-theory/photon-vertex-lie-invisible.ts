import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-vertex-lie-invisible",
  title: "The Lie algebra of the braid group on three strands cannot see the photon vertex",
  lean: { ref: "qou:HeckeTemperleyLieb.PhotonVertexAugmentation.photon_vertex_lie_invisible_every_item" },
  uses: ["def:photon", "prop:photon-augmentation-jet"],
  cites: [],
  tags: ["photon", "braid-group", "lower-central-series", "malcev", "lie-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: HeckeTemperleyLieb.PhotonVertexAugmentation.photon_vertex_lie_invisible_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21302." },
    {
      kind: "status",
      date: "2026-11-28",
      body: "(Superseded 2026-12-28.) Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Lean: `QOU.TransferMatrixLie.eq_of_braid_of_commutator_central`, `vertex_trivial_of_commutator_central` (sorry-free, any group). The passage to the augmentation filtration of the group ring uses the standard inclusion of the n-th lower central term in 1 + I^n, which is not formalised here.",
    },
  ],
});
