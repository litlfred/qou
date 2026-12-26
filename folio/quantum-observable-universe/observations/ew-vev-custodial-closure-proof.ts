import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ew-vev-custodial-closure",
  of: "prop:ew-vev-custodial-closure",
  title: "Proof that the custodial closure gives the vev loop sign minus one and a unique fixed point",
  uses: ["prop:ew-vev-custodial-closure"],
  lean: { ref: "qou:QOU.StandardModel.ElectroweakVevCustodialClosure.ewCubic_minus_unique_root_global" },
});
