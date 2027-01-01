import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-row-schur-weyl-markov-decomposition",
  title: "Two-row Schur--Weyl Markov-trace character expansion on $H_n(R, q)$",
  lean: {
    ref: "qou:QOU.SchurWeyl.MarkovWeights.schur_weyl_mass_decomposition",
    validation: "leanok",
  },
  uses: ["meqou-foundations:thm:jones-markov-trace", "meqou-foundations:prop:hoefsmit-seminormal-form", "meqou-foundations:prop:quantum-schur-weyl-duality"],
  proofs: ["prf:two-row-schur-weyl-markov-decomposition"],
  cites: ["wenzl1988", "jimbo1986", "macdonald1995"],
  tags: ["schur-weyl", "markov-trace", "two-row-partitions", "hecke-algebra"],
});
