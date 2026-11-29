import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ugb-division-algorithm-meaning",
  title: "Remark (the meaning of the division algorithm)",
  interprets: "def:division-algorithm",
  tags: ["groebner-basis", "division"],
  meta: {
    paperLocation: "§2, p. 4",
  },
  uses: ["thm:ugb-main", "lem:generator-choice", "def:division-algorithm"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the paragraph between Definition 3 and Definition 4, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
  ],
});
