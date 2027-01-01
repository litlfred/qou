import { definition } from "../../schema/builders";

export default definition({
  label: "def:reeb-time-loop",
  defines: ["reeb-time-loop"],
  title: "Time loop of the Reeb grading",
  lean: { ref: "qou:QOU.Core.ReebStepReadings.chargeStep", validation: "not_checked" },
  uses: ["def:categorical-reeb-derivation", "def:reeb-thermal-circle", "def:categorical-time"],
  tags: ["reeb", "u1-action", "time-loop", "grading"],
  authorNotes: [
    {
      kind: "refined-framing",
      date: "2026-12-28",
      body:
        "Renamed from the charge circle (label def:reeb-charge-circle until this date). Owner, 06:16Z, verbatim: " +
        "\"yes loop is trnascription shadow of time\"; owner card 05:43Z, option verbatim \"Leave charge open for now\". " +
        "The mathematics is unchanged. The older notes below use the old names.",
    },
    {
      kind: "caveat",
      date: "2026-12-03",
      body:
        "The identification of this circle with the electromagnetic U(1), and its length (where a " +
        "coupling would come from), are not derived. They are labelled readings.",
    },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Lean declarations: `QOU.Core.ReebStepReadings.zpow_eq_one_of_step_periodic` (periodicity on a charged element forces finite order) and `QOU.Core.ReebStepReadings.step_comm` (charge steps and the thermal step commute)." },
    {
      kind: "refined-framing",
      date: "2026-12-27",
      body:
        "Grading made explicit: the right torus weight alone. The left weight is the second grading that the relation paragraph asked for (owner card 2026-12-27, 'Proofs and the correction'). Lean, without a basis: " +
        "MathlibExt.CorepresentationDirection (steps_cancel_iff) and " +
        "QOU.Core.ReebStepReadings.thermalStep_chargeStep_comm_of_preserves (steps of two gradings commute). " +
        "Note: docs/audits/2026-12-27-second-index-gaps.md, section 4.",
    },
  ],
});
