import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-mirror-stokes",
  of: "prop:fivetwo-mirror-stokes",
  title: "Proof: At $q = 0$ the mirror image of $5_2$ changes the signs of the Stokes constants and does not exchange them",
  uses: ["prop:fivetwo-mirror-stokes", "prop:fivetwo-stokes-unimodular"],
  lean: { ref: "qou:QCalculus.FiveTwoStokesQSeries.fiveTwo_mirror_stokes" },
});
