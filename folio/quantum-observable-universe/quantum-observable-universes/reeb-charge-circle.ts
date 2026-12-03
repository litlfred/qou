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
  ],
});
