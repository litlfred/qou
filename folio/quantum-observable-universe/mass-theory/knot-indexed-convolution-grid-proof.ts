import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-indexed-convolution-grid",
  title: "Proof sketch (the claim is a conjecture until formalised): the Markov trace, the Hoefsmit pairing and the interface coupling sit at depth 0",
  uses: [
    "conj:knot-indexed-convolution-grid",
    "def:hq-bi-filtration",
    "thm:jones-markov-trace",
    "prop:hoefsmit-seminormal-form",
  ],
  cites: ["jones1987", "hoefsmit1974", "mathas1999"],
});
