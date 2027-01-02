import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# `prop:trace-locality-meets-gs-non-locality` — Markov locality of single crossings

Let `A` be a `K`-algebra (the union of the Hecke algebras `H_n(q)`), `σ` the
new generator `σ_n` with inverse `σinv`, satisfying the Hecke quadratic relation
`σ² = (q − q⁻¹) σ + 1`, and `tr` a `K`-linear functional with the Markov property
at `x`: `tr (x σ) = z · tr x`. Then the negative crossing contributes the scalar
`z₋ = z − (q − q⁻¹)`: `tr (x σ⁻¹) = z₋ · tr x`. The positive clause is the Markov
property itself (`thm:jones-markov-trace`); this file proves the negative one
from it and the quadratic relation. Ring-first, no fractions.

-- Ref: [jones1987] https://www.jstor.org/stable/1971403
-/

namespace QOU.Braiding

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- The inverse of a Hecke generator: `σ⁻¹ = σ − (q − q⁻¹)`. -/
theorem hecke_inv_eq (q qi : K) (σ σinv : A)
    (hecke : σ * σ = (q - qi) • σ + 1) (hinv : σinv * σ = 1) :
    σinv = σ - (q - qi) • (1 : A) := by
  have h : σ * (σ - (q - qi) • (1 : A)) = 1 := by
    rw [mul_sub, hecke, mul_smul_comm, mul_one, add_sub_cancel_left]
  calc σinv = σinv * (σ * (σ - (q - qi) • (1 : A))) := by rw [h, mul_one]
    _ = σ - (q - qi) • (1 : A) := by rw [← mul_assoc, hinv, one_mul]

/-- **Markov locality of single crossings.** If `tr (x σ) = z · tr x`, then
`tr (x σ⁻¹) = (z − (q − q⁻¹)) · tr x`. -/
theorem markov_locality_single_crossing (q qi z : K) (x σ σinv : A) (tr : A →ₗ[K] K)
    (hecke : σ * σ = (q - qi) • σ + 1) (hinv : σinv * σ = 1)
    (hM : tr (x * σ) = z * tr x) :
    tr (x * σ) = z * tr x ∧ tr (x * σinv) = (z - (q - qi)) * tr x := by
  refine ⟨hM, ?_⟩
  rw [hecke_inv_eq q qi σ σinv hecke hinv, mul_sub, mul_smul_comm, mul_one, map_sub,
    map_smul, hM, smul_eq_mul]
  ring

end QOU.Braiding
