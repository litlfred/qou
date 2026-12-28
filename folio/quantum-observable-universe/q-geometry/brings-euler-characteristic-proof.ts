import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brings-euler-characteristic",
  title: "Proof of the Euler-characteristic computation",
  lean: { ref: "qou:QOU.BraidKnotOctonion.BringEuler.bring_euler_every_item" },
  uses: ["lem:brings-euler-characteristic"],
});
