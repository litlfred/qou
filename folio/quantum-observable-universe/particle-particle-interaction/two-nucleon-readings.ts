import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-nucleon-readings",
  title: "The colour readings of two nucleons",
  lean: { ref: "qou:QOU.TwoParticleReading.nucleon_readings" },
  uses: ["def:colourless-pair-reading", "prop:bond-commutator-of-meetings"],
  proofs: ["prf:two-nucleon-readings"],
  tags: ["key-result", "nucleon-bond", "colour-singlet", "reading"],
});
