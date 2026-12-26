import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-cable-average-readings",
  of: "prop:meson-cable-average-readings",
  title: "Proof of the cable and average readings",
  uses: ["prop:meson-cable-average-readings"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonCableAverageReadings.average_mem_two_eight" },
});
