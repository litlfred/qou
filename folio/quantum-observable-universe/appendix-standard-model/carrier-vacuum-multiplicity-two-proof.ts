import { proof } from "../../schema/builders";

export default proof({
  label: "prf:carrier-vacuum-multiplicity-two",
  of: "prop:carrier-vacuum-multiplicity-two",
  title: "Proof of morphisms from the unit to the product of the Jones Wenzl objects of sizes one three five and seven are in bijection with pairs of scalars at generic q",
  lean: { ref: "qou:QOU.StandardModel.ElectroweakVacuumCount.carrier_matching" },
  uses: ["prop:carrier-vacuum-multiplicity-two"],
});
