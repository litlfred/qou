import { remark } from "../../schema/builders";

/**
 * Why the selection rule (S) of the typed spectral sunset holds: isometry
 * invariance of the triple integral and Schur's lemma. The algebraic step is
 * formalised (BringSchurSelection.lean); the analytic input is not.
 */
export default remark({
  label: "rem:bring-sunset-selection-schur",
  title: "Why the sunset selection rule holds",
  interprets: "prop:bring-spectral-sunset-selection",
  uses: ["prop:bring-spectral-sunset-selection", "prop:bring-reflection-parity"],
  cites: ["serre1977"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Last paragraph updated (owner card tap 2026-12-11, \"All 9 (Recommended)\"): the algebraic step (invariant trilinear form, averaging, vanishing on forbidden triples) is now formalised (`QOU/BringsSurface/BringSchurSelection.lean`, `SchurTypedCut.selection`) and the proposition derives the rule from the weaker hypothesis that the eigenspaces carry the $S_5 \\times C_2$ characters. Still not formalised: the analytic input that isometries act on functions on $\\mathcal{B}$ by integral-preserving algebra automorphisms." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved out of the proof of `prop:bring-spectral-sunset-selection` by the result-completeness drain (owner standing rule 2026-12-11, rule 3). The argument is standard but not in Lean; bean `qou-kmno` tracks formalising it (an invariant trilinear form on an isotypic triple with no invariants vanishes).",
    },
  ],
  tags: ["brings-surface", "representation-theory", "schur", "selection-rule"],
});
