import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:collatz-walls-intro",
  title: "Valuation-descent refutation, backward-tree Eisenstein norms, and the classical Steiner band",
  uses: [
    "meqou-foundations:thm:q-affine-convergence",
    "def:collatz-contact-boundary",
    "meqou-foundations:def:skein-two-q-adic-valuation",
  ],
  tags: ["collatz", "valuation-descent", "eisenstein-integers", "steiner-cycles", "rung-1a"],
});
