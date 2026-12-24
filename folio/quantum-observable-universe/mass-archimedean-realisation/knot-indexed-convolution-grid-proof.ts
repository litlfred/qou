import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-indexed-convolution-grid",
  title: "Proof: the Markov trace and the interface coupling sit at depth 0",
  uses: [
    "prop:knot-indexed-convolution-grid",
    "def:hq-bi-filtration",
    "thm:jones-markov-trace",
    "thm:markov-trace-ring-level",
    "prop:full-pole-structure-mass-trace",
  ],
  cites: ["jones1987"],
});
