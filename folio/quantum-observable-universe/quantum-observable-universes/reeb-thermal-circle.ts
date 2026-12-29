import { definition } from "../../schema/builders";

export default definition({
  label: "def:reeb-thermal-circle",
  defines: ["reeb-thermal-circle"],
  title: "Thermal circle of the Reeb grading",
  lean: { ref: "qou:QOU.Core.ReebStepReadings.thermalStep", validation: "not_checked" },
  uses: ["def:categorical-reeb-derivation", "def:quantum-gauge-group", "prop:haar-modular-automorphism-pivotal", "def:categorical-time"],
  tags: ["reeb", "wick-rotation", "kms", "modular-automorphism", "grading"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-03",
      body:
        "(The charge circle named here is def:reeb-time-loop since 2026-12-28.) Split of the two Reeb readings requested by the owner (2026-12-03): Wick-rotated time is " +
        "the thermal circle, kept apart from the charge circle (def:reeb-charge-circle). Both are " +
        "steps of the one weight grading; they differ in the unit u. Downstream pointer edits " +
        "wait for the owner to read these two definitions.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «(`QOU.Core.ReebStepReadings.thermalStep_not_periodic`).»" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \" ([next definition](#def:reeb-charge-circle))\" (forward link; def:reeb-charge-circle, next in reading order, links back.)" },
    {
      kind: "refined-framing",
      date: "2026-12-27",
      body:
        "Grading made explicit: half the sum of the left and right torus weights. The modular automorphism fixes beta and gamma, which the right weight alone would not (owner card 2026-12-27, 'Proofs and the correction'). Lean, without a basis: " +
        "MathlibExt.CorepresentationDirection (steps_cancel_iff) and " +
        "QOU.Core.ReebStepReadings.thermalStep_chargeStep_comm_of_preserves (steps of two gradings commute). " +
        "Note: docs/audits/2026-12-27-second-index-gaps.md, section 4.",
    },
  ],
});
