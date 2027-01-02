import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:clock-huygens",
  title: "Huygens' principle for the clock, and the $q$-spiral",
  defines: ["clock-q-spiral"],
  lean: {
    ref: "qou:QOU.QuantumGroup.ClockHuygens.clock_huygens",
    validation: "leanok",
  },
  uses: [
    "def:categorical-time",
    "prop:categorical-time-calculus",
    "def:super-time",
    "prop:super-time-meeting",
  ],
  proofs: ["prf:clock-huygens"],
  cites: ["huygens1690", "joyal1993"],
  tags: ["time", "twist", "braiding", "wavefront", "huygens", "q-spiral"],
});
