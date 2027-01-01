import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:markov-trace-generator-ordered-factorisation",
  renamedFrom: ["thm:markov-trace-factorization"],
  title: "Exact Markov-trace factorisation for generator-ordered chain words in $H_n(R, q)$",
  lean: {
    ref: "qou:QOU.MathlibExt.OcneanuTrace.MarkovTrace.tr_chainWord",
    validation: "leanok",
  },
  uses: ["prop:hecke-single-generator-polynomial-reduction", "thm:jones-markov-trace"],
  proofs: ["prf:markov-trace-generator-ordered-factorisation"],
  tags: ["markov-trace", "factorisation", "hecke-algebra", "chain-word"],
});
