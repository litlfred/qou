import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-parity-to-divisor",
  title: "Parity at $q = -1$, odd-step outputs, and real-$q$ polynomial margins",
  interprets: "conj:q-collatz",
  uses: [
    "conj:q-collatz",
    "rem:collatz-contact-boundary",
    "meqou-annexes:def:two-q-adic-valuation",
    "meqou-annexes:prop:q-syracuse-lift",
  ],
  tags: ["collatz", "kummer", "contact-order"],
});
