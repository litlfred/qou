import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-h3-explicit-stratum-prefactors",
  renamedFrom: ["prop:explicit-alpha-k-h3"],
  title: "Explicit Markov-trace prefactors $\\alpha_0, \\alpha_1, \\alpha_2, \\alpha_3$ on $H_3(R, q)$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.ExplicitAlphaKH3.explicit_alpha_k_h3",
    validation: "leanok",
  },
  uses: ["meqou-foundations:thm:jones-markov-trace", "meqou-foundations:prop:hecke-h3-cocenter-length-filtration"],
  proofs: ["prf:hecke-h3-explicit-stratum-prefactors"],
  tags: ["hecke-h3", "markov-trace", "stratum-prefactor"],
});
