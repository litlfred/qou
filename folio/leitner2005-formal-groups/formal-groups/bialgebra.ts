import { definition } from "../../schema/builders";

export default definition({
  label: "def:bialgebra",
  title: "Definition 4.2.2 (Algebras, co-algebras, bialgebras)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.BialgebraStructure", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; no `sorry`): `BialgebraStructure k A` is Mathlib's `Bialgebra k A`, the discrete case of the first bullet; the profinite case is not formalised." },
  ],
  tags: ["bialgebra", "coalgebra"],
  uses: [],
  cites: ["leitner2005", "sweedler1969", "abe1977"],
});
