import { proof } from "../../schema/builders";

export default proof({
  label: "prf:generator-choice",
  of: "lem:generator-choice",
  title: "Proof of Lemma 6",
  uses: [
    "lem:generator-choice",
    "def:groebner-basis",
    "def:unital",
    "def:s-polynomial",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the proof of Lemma 6, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
  ],
});
