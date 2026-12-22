import QOU.Transcendental.Knot.MilnorCrofton.LuneFZero
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.Knot.FenchelPolygon
import QOU.Transcendental.Knot.MilnorCrofton.RotLinInner
import QOU.Transcendental.Knot.MilnorCrofton.RotApply

/-!
# `MilnorCrofton`, step 25 of 30: `luneVol_dir_dir`

Split from `QOU.Transcendental.Knot.MilnorCrofton` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 luneVol_dir_dir
-/

namespace QOU.Transcendental.Knot.MilnorCrofton
open MeasureTheory InnerProductGeometry Real
open QOU.Transcendental.Knot.FenchelPolygon
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
section Volume
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
section Plane
variable {e₁ e₂ : V} (h₁ : ‖e₁‖ = 1) (h₂ : ‖e₂‖ = 1) (h₁₂ : ⟪e₁, e₂⟫ = 0)

include h₁ h₂ h₁₂ in
/-- Rotating by `t` carries the lune `(dir t, dir (t + s))` to `(e₁, dir s)`. -/
theorem luneVol_dir_dir (t s : ℝ) :
    luneVol (dir e₁ e₂ t) (dir e₁ e₂ (t + s)) = luneF e₁ e₂ s := by
  rw [luneF, ← luneVol_preimage (rot h₁ h₂ h₁₂ t), rot_symm_dir h₁ h₂ h₁₂]
  congr 1
  have := rot_symm_dir h₁ h₂ h₁₂ t 0
  rwa [add_zero, dir_zero] at this
end Plane
end Volume
end QOU.Transcendental.Knot.MilnorCrofton
