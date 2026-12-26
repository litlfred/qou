import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-on-cube-roots-of-unity",
  of: "prop:frobenius-on-cube-roots-of-unity",
  title: "Proof of the p-th power map on cube roots of unity is the identity for p congruent to 1 mod 3 and swaps the primitive roots for p congruent to 2 mod 3",
  lean: { ref: "qou:QOU.StandardModel.CubeRootFrobeniusSwap.pow_eq_pow_mod_three" },
  uses: ["prop:frobenius-on-cube-roots-of-unity"],
});
