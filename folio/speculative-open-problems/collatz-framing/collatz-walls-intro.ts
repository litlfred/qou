import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:collatz-walls-intro",
  title: "Valuation-descent refutation, backward-tree Eisenstein norms, and the classical Steiner band",
  uses: [
    "conj:q-collatz",
    "def:collatz-contact-boundary",
    "quantum-observable-universe:def:two-q-adic-valuation",
  ],
  tags: ["collatz", "valuation-descent", "eisenstein-integers", "steiner-cycles", "rung-1a"],
});
