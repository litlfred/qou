import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Tactic

/-!
# The scalar equation of the Birkhoff–Guenther reduction: `Convergent.bound`

A step of `Convergent`.

Archimedean step: T2 Convergent.bound
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open Filter Topology

variable {R E : Type*} [NormedCommRing R] [NormedAddCommGroup E] [Module R E] [IsBoundedSMul R E]

/-- Coefficients of a convergent Laurent series with values in `E`. -/
def Convergent (X : ℤ → E) : Prop :=
    (∃ N, ∀ n < N, X n = 0) ∧ ∃ C r : ℝ, 0 < r ∧ ∀ n, ‖X n‖ ≤ C * r ^ n

omit [Module R E] [IsBoundedSMul R E] in
/-- The bound may be taken with a larger ratio. -/
theorem Convergent.bound {X : ℤ → E} (h : Convergent X) : ∃ r₀ : ℝ, 0 < r₀ ∧ ∀ r, r₀ ≤ r →
    ∃ C, 0 ≤ C ∧ ∀ n, ‖X n‖ ≤ C * r ^ n := by
  obtain ⟨⟨N, hN⟩, C, r₀, h0, hC⟩ := h
  refine ⟨r₀, h0, fun r hr => ?_⟩
  have hr0 : 0 < r := h0.trans_le hr
  refine ⟨|C| * (r₀ / r) ^ N, by positivity, fun n => ?_⟩
  rcases lt_or_ge n N with hn | hn
  · rw [hN n hn, norm_zero]; positivity
  · have h1 : (r₀ / r) ^ n ≤ (r₀ / r) ^ N :=
      zpow_le_zpow_right_of_le_one₀ (by positivity) ((div_le_one hr0).2 hr) hn
    calc ‖X n‖ ≤ |C| * r₀ ^ n := (hC n).trans (by gcongr; exact le_abs_self C)
      _ = |C| * (r₀ / r) ^ n * r ^ n := by rw [div_zpow]; field_simp
      _ ≤ _ := by gcongr

end MathlibExt.BirkhoffGuenther
