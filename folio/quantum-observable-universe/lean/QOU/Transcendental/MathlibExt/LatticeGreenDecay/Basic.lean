import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Pairing and square length on `ℝ^ι`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 sq_linear_le
-/

set_option autoImplicit false

namespace LatticeGreenDecay

variable {ι : Type*} [Fintype ι]

/-- The pairing of a lattice vector with a real vector. -/
def dot (e : ι → ℤ) (k : ι → ℝ) : ℝ := ∑ i, (e i : ℝ) * k i

/-- The square length. -/
def sq (k : ι → ℝ) : ℝ := ∑ i, k i ^ 2

theorem dot_add (e f : ι → ℤ) (k : ι → ℝ) : dot (e + f) k = dot e k + dot f k := by
  simp [dot, add_mul, Finset.sum_add_distrib]

@[simp] theorem dot_neg (e : ι → ℤ) (k : ι → ℝ) : dot (-e) k = -dot e k := by simp [dot]

@[simp] theorem dot_zero_left (k : ι → ℝ) : dot 0 k = 0 := by simp [dot]

@[simp] theorem dot_zero_right (e : ι → ℤ) : dot e 0 = 0 := by simp [dot]

theorem sq_nonneg' (k : ι → ℝ) : 0 ≤ sq k := Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem sq_pos {k : ι → ℝ} (hk : k ≠ 0) : 0 < sq k := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hk
  exact Finset.sum_pos' (fun _ _ => sq_nonneg _) ⟨i, Finset.mem_univ _, by
    have : k i ≠ 0 := hi
    positivity⟩

@[fun_prop] theorem continuous_dot (e : ι → ℤ) : Continuous (dot e) := by unfold dot; fun_prop

@[fun_prop] theorem continuous_sq : Continuous (sq : (ι → ℝ) → ℝ) := by unfold sq; fun_prop

/-- Cauchy–Schwarz. -/
theorem dot_sq_le (e : ι → ℤ) (k : ι → ℝ) : dot e k ^ 2 ≤ sq (fun i => (e i : ℝ)) * sq k :=
  Finset.sum_mul_sq_le_sq_mul_sq _ _ _

theorem norm_sq_le_sq (k : ι → ℝ) : ‖k‖ ^ 2 ≤ sq k := by
  have h : ‖k‖ ≤ √(sq k) := by
    rw [pi_norm_le_iff_of_nonneg (Real.sqrt_nonneg _)]
    intro i
    rw [Real.norm_eq_abs, ← Real.sqrt_sq_eq_abs]
    exact Real.sqrt_le_sqrt (Finset.single_le_sum (f := fun i => k i ^ 2)
      (fun _ _ => sq_nonneg _) (Finset.mem_univ i))
  calc ‖k‖ ^ 2 ≤ √(sq k) ^ 2 := by gcongr
    _ = sq k := Real.sq_sqrt (sq_nonneg' k)

theorem sq_le_norm_sq (k : ι → ℝ) : sq k ≤ Fintype.card ι * ‖k‖ ^ 2 := by
  calc sq k ≤ ∑ _i : ι, ‖k‖ ^ 2 := Finset.sum_le_sum fun i _ => by
        rw [← sq_abs, ← Real.norm_eq_abs]; gcongr; exact norm_le_pi_norm k i
    _ = _ := by simp

/-- A linear map of `ℝ^ι` is bounded for the square length. -/
theorem sq_linear_le (L : (ι → ℝ) →ₗ[ℝ] (ι → ℝ)) : ∃ B, 0 < B ∧ ∀ k, sq (L k) ≤ B * sq k := by
  set A := LinearMap.toContinuousLinearMap L
  refine ⟨Fintype.card ι * ‖A‖ ^ 2 + 1, by positivity, fun k => ?_⟩
  have h1 : ‖L k‖ ≤ ‖A‖ * ‖k‖ := A.le_opNorm k
  have h2 := sq_nonneg' k
  calc sq (L k) ≤ Fintype.card ι * ‖L k‖ ^ 2 := sq_le_norm_sq _
    _ ≤ Fintype.card ι * (‖A‖ * ‖k‖) ^ 2 := by gcongr
    _ = Fintype.card ι * ‖A‖ ^ 2 * ‖k‖ ^ 2 := by ring
    _ ≤ Fintype.card ι * ‖A‖ ^ 2 * sq k := by gcongr; exact norm_sq_le_sq k
    _ ≤ _ := by nlinarith

end LatticeGreenDecay
