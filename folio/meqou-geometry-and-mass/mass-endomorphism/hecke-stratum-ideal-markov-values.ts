import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-stratum-ideal-markov-values",
  renamedFrom: ["prop:alpha-k-derivation-procedure", "conj:alpha-k-derivation-procedure"],
  title: "Image of the Jones--Markov trace on depth-$k$ stratum ideals of $H_n(R, q)$",
  lean: {
    ref: "qou:QOU.MassTheory.StratumTrace.alpha_k_derivation_procedure",
    validation: "leanok",
  },
  uses: ["meqou-foundations:thm:jones-markov-trace"],
  proofs: ["prf:hecke-stratum-ideal-markov-values"],
  cites: ["jones1987"],
  tags: ["markov-trace", "stratum-ideal", "hecke-algebra"],
});
