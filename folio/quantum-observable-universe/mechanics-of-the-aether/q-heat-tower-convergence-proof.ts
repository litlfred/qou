import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-heat-tower-convergence",
  of: "prop:q-heat-tower-convergence",
  title: "Proof that the $q$-heat series converges",
  lean: { ref: "qou:QOU.Core.HeckeTowerRates.heat_series_every_item" },
  uses: ["prop:q-heat-tower-convergence"],
});
