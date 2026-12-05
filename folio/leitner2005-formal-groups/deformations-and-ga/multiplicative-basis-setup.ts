import { remark } from "../../schema/builders";

export default remark({
  label: "rem:multiplicative-basis-setup",
  title: "Remark 5.1.1 (Products in the additive basis)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.coeff_mul_factorial_pow", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "*Superseded 2026-12-04 by the next note; kept as the record of the 2026-11-28 state.* Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; `#print axioms` shows no `sorryAx`): erratum E5.1 is proved in `Leitner2005/RingTheory/FormalGroup/DistPowCoeff.lean`. `coeff p r` is $c_r = \\prod_{j=1}^{p-1}\\binom{(j+1)p^r}{p^r}$, the leading coefficient of $\\delta_{x^{p^r}}^p$ given by (5.1.1.1.2). `coeff_mul_factorial_pow`: $c_r\\,((p^r)!)^p = (p^{r+1})!$. `coeff_zero`: $c_0 = p!$. `coeff_cast_eq_zero`: $c_r = 0$ in characteristic $p$, so the conclusion of 5.1.1.3 holds. The products (5.1.1.1.2) in $\\mathrm{Dist}(G)$ are not formalised; the file proves the arithmetic." },
    { kind: "note", date: "2026-12-04", body: "The products are now formalised in `Leitner2005/Thesis/DistFiltration.lean` (sorry-free; `lean` 4.24.0, Mathlib `f897ebc`, `-DautoImplicit=false`; `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`). They hold for any formal group law over any commutative ring. (5.1.1.1.2) is `conv_single_single_leading`: at every $K$ with $|K| \\ge |I|+|J|$, $\\delta_{x^I}\\delta_{x^J}$ agrees with $\\binom{I+J}{I}\\delta_{x^{I+J}}$ (`binomC`). The first sentence of 5.1.1.2 (for $\\mathbb{G}_a^n$ the L.O.T. vanish) is `conv_additive_single_single`. The associated-graded statement is `conv_single_single_apply_eq`: top-degree structure constants do not depend on the law. The arithmetic of 5.1.1.3 stays in `DistPowCoeff.lean`." },
  ],
  tags: ["multiplicative-basis", "dilation"],
  uses: ["def:additive-basis", "rem:coordinates-and-laws"],
  cites: ["leitner2005", "dieudonne1973"],
});
