import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:two-nucleon-reading-order",
  title: "The bond reads below side by side, its mirror above",
  lean: { ref: "qou:QOU.TwoParticleReading.nucleon_order" },
  uses: ["prop:two-nucleon-readings"],
  proofs: ["prf:two-nucleon-reading-order"],
  tags: ["nucleon-bond", "reading", "handedness"],
});
