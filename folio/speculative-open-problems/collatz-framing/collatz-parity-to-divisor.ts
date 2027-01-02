import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-parity-to-divisor",
  title: "Parity at $q = -1$, odd-step outputs, and real-$q$ polynomial margins",
  interprets: "meqou-foundations:thm:q-affine-convergence",
  uses: [
    "meqou-foundations:thm:q-affine-convergence",
    "rem:collatz-contact-boundary",
    "meqou-foundations:def:skein-two-q-adic-valuation",
    "meqou-foundations:prop:q-affine-syracuse-lift",
  ],
  tags: ["collatz", "kummer", "contact-order"],
});
