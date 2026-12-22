import QOU.Transcendental.BraidKnotOctonion.PLSampleGeom
import QOU.Core.PLSampleTimes
import QOU.Core.PLSampleGeneric
import QOU.Transcendental.BraidKnotOctonion.PLParamBiLip
import QOU.Transcendental.BraidKnotOctonion.PLParamBiLip.IsSimpleExistsParamSep
import BraidKnotOctonion.PLInscribed

/-!
# `PLSampleGeom`, step 2 of 3: `sep`

Split from `QOU.Transcendental.BraidKnotOctonion.PLSampleGeom` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sep
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set QOU.Core.PLParamGeneric
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace Polygon


namespace IsSample

variable {Q : Polygon ℝ E} {m : ℕ} {σ : Fin (m + 1) → ℝ} {γ Γ : ℝ} (hS : Q.IsSample σ γ Γ)
include hS


/-- **Non-adjacent sampled edges are separated.** -/
lemma sep (hm : 2 ≤ m) {c : ℝ}
    (hc : ∀ γ s t : ℝ, 0 ≤ γ → γ ≤ t - s → t - s ≤ 1 - γ → c * γ ≤ ‖Q.param s - Q.param t‖)
    (hγ : 0 ≤ γ) (k l : Fin (m + 1)) (hkl : k ≠ l) (h1 : l ≠ (Q.sampled hm σ).next k)
    (h2 : k ≠ (Q.sampled hm σ).next l) :
    ∀ a ∈ (Q.sampled hm σ).edge k, ∀ b ∈ (Q.sampled hm σ).edge l, c * γ ≤ ‖a - b‖ := by
  intro a ha b hb
  obtain ⟨x, hx0, hx1, rfl⟩ := hS.mem_edge_time hm ha
  obtain ⟨y, hy0, hy1, rfl⟩ := hS.mem_edge_time hm hb
  rcases lt_or_gt_of_ne hkl with h | h
  · obtain ⟨h3, h4⟩ := hS.time_sep hS.gap_ge h h1 h2 hx0 hx1 hy0 hy1
    exact hc γ x y hγ h3 h4
  · obtain ⟨h3, h4⟩ := hS.time_sep hS.gap_ge h h2 h1 hy0 hy1 hx0 hx1
    rw [norm_sub_rev]; exact hc γ y x hγ h3 h4


end IsSample
end Polygon
end QOU.MathlibExt.PL
