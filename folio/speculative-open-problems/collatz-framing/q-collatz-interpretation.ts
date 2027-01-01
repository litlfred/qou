import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-collatz-interpretation",
  title: "Cyclotomic polynomial ratios $[2]_q^k / [p]_q$ versus orbit dynamics",
  interprets: "conj:q-collatz",
  uses: [
    "conj:q-collatz",
    "rem:collatz-contact-boundary",
    "meqou-foundations:prop:q-affine-syracuse-lift",
  ],
  cites: ["collatz1937", "lagarias2010"],
  tags: ["collatz", "q-integer", "polynomials"],
});
