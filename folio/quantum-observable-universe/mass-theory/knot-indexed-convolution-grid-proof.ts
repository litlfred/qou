import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-indexed-convolution-grid",
  title: "Proof: the Markov trace, the interface coupling and the Hoefsmit pairing sit at depth 0",
  uses: [
    "prop:knot-indexed-convolution-grid",
    "def:hq-bi-filtration",
    "thm:jones-markov-trace",
    "prop:full-pole-structure-mass-trace",
    "prop:hoefsmit-seminormal-form",
  ],
  cites: ["jones1987", "hoefsmit1974"],
});
