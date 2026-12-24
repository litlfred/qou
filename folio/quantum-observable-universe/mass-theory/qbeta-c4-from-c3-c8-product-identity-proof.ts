import { proof } from "../../schema/builders";

export default proof({
  sketch: true,
  label: "prf:qbeta-c4-from-c3-c8-product-identity",
  title: "The product identity $c_3 \\cdot c_4 = c_8$ (conditional on conj:qbeta-c-k-closed-forms)",
  uses: [
    "conj:qbeta-c4-from-c3-c8-product-identity",
    "prop:qbeta-c8-c10-silver-rationals",
    "conj:qbeta-c-k-closed-forms",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Sketch (bean qou-skf0 review, 2026-12-18): the argument is conditional on conj:qbeta-c-k-closed-forms and becomes a proof when that conjecture is proved." },
  ],
});
