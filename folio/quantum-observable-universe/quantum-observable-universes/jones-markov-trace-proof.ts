import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-markov-trace",
  of: "thm:jones-markov-trace",
  title: "Proof of existence, uniqueness and the block weights of the Markov trace",
  uses: ["prop:quantum-schur-weyl-duality", "thm:jones-markov-trace", "thm:markov-trace-ring-level", "prop:r-matrix-braiding-structure", "prop:hoefsmit-seminormal-form", "prop:hecke-separable-quantum-integers"],
  cites: ["jones1987", "jimbo1986"],
  lean: { ref: "qou:QOU.SchurWeyl.JonesMarkovCommRing.jones_markov_trace_commRing" },
});
