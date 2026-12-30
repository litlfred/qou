import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ribbon-twist-jets-from-braiding",
  title: "The jets of the time operator from the braiding",
  interprets: "prop:full-twist-twists",
  tags: ["braid", "twist", "ribbon", "pre-transcription", "jets"],
  lean: {
    ref: "qou:QOU.PreTranscription.T0TwistJetOrders.mono_pair_commute",
    validation: "not_checked",
  },
  uses: ["prop:full-twist-twists"],
  authorNotes: [
    { kind: "note", date: "2026-12-12", body: "Owner direction 2026-12-12 (eightfold thread, relayed): when a physics law is derived, add a remark pushing it back to the braided monoidal structure, with every assertion Lean-proved. Scope (a); the sl2 spin statements are integer identities only (`sl2_defect_top`, `sl2_defect_bottom`); the exponential/Casimir reading is not Lean-proved here and is not asserted. PR 13853." },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «(`twist_unit`)» | «(`mono_eq_defect`)» | «(`mono_comm_tensorHom`)» | «(`mono_on_singlet`)» | «(`mono_pair_commute`)» | «(`full_twist_commutes_mono`)» | «(`T2Sl2DefectArithmetic.sl2_defect_top`, `sl2_defect_bottom`)»" },
  ],
});
