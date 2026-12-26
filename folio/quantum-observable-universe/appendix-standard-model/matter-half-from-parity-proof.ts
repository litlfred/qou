import { proof } from "../../schema/builders";

export default proof({
  label: "prf:matter-half-from-parity",
  of: "prop:matter-half-from-parity",
  title: "Proof that matter is one half of the exterior algebra",
  uses: ["prop:matter-half-from-parity"],
  lean: { ref: "qou:QOU.StandardModel.MatterHalfFromParity.selfConjugateFree_blocks" },
});
