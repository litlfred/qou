import { proof } from "../../schema/builders";

export default proof({
  of: "prop:first-step-causal-glide-and-spiroid-opening",
  label: "prf:first-step-causal-glide-and-spiroid-opening",
  lean: {
    ref: "qou:QOU.Core.CausalGlideAndSpiroidOpening.universal_first_step_causal_glide_and_spiroid_opening",
    validation: "leanok",
  },
  uses: [
    "prop:first-step-causal-glide-and-spiroid-opening",
    "prop:aether-parameter-formal-group",
    "def:quantum-planck-constant",
  ],
});
