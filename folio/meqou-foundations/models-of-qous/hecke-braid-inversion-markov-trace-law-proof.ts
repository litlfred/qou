import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-braid-inversion-markov-trace-law",
  title: "Proof of prop:hecke-braid-inversion-markov-trace-law",
  proves: "prop:hecke-braid-inversion-markov-trace-law",
  uses: ["prop:hecke-braid-inversion-markov-trace-law"],
  cites: ["jones1987", "kassel1995"],
  lean: { ref: "qou:QOU.IwahoriHecke.MarkovTraceSymmetries.normalised_qcpt_law" },
  tags: ["discrete-symmetry", "markov-trace", "braid-inversion", "hecke-algebra"],
});
