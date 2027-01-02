import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-wedderburn-trace-normalisation",
  renamedFrom: ["prop:wedderburn-trace-identity"],
  title: "Wedderburn character expansion and trace normalisation $\\sum_\\lambda d_\\lambda y_\\lambda = 1$ for split $H_n(R, q)$",
  lean: {
    ref: "qou:QOU.SchurWeyl.MarkovWeights.wedderburn_trace_identity_ring",
    validation: "leanok",
  },
  uses: ["prop:hecke-semisimple-criterion", "thm:jones-markov-trace"],
  proofs: ["prf:hecke-wedderburn-trace-normalisation"],
  cites: ["wenzl1988", "jones1987"],
  tags: ["wedderburn", "markov-trace", "plancherel", "normalisation", "hecke-algebra"],
});
