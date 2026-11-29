import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ugb-left-ideals-and-pbw",
  title: "Remark (left ideals, quasi-zeros, and the PBW corollary)",
  interprets: "thm:ugb-main",
  tags: ["groebner-basis", "left-ideal", "pbw", "formal-groups"],
  meta: {
    paperLocation: "§1, p. 2",
  },
  uses: ["thm:ugb-main", "cor:pbw"],
  cites: ["li2002"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the paragraph after Theorem 2, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
  ],
});
