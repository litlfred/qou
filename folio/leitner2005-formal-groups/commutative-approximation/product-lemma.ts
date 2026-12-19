import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:product-lemma",
  title: "Lemma 6.2.11 (Products of one-dimensional groups)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistProduct.product_lemma", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean (compiled 2026-12-04 with `lean` 4.24.0; no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`): `product_lemma` is the statement as printed, for coordinates `Fin n`. `IsProductLaw G` says each $F_j$ involves only $X_j, Y_j$, i.e. $G = \\prod_i H_i$ in these coordinates. It is the special case of `conv_single_single_of_disjoint`: $\\delta_I\\delta_J = \\delta_{I+J}$ whenever $I$ and $J$ have disjoint supports, over any commutative ring. The proof factors the coefficient of $X^IY^J$ in $F^K$ over the two sets of variables and uses the unit axioms, rather than the expansion of the printed proof (Erratum E6.20)." },
  ],
  proofs: ["prf:product-lemma"],
  tags: ["product-formal-group", "additive-basis"],
  uses: ["def:additive-basis"],
  cites: ["leitner2005"],
});
