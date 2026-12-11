import { remark } from "../../schema/builders";

export default remark({
  label: "rem:knot-indexed-convolution-grid-argument",
  renamedFrom: ["prf:knot-indexed-convolution-grid"],
  title: "Why the Markov trace, the Hoefsmit pairing and the interface coupling should sit at depth 0",
  interprets: "conj:knot-indexed-convolution-grid",
  uses: [
    "conj:knot-indexed-convolution-grid",
    "def:hq-bi-filtration",
    "thm:jones-markov-trace",
    "prop:hoefsmit-seminormal-form",
  ],
  cites: ["jones1987", "hoefsmit1974", "mathas1999"],
});
