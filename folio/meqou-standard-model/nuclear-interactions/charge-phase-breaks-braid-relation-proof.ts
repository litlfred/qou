import { proof } from "../../schema/builders";

export default proof({
  label: "prf:charge-phase-breaks-braid-relation",
  of: "prop:charge-phase-breaks-braid-relation",
  title: "Proof: A charge phase on the strands breaks the braid relation",
  uses: ["prop:charge-phase-breaks-braid-relation"],
  lean: { ref: "qou:QOU.QBeta.ChargePhaseYangBaxterObstruction.ybe_forces" },
});
