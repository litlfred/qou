import Mathlib.Algebra.Algebra.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# Spin 1/2 strands: the corner factor of a loop

A spin 1/2 strand that hops along the unit vector `e` carries the projector `P_e = (1 + e·γ)/2`. A
closed walk then carries the trace of a product of such projectors, and that trace has either sign. The
ceiling `QOU.StandardModel.ChargedLoopBound.one_loop_ceiling` takes the sizes of the loop weights, so its
size depends on how fast the sizes grow with the length of the walk.

* `projector_sandwich`: if `g² = g'² = 1` and `g g' + g' g = 2c`, then `P Q P = ((1 + c)/2) P` for
  `P = (1 + g)/2`, `Q = (1 + g')/2`. Over a Clifford algebra `c = e·e'`, so a corner between `e` and
  `e'` shrinks the size of the walk by `√((1 + e·e')/2)`, and a step straight back (`c = -1`) gives zero.
* `cornerRowSum_bounds`: on the lattice `A₄*` the sizes of one step summed over the nine allowed next
  directions add up to `1 + 4√(3/8) + 4√(5/8)`, which lies between `6.61` and `6.62`. The signed sum of
  one step is `5`, the value at which the gap closes. So a bound by sizes of single walks is finite only
  when the diagonal term `δ` exceeds about `6.61`.

No measured value enters.

Archimedean step: the square roots in `cornerRowSum`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.SpinorLoopCeiling

section Sandwich

variable {K A : Type*} [Field K] [Ring A] [Algebra K A]

/-- **A corner between two hops.** For `g² = g'² = 1` with anticommutator `2c`, the projectors
`P = (1 + g)/2` and `Q = (1 + g')/2` satisfy `P Q P = ((1 + c)/2) P`. -/
theorem projector_sandwich (h2 : (2 : K) ≠ 0) (g g' : A) (c : K) (hg : g * g = 1)
    (hac : g * g' + g' * g = (2 * c) • (1 : A)) :
    ((2 : K)⁻¹ • (1 + g)) * ((2 : K)⁻¹ • (1 + g')) * ((2 : K)⁻¹ • (1 + g))
      = ((1 + c) / 2) • ((2 : K)⁻¹ • (1 + g)) := by
  have hgg : g * g' * g = (2 * c) • g - g' := by
    have : g' * g = (2 * c) • (1 : A) - g * g' := by rw [← hac]; abel
    calc g * g' * g = g * (g' * g) := by rw [mul_assoc]
      _ = g * ((2 * c) • (1 : A) - g * g') := by rw [this]
      _ = (2 * c) • g - g' := by rw [mul_sub, mul_smul_comm, mul_one, ← mul_assoc, hg, one_mul]
  have key : (1 + g) * (1 + g') * (1 + g) = (2 + 2 * c) • (1 + g) := by
    have e : (1 + g) * (1 + g') * (1 + g)
        = 1 + g + g' + g * g' + (g + g * g) + (g' * g + g * g' * g) := by
      simp only [mul_add, add_mul, one_mul, mul_one, mul_assoc]; abel
    have hc' : g' * g = (2 * c) • (1 : A) - g * g' := by rw [← hac]; abel
    rw [e, hg, hc', hgg]
    simp only [add_smul, smul_add, mul_smul, two_smul]
    module
  simp only [smul_mul_smul_comm, key, smul_smul]
  congr 1
  field_simp

/-- **A step straight back gives zero.** -/
theorem projector_backtrack (g : A) (hg : g * g = 1) :
    ((2 : K)⁻¹ • (1 + g)) * ((2 : K)⁻¹ • (1 + -g)) = 0 := by
  rw [smul_mul_smul_comm]
  have : (1 + g) * (1 + -g) = 0 := by
    simp only [mul_add, add_mul, one_mul, mul_one, mul_neg, hg]; abel
  rw [this, smul_zero]

end Sandwich

section RowSum

/-- The sizes of one step on `A₄*`, summed over the nine directions after a given one: one straight
on, four at `e·e' = -1/4`, four at `e·e' = 1/4`. -/
noncomputable def cornerRowSum : ℝ := 1 + 4 * Real.sqrt (3 / 8) + 4 * Real.sqrt (5 / 8)

/-- The corner factor `√((1 + c)/2)` at `c = ∓1/4`. -/
theorem corner_values : Real.sqrt ((1 + (-1 / 4 : ℝ)) / 2) = Real.sqrt (3 / 8) ∧
    Real.sqrt ((1 + (1 / 4 : ℝ)) / 2) = Real.sqrt (5 / 8) := by
  constructor <;> congr 1 <;> norm_num

theorem cornerRowSum_bounds : 6.61 < cornerRowSum ∧ cornerRowSum < 6.62 := by
  have a1 : (0.6123 : ℝ) < Real.sqrt (3 / 8) := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have a2 : Real.sqrt (3 / 8) < 0.6124 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have b1 : (0.7905 : ℝ) < Real.sqrt (5 / 8) := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have b2 : Real.sqrt (5 / 8) < 0.7906 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  unfold cornerRowSum
  constructor <;> linarith

/-- The sizes grow faster than the signed sum, whose rate `5` is where the gap closes. -/
theorem five_lt_cornerRowSum : (5 : ℝ) < cornerRowSum := by
  linarith [cornerRowSum_bounds.1]

end RowSum

end QOU.StandardModel.SpinorLoopCeiling
