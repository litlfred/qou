import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pbw",
  of: "cor:pbw",
  title: "Proof of Corollary 9",
  uses: ["cor:pbw", "thm:buchberger", "conj:buchberger-converse", "thm:ugb-main"],
  cites: ["mora1994", "degraaf2000"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the proof of Corollary 9, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
  ],
});
