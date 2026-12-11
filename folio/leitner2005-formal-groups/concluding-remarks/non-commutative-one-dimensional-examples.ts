import { example } from "../../schema/builders";

export default example({
  label: "ex:non-commutative-one-dimensional",
  title: "Examples over $\\mathbb{F}_p[\\epsilon]/\\epsilon^2$",
  lean: { ref: "leitner2005:Leitner2005.Thesis.Concluding.H_iso_additive", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc` and the cached ugb oleans; `#print axioms` shows no `sorryAx`): `Leitner2005/RingTheory/FormalGroup/DualNumberLaws.lean` proves the editor's check, for elements of any commutative ring of characteristic $p$ with $\\epsilon^2 = 0$: `F_assoc`, `F'_assoc` and `H_assoc` (the three laws are associative), `F'_eq_F_swap` (the two non-commutative laws are opposite), and `H_iso_additive` ($\\varphi(x) = x - \\tfrac12\\epsilon x^{2p}$ carries $H$ to the additive law when $2$ is invertible). It does not formalise that the Chapter 6 construction yields $X+Y$ and $H$, nor the $p = 2$ non-isomorphism." },
  ],
  uses: ["prop:integration"],
  cites: ["leitner2005"],
});
