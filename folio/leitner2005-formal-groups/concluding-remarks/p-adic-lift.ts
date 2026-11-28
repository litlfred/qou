import { prose } from "../../schema/builders";

export default prose({
  label: "p-adic-lift",
  title: "Lifting to $\\mathbb{Z}_p$",
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; `#print axioms` shows no `sorryAx`): `padicValNat_coeff` in `Leitner2005/RingTheory/FormalGroup/DistPowCoeff.lean` proves that $c_r = (p^{r+1})!/((p^r)!)^p$ has $p$-adic valuation exactly $1$, as $p!$ has. This is the arithmetic behind the suspected erratum E7.4: the two coefficients differ by a unit of $\\mathbb{Z}_p$. The relation $F'_\\eta$ over $\\mathbb{Z}_p$ and the height formula are not formalised." },
  ],
  uses: ["def:skew-poisson", "rem:multiplicative-basis-setup"],
  cites: ["leitner2005", "lazard1975", "dieudonne1973"],
});
