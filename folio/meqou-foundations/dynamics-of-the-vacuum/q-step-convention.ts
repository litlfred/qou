import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-step-convention",
  title: "The choice of q-step is a convention",
  interprets: "def:q-step",
  uses: [
    "def:q-step",
    "def:quantum-planck-constant",
    "def:information-speed-of-light",
  ],
  tags: ["q-step", "convention", "planck", "speed-of-light"],
  lean: { ref: "qou:QOU.Core.QStepFreedom.step_eq_normalisedStep" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-27",
      body:
        "Owner card 2026-12-27 16:58Z (bean qou-pa4q), option *Keep the mix, " +
        "name it*: c_q stays on the forward step and ħ_q on the backward step, " +
        "recorded as a convention. No number moves.",
    },
  ],
});
