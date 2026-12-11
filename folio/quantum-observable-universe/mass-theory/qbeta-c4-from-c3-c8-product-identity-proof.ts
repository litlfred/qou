import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qbeta-c4-from-c3-c8-conditional-derivation",
  renamedFrom: ["prf:qbeta-c4-from-c3-c8-product-identity"],
  title: "The product identity $c_3 \\cdot c_4 = c_8$ follows from the closed forms",
  interprets: "conj:qbeta-c4-from-c3-c8-product-identity",
  uses: [
    "conj:qbeta-c4-from-c3-c8-product-identity",
    "prop:qbeta-c8-c10-silver-rationals",
    "conj:qbeta-c-k-closed-forms",
  ],
});
