import { definition } from "../../schema/builders";

export default definition({
  label: "def:admissible-system",
  title: "Definition 3.5 (admissible system)",
  lean: { ref: "ugb:UGB.UnitalGroebner.Defs.IsMonomialOrdering", validation: "leanok" },
  tags: ["groebner-basis", "admissible-system"],
  meta: {
    paperNumber: "3.5",
    paperLocation: "§2, p. 4",
    formalStatus: "states-definition",
  },
  uses: ["def:monomial-ordering"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 3.5, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "*Superseded 2026-12-04 by the next note; kept as the record of the 2026-11-28 state.* **Formal status: the linked Lean is a related statement, not this definition.** As for Definition 3.4: `AdmissibleOrder` is a multiplicative well-order on a free monoid, not a monomial ordering on a basis $\\mathcal{B}$ of $A$ in the paper's sense.",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "**Formal status: the definition is stated in Lean, compiled sorry-free.** An admissible system $(\\mathcal{B},<)$ is a monomial basis `b : Module.Basis ι R A` with an ordering satisfying `UGB.UnitalGroebner.Defs.IsMonomialOrdering`.",
    },
  ],
});
