import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Tactic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# QOU.Core.PLParamGeneric — the scalar side of the piecewise-linear parametrization

Over a commutative ordered ring `𝕜` with a `ℚ`-algebra structure and a floor, no field assumed:
the tent function `hatG`, the inverse `invN n = algebraMap ℚ 𝕜 (1/(n+1))`, the vertex times
`vtime n i = i · invN n`, and `exists_piece` (every `s ∈ [0,1)` is `(i + u)/N`). These statements
carry no vector space, so they are `T2`; the vector-valued `paramG` built on them lives in
`QOU.Core.PLPolygonParam` (`T3`, tracked). No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.PLParamGeneric

open Set Int

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The tent function `max 0 (1 - |x|)`. -/
def hatG (x : 𝕜) : 𝕜 := max 0 (1 - |x|)

lemma hatG_zero : hatG (0 : 𝕜) = 1 := by simp [hatG]

lemma hatG_of_one_le_abs {x : 𝕜} (h : 1 ≤ |x|) : hatG x = 0 := by
  simp only [hatG]
  exact max_eq_left (by linarith)

lemma hatG_of_mem_Icc {u : 𝕜} (h0 : 0 ≤ u) (h1 : u ≤ 1) : hatG u = 1 - u := by
  simp only [hatG, abs_of_nonneg h0]
  exact max_eq_right (by linarith)

lemma hatG_sub_one_of_mem_Icc {u : 𝕜} (h0 : 0 ≤ u) (h1 : u ≤ 1) : hatG (u - 1) = u := by
  simp only [hatG, abs_of_nonpos (by linarith : u - 1 ≤ 0)]
  rw [max_eq_right (by linarith)]
  ring

section Scalar
variable [FloorRing 𝕜] [Algebra ℚ 𝕜] (n : ℕ)

/-- `1 / N`, `N = n + 1`, as an element of the `ℚ`-algebra: no field is needed. -/
def invN : 𝕜 := algebraMap ℚ 𝕜 (1 / ((n : ℚ) + 1))

lemma mul_invN : ((n : 𝕜) + 1) * invN n = 1 := by
  have h : ((n : ℚ) + 1) * (1 / ((n : ℚ) + 1)) = 1 := by
    exact mul_one_div_cancel (by positivity)
  have := congrArg (algebraMap ℚ 𝕜) h
  simpa [invN, map_mul, map_add, map_natCast] using this

lemma natPos : (0 : 𝕜) < (n : 𝕜) + 1 := by positivity

lemma invN_pos : 0 < invN (𝕜 := 𝕜) n := by
  by_contra h
  push_neg at h
  have := mul_nonpos_of_nonneg_of_nonpos (natPos (𝕜 := 𝕜) n).le h
  rw [mul_invN] at this
  linarith

lemma N_mul_div {x : 𝕜} : ((n : 𝕜) + 1) * (x * invN n) = x := by
  rw [mul_left_comm, mul_invN, mul_one]

/-- The time of vertex `i`. -/
def vtime (i : Fin (n + 1)) : 𝕜 := (i : 𝕜) * invN n

/-- Every `s ∈ [0, 1)` lies on a piece: `s = (i + u)/N` with `0 ≤ u < 1`. -/
lemma exists_piece {s : 𝕜} (hs0 : 0 ≤ s) (hs1 : s < 1) :
    ∃ (i : Fin (n + 1)) (u : 𝕜), 0 ≤ u ∧ u < 1 ∧ s = ((i : 𝕜) + u) * invN n := by
  have hN := natPos (𝕜 := 𝕜) n
  set k := ⌊((n : 𝕜) + 1) * s⌋₊
  have hk : (k : 𝕜) ≤ ((n : 𝕜) + 1) * s := Nat.floor_le (by positivity)
  have hk' : ((n : 𝕜) + 1) * s < k + 1 := Nat.lt_floor_add_one _
  have hkn : k < n + 1 := by
    have : (k : 𝕜) < n + 1 := by nlinarith
    exact_mod_cast this
  refine ⟨⟨k, hkn⟩, ((n : 𝕜) + 1) * s - k, by linarith, by linarith, ?_⟩
  simp only
  rw [add_sub_cancel, mul_comm, ← mul_assoc, mul_comm (invN n), mul_invN, one_mul]

end Scalar

end QOU.Core.PLParamGeneric
