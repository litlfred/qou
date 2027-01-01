import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-braid-inversion-markov-trace-law",
  title: "Braid inversion preserves normalised Markov traces with $(q, \\mu)$ exchanged for $(q^{-1}, \\mu^{-1})$",
  lean: {
    ref: "qou:QOU.IwahoriHecke.MarkovTraceSymmetries.normalised_qcpt_law",
    validation: "leanok",
  },
  uses: ["def:bar-involution"],
  proofs: ["prf:hecke-braid-inversion-markov-trace-law"],
  cites: ["jones1987", "kassel1995"],
  tags: ["discrete-symmetry", "markov-trace", "braid-inversion", "hecke-algebra"],
});
