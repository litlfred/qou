import { proof } from "../../schema/builders";

export default proof({
  label: "prf:buchberger",
  of: "thm:buchberger",
  title: "Proof of Theorem 8",
  uses: [
    "thm:buchberger",
    "def:unital",
    "def:groebner-basis",
    "def:division-algorithm",
    "def:s-polynomial",
  ],
  lean: { ref: "ugb:UGB.UnitalGroebner.BuchbergerConverse.isGroebnerBasis_iff_sPolysReduce", validation: "leanok" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-22",
      body: "Second part added for the converse, on the owner's card of 2026-12-22 (\"Restore Theorem 8 as the iff\"). It is the human version of `UGB.UnitalGroebner.BuchbergerConverse`: `descent` (the top products cancel at $\\alpha$; their S-polynomials lie below it), `mem_lowSpan_LM` (well-founded induction) and `buchberger_converse`. The first part is `remainder_eq_zero_of_isGroebnerBasis` / `buchberger_forward`; `lean.ref` points at the equivalence `isGroebnerBasis_iff_sPolysReduce`.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the proof of Theorem 8, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "*Superseded 2026-12-22 by the first note.* The proof now proves the statement as narrowed (the forward direction); it is the human version of `UGB.UnitalGroebner.Buchberger.buchberger_forward` and `remainder_eq_zero_of_isGroebnerBasis`. The source's proof, which argues the converse, is kept verbatim in rem:buchberger-converse-source-argument.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "*Superseded 2026-12-18 by the previous note.* As in the source, the proof shows only that the S-polynomial condition implies that $\\mathcal{G}$ is a Gröbner basis; the converse direction of Theorem 8 is not proved in the paper.",
    },
  ],
});
