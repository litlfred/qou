import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-lie-closure-trace-kernel",
  title: "The Lie closure of the photon directions is the kernel of the canonical trace",
  lean: { ref: "qou:QOU.StandardModel.PhotonLieClosure.photon_trace_kernel_every_item" },
  uses: ["def:photon", "prop:photon-lie-closure"],
  cites: ["iwahori1964", "geckpfeiffer2000"],
  tags: ["photon", "hecke-algebra", "lie-bracket", "tangent-space", "trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.PhotonLieClosure.photon_trace_kernel_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21237." },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Owner card 2026-12-14 (\"All six, including Lean closure\", issue #14247, item 6). Replaces the exact sympy computation over Q(q) (`computations/probes/photon_lie_closure_probe.py`) by a Lean proof over any commutative ring. Lean namespace `QOU.StandardModel.PhotonLieClosure` (in `QOU/StandardModel/HeckeH3Model.lean`, kept in that tracked module for the pre-transcription ratchet): `D_from_W`, `gW_bracket_closed`, `gW_le_of_bracket_closed`, `gW_basis_independent`, `elem_mem_gW_iff`, `one_not_mem_gW`, in the regular model `QOU.HeckeH3Model`. Sorry-free, lean-direct exit 0, axioms propext, Classical.choice, Quot.sound.",
    },
  ],
});
