import { proof } from "../../schema/builders";

export default proof({
  label: "prf:octet-mass-formula-second-order",
  of: "prop:octet-mass-formula-second-order",
  title: "Proof that the second-order octet formulas are vacuous",
  uses: ["prop:octet-mass-formula-second-order"],
  lean: { ref: "qou:QOU.Eightfold.GellMannOkuboSecondOrder.meson_octet_second_order_surjective" },
});
