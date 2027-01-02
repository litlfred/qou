import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:truncated-habiro-quotient-algebraic-dependence",
  renamedFrom: ["prop:truncated-invariants-not-independent"],
  title: "No three elements of the truncated Habiro quotient $\\mathbb{Q}[q, q^{-1}]/((q; q)_{N+1})$ are algebraically independent",
  lean: {
    ref: "qou:QOU.Audit.ChunkC.truncatedHabiro_not_algebraicIndependent"
  },
  uses: ["def:habiro-ring"],
  proofs: ["prf:truncated-habiro-quotient-algebraic-dependence"],
  tags: ["habiro-ring", "algebraic-independence", "quotient-ring"],
});
