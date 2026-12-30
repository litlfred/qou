import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.LinearCombination
import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra

/-!
# `prop:trm-hopf-sigma1-sq-closed-form` — the Markov trace of `σ₁²`

Ring-first, no fractions. Let `K` be a commutative ring with `q` a unit
(`q * qi = 1`), `A` a `K`-algebra (the Hecke algebra `H_n(q)`), `σ ∈ A` a
generator satisfying the Hecke quadratic relation `σ² = (q − q⁻¹) σ + 1`, and
`tr : A → K` a `K`-linear functional with `tr 1 = 1` and `tr σ = z`, where `z`
is the convention-D Markov parameter, `(q² + 1) z = q³`. Then

  `tr (σ²) = (q − q⁻¹) z + 1`   and   `(q² + 1) · tr (σ²) = q⁴ + 1`,

the fraction-free form of `tr_M(σ₁²) = (q⁴ + 1)/(q² + 1)`. Nothing about `n`
enters: only the quadratic relation, linearity and the two values of `tr`.

-- Ref: [jones1987] https://www.jstor.org/stable/1971403
-/

namespace QOU.Braiding

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- The step from the quadratic relation: `tr(σ²) = (q − q⁻¹) z + 1`. -/
theorem trM_sigma_sq_of_quadratic (q qi z : K) (σ : A) (tr : A →ₗ[K] K)
    (hecke : σ * σ = (q - qi) • σ + 1) (h1 : tr 1 = 1) (hσ : tr σ = z) :
    tr (σ * σ) = (q - qi) * z + 1 := by
  rw [hecke, map_add, map_smul, hσ, h1, smul_eq_mul]

/-- **`prop:trm-hopf-sigma1-sq-closed-form`**, fraction-free:
`(q² + 1) · tr(σ₁²) = q⁴ + 1` at the convention-D parameter `(q² + 1) z = q³`. -/
theorem trM_sigma1_sq_closed_form (q qi z : K) (hq : q * qi = 1) (σ : A)
    (tr : A →ₗ[K] K) (hecke : σ * σ = (q - qi) • σ + 1) (h1 : tr 1 = 1)
    (hσ : tr σ = z) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q ^ 2 + 1) * tr (σ * σ) = q ^ 4 + 1 := by
  rw [trM_sigma_sq_of_quadratic q qi z σ tr hecke h1 hσ]
  linear_combination (q - qi) * hz - q ^ 2 * hq

/-- **`prop:trm-hopf-sigma1-sq-closed-form`, every item.** For every `n = m + 2 ≥ 2` strands and
every linear functional `tr` on `H_n(q)` with `tr 1 = 1` and `tr σ₁ = z`, `(q² + 1) z = q³`:
`tr(σ₁²) = (q − q⁻¹) z + 1`, `(q² + 1) tr(σ₁²) = q⁴ + 1`, and wherever `q² + 1` is invertible
`tr(σ₁²) = (q⁴ + 1)/(q² + 1)`. The values do not depend on `n`. -/
theorem trM_sigma1_sq_every_item (q qi z : K) (hq : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) (m : ℕ)
    (tr : QOU.SchurWeyl.Hecke K q qi (m + 1) →ₗ[K] K) (h1 : tr 1 = 1)
    (hσ : tr (QOU.SchurWeyl.Hecke.σ K q qi (m + 1) 0) = z) :
    tr (QOU.SchurWeyl.Hecke.σ K q qi (m + 1) 0 ^ 2) = (q - qi) * z + 1 ∧
    (q ^ 2 + 1) * tr (QOU.SchurWeyl.Hecke.σ K q qi (m + 1) 0 ^ 2) = q ^ 4 + 1 ∧
    ∀ [Invertible (q ^ 2 + 1)],
      tr (QOU.SchurWeyl.Hecke.σ K q qi (m + 1) 0 ^ 2) = (q ^ 4 + 1) * ⅟(q ^ 2 + 1) := by
  have hecke := QOU.SchurWeyl.Hecke.σ_quadratic_qou K q qi (m + 1) hq 0
  have h := trM_sigma1_sq_closed_form q qi z hq _ tr hecke h1 hσ hz
  rw [sq (QOU.SchurWeyl.Hecke.σ K q qi (m + 1) 0)]
  refine ⟨trM_sigma_sq_of_quadratic q qi z _ tr hecke h1 hσ, h, ?_⟩
  intro _
  rw [← h, mul_comm, ← mul_assoc, invOf_mul_self, one_mul]

end QOU.Braiding
