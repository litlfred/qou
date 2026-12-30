import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-laplace-obstruction",
  of: "prop:categorical-laplace-obstruction",
  title: "Proof of the obstruction",
  lean: { ref: "qou:QOU.Core.LaplaceProductObstruction.laplace_obstruction_every_item" },
  uses: ["prop:categorical-laplace-obstruction"],
});
