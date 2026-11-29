import { remark } from "../../schema/builders";

export default remark({
  label: "rem:multiplicative-basis-setup",
  title: "Remark 5.1.1 (Products in the additive basis)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.coeff_mul_factorial_pow", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc`; `#print axioms` shows no `sorryAx`): erratum E5.1 is proved in `Leitner2005/RingTheory/FormalGroup/DistPowCoeff.lean`. `coeff p r` is $c_r = \\prod_{j=1}^{p-1}\\binom{(j+1)p^r}{p^r}$, the leading coefficient of $\\delta_{x^{p^r}}^p$ given by (5.1.1.1.2). `coeff_mul_factorial_pow`: $c_r\\,((p^r)!)^p = (p^{r+1})!$. `coeff_zero`: $c_0 = p!$. `coeff_cast_eq_zero`: $c_r = 0$ in characteristic $p$, so the conclusion of 5.1.1.3 holds. The products (5.1.1.1.2) in $\\mathrm{Dist}(G)$ are not formalised; the file proves the arithmetic." },
  ],
  tags: ["multiplicative-basis", "dilation"],
  uses: ["def:additive-basis", "rem:coordinates-and-laws"],
  cites: ["leitner2005", "dieudonne1973"],
});
