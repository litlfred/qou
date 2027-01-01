import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination

/-!
# prop:transfer-element-identities

In an algebra over a commutative ring `R`, let `σ` satisfy the Hecke relation
`σ² = hσ + 1`. Then `σ − h` is a two-sided inverse of `σ`, and `(2σ − h)² = h² + 4`;
when `h = q − q⁻¹` for a unit `q`, `h² + 4 = (q + q⁻¹)²`. These are the transfer
identities `T_pp T_nn = 1` and `(2T_pn)² = [2]_q²` with no matrices: the 2×2 matrices
are the images of `σ`, `σ − h` and `σ − h/2` in the regular representation on the
basis `(σ, 1)`.

LaTeX: `\label{prop:transfer-element-identities}`
-/

namespace QOU.DynamicsOfTheVacuum.TransferElements

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `σ − h` is a two-sided inverse of `σ` when `σ² = hσ + 1`. -/
theorem transfer_pp_nn (h : R) (σ : A)
    (hσ : σ ^ 2 = algebraMap R A h * σ + 1) :
    σ * (σ - algebraMap R A h) = 1 ∧ (σ - algebraMap R A h) * σ = 1 := by
  have hc : σ * algebraMap R A h = algebraMap R A h * σ := (Algebra.commutes h σ).symm
  constructor
  · rw [mul_sub, hc, ← sq, hσ]; abel
  · rw [sub_mul, ← sq, hσ]; abel

/-- `(2σ − h)² = h² + 4` when `σ² = hσ + 1`. -/
theorem transfer_pn_sq (h : R) (σ : A)
    (hσ : σ ^ 2 = algebraMap R A h * σ + 1) :
    (2 * σ - algebraMap R A h) ^ 2 = algebraMap R A (h ^ 2 + 4) := by
  have hc : σ * algebraMap R A h = algebraMap R A h * σ := (Algebra.commutes h σ).symm
  have e : (2 * σ - algebraMap R A h) ^ 2
      = 4 * σ ^ 2 - 4 * (algebraMap R A h * σ) + algebraMap R A h ^ 2 := by
    rw [sq, sq]; noncomm_ring; rw [hc]; abel
  rw [e, hσ, map_add, map_pow, map_ofNat]; simp only [mul_add, mul_one]; abel

/-- With `h = q − q⁻¹` for a unit `q`: `h² + 4 = (q + q⁻¹)²`. -/
theorem sq_add_four (q : Rˣ) :
    ((q : R) - ↑q⁻¹) ^ 2 + 4 = ((q : R) + ↑q⁻¹) ^ 2 := by
  have : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  linear_combination (-4 : R) * this

/-- **prop:transfer-element-identities**: for `σ² = hσ + 1` with `h = q − q⁻¹`,
`σ(σ − h) = (σ − h)σ = 1` and `(2σ − h)² = (q + q⁻¹)²`. -/
theorem transfer_element_identities (q : Rˣ) (σ : A)
    (hσ : σ ^ 2 = algebraMap R A ((q : R) - ↑q⁻¹) * σ + 1) :
    (σ * (σ - algebraMap R A ((q : R) - ↑q⁻¹)) = 1 ∧
      (σ - algebraMap R A ((q : R) - ↑q⁻¹)) * σ = 1) ∧
    (2 * σ - algebraMap R A ((q : R) - ↑q⁻¹)) ^ 2
      = algebraMap R A (((q : R) + ↑q⁻¹) ^ 2) := by
  refine ⟨transfer_pp_nn _ σ hσ, ?_⟩
  rw [transfer_pn_sq _ σ hσ, sq_add_four]

end QOU.DynamicsOfTheVacuum.TransferElements
