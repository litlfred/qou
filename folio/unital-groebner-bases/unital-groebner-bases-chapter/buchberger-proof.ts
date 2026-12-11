import { proof } from "../../schema/builders";

export default proof({
  label: "prf:buchberger",
  of: "thm:buchberger",
  title: "Proof of Theorem 8",
  uses: [
    "thm:buchberger",
    "def:groebner-basis",
    "prop:s-polynomial-decomposition",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the proof of Theorem 8, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "As in the source, the proof shows only that the S-polynomial condition implies that $\\mathcal{G}$ is a Gröbner basis; the converse direction of Theorem 8 is not proved in the paper.",
    },
  ],
});
