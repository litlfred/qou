import { definition } from "../../schema/builders";

export default definition({
  label: "def:unital",
  title: "Definition 5.2 (unital)",
  lean: { ref: "ugb:UGB.UnitalGroebner.Defs.IsUnital", validation: "leanok" },
  tags: ["groebner-basis", "unital"],
  meta: {
    paperNumber: "5.2",
    paperLocation: "§2, p. 5",
    formalStatus: "states-definition",
  },
  uses: ["def:groebner-basis", "def:leading-term-data"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Restored from the source (Leitner & Pawloski, arXiv:math/0409565v2, TeX source library/arxiv-math-0409565v2/source/e-print), Definition 5.2, on the owner's ruling of 2026-11-28 (\"Restore to paper, move extras\"). Statement and proof text follow the TeX; every change from it is marked as an editorial note in the block.",
    },
    {
      kind: "caveat",
      date: "2026-11-28",
      body: "*Superseded 2026-12-04 by the next note; kept as the record of the 2026-11-28 state.* **Formal status: the linked Lean states the definition's conditions; not compiled in this restoration.** `QOU.UnitalGroebner.IsUnital` (the block's Lean sibling) states both conditions, reading the leading coefficient off an ordered $R$-basis `Module.Basis B R A` of $A$; condition (1) is stated for nonzero generators. It is phrased for the generator set of a `GroebnerBasis` record whose representation field is a placeholder (`True`), so it says nothing about Definition 5.1. `isUnital_of_field` states the first sentence of the remark after Definition 5. This file was not compiled in the restoration (no Lean toolchain in the container).",
    },
    {
      kind: "caveat",
      date: "2026-12-04",
      body: "**Formal status: the definition is stated in Lean, compiled sorry-free.** `UGB.UnitalGroebner.Defs.IsUnital` states both conditions of Definition 5.2 for a subset $\\mathcal{G} \\subseteq A$ in the general setting (monomial basis of a free $R$-algebra).",
    },
  ],
});
