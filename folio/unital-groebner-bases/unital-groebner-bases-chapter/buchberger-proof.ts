import { proof } from "../../schema/builders";

export default proof({
  label: "prf:buchberger",
  of: "thm:buchberger",
  title: "Proof of Theorem 8",
  uses: [
    "thm:buchberger",
    "def:groebner-basis",
    "def:division-algorithm",
    "def:s-polynomial",
  ],
  lean: { ref: "ugb:UGB.UnitalGroebner.Buchberger.remainder_eq_zero_of_isGroebnerBasis", validation: "leanok" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the proof of Theorem 8, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "The proof now proves the statement as narrowed (the forward direction); it is the human version of `UGB.UnitalGroebner.Buchberger.buchberger_forward` and `remainder_eq_zero_of_isGroebnerBasis`. The source's proof, which argues the converse, is kept verbatim in rem:buchberger-converse-source-argument.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "*Superseded 2026-12-18 by the previous note.* As in the source, the proof shows only that the S-polynomial condition implies that $\\mathcal{G}$ is a Gröbner basis; the converse direction of Theorem 8 is not proved in the paper.",
    },
  ],
});
