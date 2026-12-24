import { definition } from "../../schema/builders";

export default definition({
  label: "def:leading-term-data",
  title: "Definition 3.3 (leading monomial, coefficient and term)",
  lean: { ref: "ugb:UGB.UnitalGroebner.Defs.LM", validation: "leanok" },
  tags: ["groebner-basis", "leading-term"],
  meta: {
    paperNumber: "3.3",
    paperLocation: "§2, p. 3",
    formalStatus: "states-definition",
  },
  uses: ["def:monomial-basis"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 3.3, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "*Superseded 2026-12-04 by the next note; kept as the record of the 2026-11-28 state.* **Formal status: the linked Lean is a placeholder record, not this definition.** `LeadingTermData` is a record of a basis element and a nonzero coefficient; nothing ties it to an element $f$ or to the order, so it does not define $\\mathbf{LM}(f)$, $\\mathbf{LC}(f)$ or $\\mathbf{LT}(f)$.",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "**Formal status: the definition is stated in Lean, compiled sorry-free.** `LM`, `LC` and `LT` in `UGB.UnitalGroebner.Defs` state Definition 3.5 for an $R$-algebra with a monomial basis `b : Module.Basis ι R A` and a linear order on `ι`; `LM` takes values in `WithBot ι`, with `⊥` exactly for $f = 0$ (`LM_eq_bot_iff`), and `LC_ne_zero` proves $\\LC(f) \\in R^{\\ast}$ for $f \\ne 0$.",
    },
  ],
});
