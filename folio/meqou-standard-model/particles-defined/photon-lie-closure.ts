import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-lie-closure",
  title: "The photon directions are not closed under bracket, and a bracket can return to them",
  lean: { ref: "qou:QOU.PhotonDiscussionChecks.photon_lie_closure_every_item" },
  uses: ["def:photon"],
  cites: ["iwahori1964", "kassel2008"],
  tags: ["photon", "hecke-algebra", "lie-bracket", "tangent-space"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.PhotonDiscussionChecks.photon_lie_closure_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21223." },
    { kind: "status", date: "2026-12-14", body: "Issue #14247 item 6: the Lie-closure paragraph (rank 5, 1 not in it, formerly an exact sympy computation over Q(q)) moved to prop:photon-lie-closure-trace-kernel, now proved in Lean over any commutative ring (namespace `QOU.StandardModel.PhotonLieClosure` in `HeckeH3Model.lean`)." },
    {
      kind: "status",
      date: "2026-12-03",
      body: "Owner card 2026-12-03 (\"All three\", proposal docs/proposals/2026-12-03-exposition-rework-formal-groups-pilot-wave.md, move 2). Lean: `QOU.PhotonDiscussionChecks.bracket_lands_in_W`, `model_s1_sub_s0_ne_zero` (sorry-free, lean-direct exit 0). The dimension statement (closure of dimension 5, not containing 1) is an exact sympy computation over Q(q) (`computations/probes/photon_lie_closure_probe.py`) and is not in Lean.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): QOU.HeckeH3Model.commutator_not_mem_F1" },
  ],
});
