import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:facing-loop-reading",
  title: "One loop between two nucleons does not lower the reading",
  lean: { ref: "qou:QOU.TwoParticleReading.one_loop" },
  uses: ["def:colourless-pair-reading"],
  proofs: ["prf:facing-loop-reading"],
  tags: ["reading", "loop", "framing"],
});
