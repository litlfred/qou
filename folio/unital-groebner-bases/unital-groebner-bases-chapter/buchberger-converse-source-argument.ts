import { remark } from "../../schema/builders";

export default remark({
  label: "rem:buchberger-converse-source-argument",
  title: "Remark (the source's argument for the converse of Theorem 8)",
  interprets: "conj:buchberger-converse",
  tags: ["groebner-basis", "buchberger", "s-polynomial"],
  meta: {
    paperLocation: "§2, pp. 8–9",
  },
  uses: [
    "conj:buchberger-converse",
    "def:groebner-basis",
    "prop:s-polynomial-decomposition",
  ],
  cites: ["leitnerpawloski2004"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), the proof of Theorem 8, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Moved here verbatim from prf:buchberger when thm:buchberger was narrowed to its proved (forward) direction under the owner's standing rule of 2026-12-11 (rule 3: an unproved claim moves to a remark), on the owner's \"Fix all 14 (standing rule)\" card of 2026-12-18. Formalising this direction is bean `qou-bk8c`. Points a formaliser must settle: the claim that each term of $f - g$ has leading monomial below $\\alpha$ uses monotonicity in the outer factors $\\beta_k, \\beta'_{k'}$, and the claim that the $S_{i,j}$ are $S$-polynomials about $g_i, g_j$ in the sense of Definition 5.3, which compares $\\LT(u \\cdot \\LT(g) \\cdot v)$ rather than $\\LT(u \\cdot g \\cdot v)$.",
    },
  ],
});
