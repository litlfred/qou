import { proof } from "../../schema/builders";

export default proof({
  label: "prf:clausen-unit-circle-pentagon",
  renamedFrom: ["prf:cl2-pentagon-unit-circle"],
  proves: "prop:clausen-unit-circle-pentagon",
  lean: { ref: "qou:QOU.Archimedean.Cl2PentagonUnitCircle.cl2_pentagon_every_item" },
});
