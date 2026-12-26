import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-integer-adjacent-product-identity",
  of: "prop:q-integer-adjacent-product-identity",
  title: "Proof of for balanced quantum integers, the product of two adjacent ones exceeds every other split of the same total by an explicit product",
  lean: { ref: "qou:QOU.StandardModel.F7AlphaBringSelbergNormalizationBridge.h_mul_qInt_eq" },
  uses: ["prop:q-integer-adjacent-product-identity"],
});
