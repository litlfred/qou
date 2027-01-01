import { proof } from "../../schema/builders";

export default proof({
  label: "prf:enstrophy-band-and-tail",
  of: "prop:enstrophy-band-and-tail",
  title: "Proof: The enstrophy of a finite mode system: a fixed band and a tail",
  uses: ["prop:enstrophy-band-and-tail"],
  lean: { ref: "qou:QOU.FluidDynamics.LowModeUniformity.enstrophy_band_and_tail" },
});
