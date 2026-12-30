import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-indexed-convolution-grid",
  title: "Proof: the Markov trace and the interface coupling sit at depth 0",
  uses: [
    "prop:knot-indexed-convolution-grid",
    "meqou-geometry-and-mass:def:hq-bi-filtration",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-foundations:thm:markov-trace-ring-level",
    "prop:full-pole-structure-mass-trace",
  ],
  cites: ["jones1987"],
});
