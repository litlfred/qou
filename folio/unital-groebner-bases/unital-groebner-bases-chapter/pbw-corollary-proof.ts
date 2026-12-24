import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pbw",
  of: "cor:pbw",
  title: "Proof of Corollary 9",
  uses: ["cor:pbw", "thm:ugb-main"],
  cites: ["bergman1978", "bokutchenli2011"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-18",
      body: "Proof rewritten (fix14 f6, owner's \"Fix all 14 (standing rule)\" card of 2026-12-18) to follow the Lean `lean.ref` of cor:pbw: the overlaps $x_i x_j x_k$ resolve by the Jacobi identity (`LieConstants.jacobi_eq`, `jacobiCondition`), the Composition-Diamond lemma gives the sorted-word basis (`SplayData.normalFormBasis`), and a bijection of bases then gives $U\\mathfrak{g} \\cong S\\mathfrak{g}$ (this last step is narrative only; the Lean stops at the sorted-word basis). It no longer depends on conj:buchberger-converse. The source-following text it replaces is in fsh-guts `deprecated/superseded-wording/2026-12-18-fix14-f6/`.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the proof of Corollary 9, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
  ],
});
