import { definition } from "../../schema/builders";

export default definition({
  label: "def:filtered-dynamical-slice",
  defines: ["filtered-dynamical-slice"],
  title: "Filtered dynamical slice",
  tags: ["observation", "counting-ring", "causal-prefix", "dynamical-slice"],
  lean: {
    ref: "qou:QOU.Core.ObserverCoendColimit.FilteredDynamicalSlice",
    validation: "leanok",
  },
  uses: [
    "def:aether-parameter",
    "thm:ontological-transcription-counting-ring",
    "def:quantum-planck-constant",
    "def:categorical-point",
    "def:observation",
  ],
});
