import { proof } from "../../schema/builders";

export default proof({
  label: "prf:reeb-root-neutral-sector-gauge",
  of: "prop:reeb-root-neutral-sector-gauge",
  title: "Proof of on a graded algebra the charge step at a primitive root fixes exactly the weights divisible by its order, and every primitive root of the same order fixes the same elements",
  lean: { ref: "qou:QOU.StandardModel.ReebRootNeutralSectorGauge.chargeStep_fixed_gauge" },
  uses: ["prop:reeb-root-neutral-sector-gauge"],
});
