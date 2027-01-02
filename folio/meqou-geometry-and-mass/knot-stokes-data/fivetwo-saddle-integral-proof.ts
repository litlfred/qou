import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-saddle-integral",
  renamedFrom: ["meqou-annexes:prf:fivetwo-saddle-integral"],
  title: "Proof of the real integral for the three saddle values",
  lean: { ref: "qou:QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_integral_every_item" },
  uses: ["prop:fivetwo-saddle-integral"],
  cites: [],
});
