import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quark-hypercharge-from-determinant",
  of: "prop:quark-hypercharge-from-determinant",
  title: "Proof that the quark-doublet hypercharge follows from the determinant and one neutral lepton",
  uses: ["prop:quark-hypercharge-from-determinant"],
  lean: { ref: "qou:QOU.StandardModel.NucleonChargeFromStabiliser.hypercharges_of_stabiliser" },
});
