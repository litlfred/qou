import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid

/-!
# `IsUnitary.abs_quat_lt`

The first coordinate of a unitary element is less than `1`, except for `±1`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- The first coordinate of a unitary element is less than `1`, except for `±1`. -/
theorem IsUnitary.abs_quat_lt {g : SL2C} (h : IsUnitary g) (h1 : ¬ SameFrame g 1) : |quat g 0| < 1 := by
  have h2 := h.dot_quat
  simp only [dot] at h2
  by_contra hc
  have h3 : 1 ≤ quat g 0 ^ 2 := by rw [← sq_abs]; exact one_le_pow₀ (not_lt.1 hc)
  have h4 : quat g 1 = 0 ∧ quat g 2 = 0 ∧ quat g 3 = 0 := by
    refine ⟨?_, ?_, ?_⟩ <;> refine pow_eq_zero_iff (two_ne_zero) |>.1 ?_ <;>
      nlinarith [sq_nonneg (quat g 1), sq_nonneg (quat g 2), sq_nonneg (quat g 3)]
  have h5 : quat g 0 ^ 2 = 1 := by rw [h4.1, h4.2.1, h4.2.2] at h2; linear_combination h2
  have h6 : ∀ {g : SL2C}, IsUnitary g → quat g 0 = 1 → quat g 1 = 0 → quat g 2 = 0 → quat g 3 = 0 → g = 1 := fun {g} hg a b c d =>
    hg.ext_quat IsUnitary.one (by rw [quat_one]; funext i; fin_cases i <;> [exact a; exact b; exact c; exact d])
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 (h5.trans (one_pow 2).symm) with h7 | h7
  · exact h1 (Or.inl (h6 h h7 h4.1 h4.2.1 h4.2.2))
  · refine h1 (Or.inr ?_)
    rw [← neg_neg g]
    exact congrArg _ (h6 h.neg (by simp [quat_neg, h7]) (by simp [quat_neg, h4.1]) (by simp [quat_neg, h4.2.1]) (by simp [quat_neg, h4.2.2]))

end QOU.HyperbolicVolume.Neumann
