import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-nucleon-reading-order",
  of: "cor:two-nucleon-reading-order",
  title: "The bond reads below side by side, its mirror above",
  uses: ["cor:two-nucleon-reading-order", "prop:two-nucleon-readings"],
  lean: { ref: "qou:QOU.TwoParticleReading.nucleon_order" },
});
