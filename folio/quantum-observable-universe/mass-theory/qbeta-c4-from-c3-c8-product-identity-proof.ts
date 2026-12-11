import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qbeta-c4-from-c3-c8-product-identity",
  title: "Proof sketch (conditional on conj:qbeta-c-k-closed-forms): the product identity $c_3 \\cdot c_4 = c_8$",
  uses: [
    "conj:qbeta-c4-from-c3-c8-product-identity",
    "prop:qbeta-c8-c10-silver-rationals",
    "conj:qbeta-c-k-closed-forms",
  ],
});
