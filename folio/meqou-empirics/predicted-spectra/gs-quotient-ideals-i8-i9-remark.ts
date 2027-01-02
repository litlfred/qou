import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gs-quotient-ideals-i8-i9-remark",
  title: "Normal-form reduction under the Gröbner–Shirshov quotient ideals $I_8$ and $I_9$",
  interprets: "meqou-standard-model:def:gs-quotient-ideals-I8-I9",
  tags: ["groebner-shirshov", "quotient-ideal"],
  uses: [
    "meqou-standard-model:def:gs-quotient-ideals-I8-I9",
    "meqou-standard-model:prop:shell-closure-normal-form",
  ],
});
