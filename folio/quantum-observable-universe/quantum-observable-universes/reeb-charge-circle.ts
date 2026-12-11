import { definition } from "../../schema/builders";

export default definition({
  label: "def:reeb-charge-circle",
  defines: ["reeb-charge-circle"],
  title: "Charge circle of the Reeb grading",
  lean: { ref: "qou:QOU.Core.ReebStepReadings.chargeStep", validation: "not_checked" },
  uses: ["def:categorical-reeb-derivation", "def:reeb-thermal-circle"],
  tags: ["reeb", "u1-action", "charge", "grading"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-03",
      body:
        "The identification of this circle with the electromagnetic U(1), and its length (where a " +
        "coupling would come from), are not derived. They are labelled readings.",
    },
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): Lean declarations: `QOU.Core.ReebStepReadings.zpow_eq_one_of_step_periodic` (periodicity on a charged element forces finite order) and `QOU.Core.ReebStepReadings.step_comm` (charge steps and the thermal step commute)." },
  ],
});
