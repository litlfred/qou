import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-nucleon-readings",
  of: "prop:two-nucleon-readings",
  title: "The colour readings of two nucleons",
  uses: ["prop:two-nucleon-readings", "def:colourless-pair-reading"],
  lean: { ref: "qou:QOU.TwoParticleReading.nucleon_readings" },
});
