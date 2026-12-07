import { definition } from "../../schema/builders";

export default definition({
  label: "def:reeb-thermal-circle",
  defines: ["reeb-thermal-circle"],
  title: "Thermal circle of the Reeb grading",
  lean: { ref: "qou:QOU.Core.ReebStepReadings.thermalStep", validation: "not_checked" },
  uses: ["def:categorical-reeb-derivation", "def:quantum-gauge-group"],
  tags: ["reeb", "wick-rotation", "kms", "modular-automorphism", "grading"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-03",
      body:
        "Split of the two Reeb readings requested by the owner (2026-12-03): Wick-rotated time is " +
        "the thermal circle, kept apart from the charge circle (def:reeb-charge-circle). Both are " +
        "steps of the one weight grading; they differ in the unit u. Downstream pointer edits " +
        "wait for the owner to read these two definitions.",
    },
  ],
});
