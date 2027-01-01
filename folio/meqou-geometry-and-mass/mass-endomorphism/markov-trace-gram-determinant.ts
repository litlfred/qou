import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-gram-determinant",
  title: "The Gram determinant of the Markov trace on $H_n(R, q)$",
  uses: ["meqou-foundations:prop:hecke-separable-quantum-integers", "prop:markov-trace-hecke-functional"],
  cites: ["jones1987", "tolmachov-zhylinskyi2025", "geckpfeiffer2000"],
  proofs: ["prf:markov-trace-gram-determinant"],
  lean: {
    ref: "qou:QOU.SchurWeyl.MarkovTraceGram.markov_trace_gram",
    validation: "leanok",
  },
  tags: ["hecke-algebra", "markov-trace", "gram-determinant", "jucys-murphy"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Lean: `markov_trace_gram` (`lean/BraidKnotOctonion/MarkovTraceGramDeterminant.lean`), which also gives existence and uniqueness of $\\mathrm{tr}_z$ (`ocneanuTraceFamily`, `eq_ocneanuTrace`), with (1) from `tr_eq_symTrace_mul_jmFactor` (`MarkovTraceJucysMurphy.lean`), over any commutative ring with $q$ a unit and any $z$. Lean indexes $H_{n+1}$ and counts the Jucys–Murphy elements from 0. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound` only. Bean qou-s7z2.",
    },
  ],
});
