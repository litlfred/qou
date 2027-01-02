import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:clock-huygens",
  of: "prop:clock-huygens",
  title: "Proof of Huygens' principle for the clock",
  uses: [
    "prop:clock-huygens",
    "def:categorical-time",
    "prop:categorical-time-calculus",
    "def:super-time",
    "prop:super-time-meeting",
  ],
  lean: {
    ref: "qou:QOU.QuantumGroup.ClockHuygens.clock_huygens",
    validation: "leanok",
  },
});
