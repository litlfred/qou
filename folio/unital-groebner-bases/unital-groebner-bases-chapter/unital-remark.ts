import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ugb-unital-conditions",
  title: "Remark (the unital conditions; the leading monomial of an S-polynomial)",
  interprets: "def:unital",
  tags: ["groebner-basis", "unital", "s-polynomial"],
  meta: {
    paperLocation: "§2, pp. 5–6",
  },
  uses: ["def:groebner-basis", "def:unital", "def:s-polynomial"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the paragraph after Definition 5, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
  ],
});
