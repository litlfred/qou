import { proof } from "../../schema/builders";

export default proof({
  label: "prf:charge-from-strand-labels",
  of: "prop:charge-from-strand-labels",
  title: "Proof that the electric charge is read from the strand labels",
  uses: ["prop:charge-from-strand-labels"],
  lean: { ref: "qou:QOU.StandardModel.ChargeFromStrandLabels.nucleon_reading" },
});
