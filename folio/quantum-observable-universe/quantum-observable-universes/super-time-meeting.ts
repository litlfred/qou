import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:super-time-meeting",
  title: "The generator of a meeting is an anticommutator of Dirac symbols",
  lean: {
    ref: "qou:QOU.QuantumGroup.SuperTime.super_time_meeting",
    validation: "not_checked",
  },
  uses: [
    "def:super-time",
    "prop:super-time-square",
  ],
  proofs: ["prf:super-time-meeting"],
  tags: ["time", "dirac", "twist", "casimir", "braiding"],
});
