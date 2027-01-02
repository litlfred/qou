import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:q-from-epsilon",
  label: "rem:q-from-epsilon-rationale",
  title:
    "Primitivity of $\\varepsilon$ and the $q-1 \\leftrightarrow \\varepsilon$ convention",
  uses: [
    "meqou-foundations:def:q-from-epsilon",
    "meqou-foundations:def:frobenius-hopf-aether",
    "meqou-foundations:def:classical-limit-obstruction",
  ],
  tags: [
    "substrate-parameter",
    "surreal",
    "categorical-primitive",
    "q-expansion",
    "classical-limit",
  ],
});
