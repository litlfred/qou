import { proof } from "../../schema/builders";

export default proof({
  label: "prf:commutator-second-order",
  of: "lem:commutator-second-order",
  title: "A commutator of meetings departs from the identity in second order",
  uses: ["lem:commutator-second-order"],
  lean: { ref: "qou:QOU.BondCommutator.commutator_sub_one" },
});
