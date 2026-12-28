import BraidKnotOctonion.LaplaceObstructionEveryItem
import MathlibExt.HasseSchmidtAndQDividedPowerRMatrix

/-!
# The Laplace transform of sequences is multiplicative: every item in one theorem

`dual_laplace_every_item` states `prop:categorical-laplace-dual` for the Jackson integers of a unit `q` of a
commutative ring and the Gaussian binomial coefficients.
-/

set_option autoImplicit false

namespace QOU.Core.LaplaceProductObstruction

open Finset PowerSeries

open MathlibExt.HasseSchmidtAndQDividedPowerRMatrix (qBinom qFact qBinom_mul_qFact_mul_qFact)

variable {R : Type*} [CommRing R]

/-- **`prop:categorical-laplace-dual`, every item.** Let the Jackson integers `[n]_q = 1 + ⋯ + q^{n-1}`,
`n ≥ 1`, be units of `R`, and let `e n` be the inverse of `[n]_q!`. For sequences `m` in `R` let
`L[m] = Σ (-1)ⁿ eₙ mₙ sⁿ`. Then `L` is a bijection onto `R⟦s⟧`, and
`L[m ∗ m'] = L[m] L[m']` for the product `(m ∗ m')ₙ = Σ_{i+j=n} binom(n, i)_q mᵢ m'ⱼ`. The factorials are
units, so the family `e` exists and is unique. -/
theorem dual_laplace_every_item (q : R) (hq : ∀ n, IsUnit (jackson q (n + 1))) :
    ∃! e : ℕ → R, (∀ n, e n * ∏ k ∈ range n, jackson q (k + 1) = 1) ∧
      ∃ (L : (ℕ → R) → R⟦X⟧) (star : (ℕ → R) → (ℕ → R) → ℕ → R),
        (∀ m n, coeff n (L m) = (-1) ^ n * e n * m n) ∧
        (∀ m m' n, star m m' n =
          ∑ p ∈ antidiagonal n, qBinom q n p.1 * (m p.1 * m' p.2)) ∧
        Function.Bijective L ∧ ∀ m m', L (star m m') = L m * L m' := by
  have hu : ∀ n, IsUnit (∏ k ∈ range n, jackson q (k + 1)) := fun n =>
    IsUnit.prod_iff.2 fun k _ => hq k
  choose e he using fun n => (hu n).exists_left_inv
  refine ⟨e, ⟨he, dualLaplace e, dualMul fun i j => qBinom q (i + j) i, fun m n => coeff_mk _ _,
    fun m m' n => ?_, dualLaplace_bijective e (fun n => ∏ k ∈ range n, jackson q (k + 1)) fun n => ?_,
    dualLaplace_mul e _ fun i j => ?_⟩, fun e' h => funext fun n => ?_⟩
  · exact sum_congr rfl fun p hp => by
      obtain rfl := mem_antidiagonal.1 hp; rfl
  · rw [mul_comm]; exact he n
  · have h := qBinom_mul_qFact_mul_qFact q (Nat.le_add_right i j)
    have hf : ∀ n, qFact q n = ∏ k ∈ range n, jackson q (k + 1) := fun n => rfl
    rw [Nat.add_sub_cancel_left, hf, hf, hf] at h
    linear_combination (e i * e j * e (i + j)) * h - (e (i + j) * qBinom q (i + j) i) *
      (he i * (e j * ∏ k ∈ range j, jackson q (k + 1)) + he j) + e i * e j * he (i + j)
  · exact (hu n).mul_right_cancel ((h.1 n).trans (he n).symm)

end QOU.Core.LaplaceProductObstruction
