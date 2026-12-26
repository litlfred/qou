import { proof } from "../../schema/builders";

export default proof({
  label: "prf:iota-odd-block-functionals",
  of: "prop:iota-odd-block-functionals",
  title: "Proof of the block weights one, zero and minus one are exactly the three-strand Hecke functionals that are odd under the involution sending a letter to minus its inverse",
  lean: { ref: "qou:QOU.AlphaEM.IotaOdd.trace_iota_hook" },
  uses: ["prop:iota-odd-block-functionals"],
});
