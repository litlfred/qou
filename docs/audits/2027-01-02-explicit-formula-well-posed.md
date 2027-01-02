# Is any part of conj:explicit-formula well posed? (2027-01-02)

## Literature first

- Weil (1948) and Rosen, *Number Theory in Function Fields* (2002), ch. 5: for a curve over F_Q,
  N_n = Q^n + 1 − Σ α_i^n, where N_n = Σ_{deg v | n} deg v.
- Weil (1952): the classical explicit formula. It is a formula for ψ, which counts prime powers.
- Already on main in the Lean sibling:
  - `not_qExplicitFormula`: the ln_q-tail form with a finite spectrum holds for no datum.
  - `qExplicitFormulaQ_witness`: the form with the trivial zeros in a finite spectrum is satisfied by
    a datum with no ideals.
  - `not_qLog_tendsto_log`: ln_q has no classical limit.

## New (Lean sibling `explicit-formula.lean`; compiles, standard axioms)

- `no_defect_of_qExplicitFormulaQ`: a datum that satisfies the finite form with the trivial zeros
  inside has no fundamental defect of norm > 1. It follows from two lemmas.
- `qChebyshev_jump`: at the norm N₀ > 1 of a fundamental defect, the geometric side jumps up by at
  least Λ_q(𝔪₀) > 0.
- `spectralSideQ_continuousAt`: the spectral side is continuous at every X > 0.

## Verdict

1. Both finite forms are false for every datum with a fundamental defect of norm > 1: the tail form
   for every datum, the trivial-zero form by the new theorem.
2. The infinite ordered forms (`QExplicitFormulaSeq`, `QExplicitFormulaSeqQ`) are well posed and
   open. A limit of continuous functions can jump, so the continuity argument does not reach them.
   What they lack is an ordering of the Reeb spectrum.
3. What is proved is Weil's undeformed formula for a smooth projective curve over a finite field. It
   is cited, not formalised, and it has no 1/[ρ]_q weights.

A further mismatch: ψ_q (def:q-chebyshev-function) counts each ideal once. It is therefore a θ-type
sum, while the classical shape copied here is the formula for ψ. Changing the definition would need
the owner's tap, and the page only notes the mismatch.

No measured values.
