import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ew-carrier-vacuum-multiplicity-two",
  of: "prop:ew-carrier-vacuum-multiplicity-two",
  title: "Proof that the carrier object has two vacuum morphisms",
  uses: ["prop:ew-carrier-vacuum-multiplicity-two"],
  lean: { ref: "qou:QOU.StandardModel.ElectroweakVacuumCount.carrier_matching" },
});
