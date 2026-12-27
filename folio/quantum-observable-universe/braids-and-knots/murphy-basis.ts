import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:murphy-basis",
  title: "The Murphy basis of the Iwahori–Hecke algebra $H_n(q)$",
  lean: { ref: "qou:QOU.BraidKnot.MurphyBasisCanonical.murphy_elements_isBasis", validation: "leanok" },
  uses: ["prop:hecke-relations-from-braiding", "def:parabolic-hecke-subalgebra"],
  cites: ["murphy1995", "murphy1992", "mathas1999"],
  tags: ["hecke-algebra", "murphy-basis", "cellular", "young-tableaux", "ring-first"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "Proved ring-first in Lean, sorry-free: `QOU.BraidKnot.MurphyBasis.murphyBasis` (any commutative ring, $q$ invertible; `IwahoriHecke K q n` has $n$ generators, so it is $H_{n+1}$). Spanning is `QOU.BraidKnot.MurphySpanning.spanMurphy_eq_top` (Mathas 1999, Thm. 3.20 via Lemma 3.14); the Garnir composition sort is `QOU.BraidKnot.GarnirCompositionSort.exists_garnirMatch`; the anti-involution is `QOU.BraidKnot.HeckeStarRing.hstar`. Issue #13014.",
    },
  ],
});
