import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-series-recursion",
  renamedFrom: ["meqou-annexes:prf:fivetwo-series-recursion"],
  of: "prop:fivetwo-series-recursion",
  title: "Proof: The third-order recursion of the $5_2$ series, for every integer index",
  uses: ["prop:fivetwo-series-recursion"],
  lean: { ref: "qou:QOU.QBeta.FiveTwoWSeries.series_every_item" },
});
