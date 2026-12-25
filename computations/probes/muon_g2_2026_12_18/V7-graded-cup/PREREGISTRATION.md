# V7 preregistration: does the framework force a graded sign on a cup in an open or framed readout?

Written 2026-12-25 ~14:15Z, before any V7 computation or Lean. Convention fixed by the owner: δ = q + q⁻¹,
σ^{±1} = q^{±1} − e (b = b′ = −1), real q > 0. Coordinator brief: test whether the framework forces a
graded (−1) sign for a cup; record a no-go if it does not. No rule may be chosen by the sign it gives.

## Tests (fixed now)
- **G1 (grading).** Can a cup be odd under any ℤ/2-grading (an involutive ring automorphism γ with
  γ(e) = −e, fixing scalars) of the TL algebra? Prediction: no. e² = δe forces 2δe = 0, so e = 0
  whenever 2δ is regular.
- **G2 (open/vector readouts).** For every positive state ω (vector states ⟨v|·|v⟩ of the
  ∗-representations, the Markov trace, block traces), is ω(e_i) ≥ 0? Is the first-order coefficient
  ω(first V)/ω(1) therefore ≤ 0? Prediction: yes. At δ ≥ 2, p = e/δ is a self-adjoint projection
  (Jones 1983; Goodman–de la Harpe–Jones 1989), so ω(e) = δω(p) ≥ 0. first V = −(q⁻¹e₀ + q e₁).
- **G3 (framing).** Do framing or twist factors change the sign? Prediction: no. Under δ > 0 they are
  positive powers of q.
- **Verdict rule.** If G1–G3 hold as predicted, record a no-go: the framework forces no graded cup sign,
  and every positive readout, open, closed or framed, gives a non-positive one-cup coefficient. A positive
  sign would need a non-positive functional, which is not a state. Any counterexample found is reported
  as it is.
