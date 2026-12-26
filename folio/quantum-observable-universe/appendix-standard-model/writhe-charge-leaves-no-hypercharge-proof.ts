import { proof } from "../../schema/builders";

export default proof({
  label: "prf:writhe-charge-leaves-no-hypercharge",
  of: "prop:writhe-charge-leaves-no-hypercharge",
  title: "Proof that a writhe charge and a writhe isospin leave no room for a hypercharge",
  uses: ["prop:writhe-charge-leaves-no-hypercharge"],
  lean: { ref: "qou:QOU.StandardModel.NucleonWritheCharge.charge_not_writhe_on_nucleons" },
});
