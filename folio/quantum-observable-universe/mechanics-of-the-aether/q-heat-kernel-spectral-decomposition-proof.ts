import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-heat-kernel-spectral-decomposition",
  of: "prop:q-heat-kernel-spectral-decomposition",
  title: "Proof of the spectral decomposition",
  lean: { ref: "qou:QOU.Core.HeckeTowerRates.HeckeBlocks.hecke_heat_every_item" },
  uses: ["prop:q-heat-kernel-spectral-decomposition"],
});
