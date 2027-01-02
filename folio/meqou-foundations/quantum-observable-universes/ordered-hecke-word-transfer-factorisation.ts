import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ordered-hecke-word-transfer-factorisation",
  renamedFrom: ["prop:generator-volume-decomposition"],
  title: "Ordered Iwahori--Hecke transfer-matrix reduction, Markov-trace product factorisation, and non-ordered obstruction",
  lean: {
    ref: "qou:QOU.Archimedean.generator_volume_decomposition_complete",
    validation: "leanok",
  },
  uses: ["thm:markov-trace-ring-level"],
  cites: ["jones1987"],
  proofs: ["prf:ordered-hecke-word-transfer-factorisation"],
  tags: ["hecke-algebra", "transfer-matrix", "markov-trace", "factorisation", "chebyshev"],
});
