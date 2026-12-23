import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Backing for `prop:lambda-scale-aether-form`

Over a commutative ring `R` with `q * qi = 1` (so `qi = q⁻¹`), with balanced
quantum integers `[n] = Σ_{k<n} q^{n-1-k} qi^k`, the quantum dimensions of the
five irreducibles of `H₄` are `1, [3], [4]/[2], [3], 1`.  We prove:

* `[2] · (q² + qi²) = [4]`, so `dim_q V_{(2,2)} = q² + qi²` is the quotient
  `[4]/[2]` (whenever `[2]` is a non-zero-divisor);
* `Σ_λ dim_q V_λ = 10 + 3 h²` with `h = q − qi`, hence, when `2` is a unit,
  `λ_A = (1/4) Σ_λ dim_q V_λ = 5/2 + (3/4) h²`;
* the sum is symmetric under `q ↔ qi`, and the closed form is even in `h`.
-/

namespace QOU.MassTheory.Backing.LambdaScaleSubstrateForm

open Finset

variable {R : Type*} [CommRing R]

/-- Balanced quantum integer `[n] = Σ_{k<n} q^{n-1-k} qi^k`. -/
def qInt (q qi : R) (n : ℕ) : R := ∑ k : Fin n, q ^ (n - 1 - (k : ℕ)) * qi ^ (k : ℕ)

/-- Quantum dimensions of `V_λ`, `λ ⊢ 4`, in the order
`(4), (3,1), (2,2), (2,1,1), (1⁴)`. -/
def qDimH4 (q qi : R) : Fin 5 → R :=
  ![1, qInt q qi 3, q ^ 2 + qi ^ 2, qInt q qi 3, 1]

theorem qInt_three (q qi : R) (hq : q * qi = 1) : qInt q qi 3 = q ^ 2 + 1 + qi ^ 2 := by
  simp [qInt, Fin.sum_univ_three]
  linear_combination hq

/-- `dim_q V_{(2,2)} · [2] = [4]`. -/
theorem qDim22_mul_qInt_two (q qi : R) :
    qInt q qi 2 * (q ^ 2 + qi ^ 2) = qInt q qi 4 := by
  simp [qInt, Fin.sum_univ_two, Fin.sum_univ_four]
  ring

/-- **`prop:lambda-scale-aether-form`.** With `h = q − qi`:
`Σ_{λ⊢4} dim_q V_λ = 10 + 3h²`; if `2` is a unit, `(1/4) Σ = 5/2 + (3/4)h²`;
the sum is invariant under `q ↔ qi` and its closed form is even in `h`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/lambda-scale-substrate-form.md
theorem lambda_scale_substrate_form (q qi : R) (hq : q * qi = 1) :
    qInt q qi 2 * qDimH4 q qi 2 = qInt q qi 4 ∧
    ∑ l : Fin 5, qDimH4 q qi l = 10 + 3 * (q - qi) ^ 2 ∧
    (∀ t : R, t * 2 = 1 →
      t * t * ∑ l : Fin 5, qDimH4 q qi l = 5 * t + 3 * (t * t) * (q - qi) ^ 2) ∧
    ∑ l : Fin 5, qDimH4 q qi l = ∑ l : Fin 5, qDimH4 qi q l ∧
    (10 + 3 * (q - qi) ^ 2 = 10 + 3 * (-(q - qi)) ^ 2) := by
  have h3 := qInt_three q qi hq
  have h3' := qInt_three qi q (by rw [mul_comm]; exact hq)
  have hsum : ∑ l : Fin 5, qDimH4 q qi l = 10 + 3 * (q - qi) ^ 2 := by
    simp only [Fin.sum_univ_five, qDimH4]
    simp [h3]
    linear_combination 6 * hq
  refine ⟨qDim22_mul_qInt_two q qi, hsum, ?_, ?_, by ring⟩
  · intro t ht
    rw [hsum]
    linear_combination (5 * t) * ht
  · simp only [Fin.sum_univ_five, qDimH4]
    simp [h3, h3']
    ring

end QOU.MassTheory.Backing.LambdaScaleSubstrateForm
