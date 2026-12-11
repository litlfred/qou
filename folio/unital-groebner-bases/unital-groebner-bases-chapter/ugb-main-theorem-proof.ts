import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ugb-main",
  of: "thm:ugb-main",
  title: "Proof of Theorem 2",
  uses: [
    "thm:ugb-main",
    "def:division-algorithm",
    "def:remainder-module",
    "lem:generator-choice",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the proof of Theorem 2 (with the sentence before it), on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
  ],
});
