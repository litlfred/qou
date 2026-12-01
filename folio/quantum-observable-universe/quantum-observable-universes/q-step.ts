import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-step",
  defines: ["q-step", "symmetric-q-integer"],
  title: "The $q$-Steps",
  tags: ["deformation", "planck", "convention"],
  lean: { ref: "qou:QOU.Core.QStep.stepTwo",
    validation: "leanok",
  },
  uses: ["def:aether-parameter"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-30",
      body:
        "Owner card U1 (2026-11-30): the step convention is named once here and every block that " +
        "uses a step cites which one. No value changes. Which step is canonical for the physics " +
        "is bean `qou-pa4q`; migrating the local Lean copies is the U2 tranche.",
    },
  ],
});
