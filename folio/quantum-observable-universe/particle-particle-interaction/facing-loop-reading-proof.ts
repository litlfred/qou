import { proof } from "../../schema/builders";

export default proof({
  label: "prf:facing-loop-reading",
  of: "prop:facing-loop-reading",
  title: "One loop between two nucleons does not lower the reading",
  uses: ["prop:facing-loop-reading", "def:colourless-pair-reading"],
  lean: { ref: "qou:QOU.TwoParticleReading.one_loop" },
});
