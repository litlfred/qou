import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mixed-cable-recoupling-defect",
  of: "prop:mixed-cable-recoupling-defect",
  title: "Temperley–Lieb sandwich, the squared recoupling matrix, and the four transition weights",
  uses: ["prop:mixed-cable-recoupling-defect"],
  lean: {
    ref: "qou:QOU.StandardModel.N18Recoupling.mixed_cable_every_item",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Machine-checked item by item in `QOU/StandardModel/N18MixedCableRecouplingDefect.lean`.",
    },
  ],
});
