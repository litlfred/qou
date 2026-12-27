import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Asymptotics
import Mathlib.LinearAlgebra.QuadraticForm.IsometryEquiv
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation.TendstoGreenZero

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.GreenEquation`: `eq_green_iff`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology Set

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)
variable {W}

/-- **The Green function is the only solution of the Green equation that tends to zero.** -/
theorem eq_green_iff [DecidableEq ι] (W : Walk ℝ ι) (hd : 3 ≤ Fintype.card ι) (f : (ι → ℤ) → ℝ) :
    f = W.green ↔ (∀ x, ∑ y ∈ W.w.support, W.w y * (f x - f (x + y)) = if x = 0 then 1 else 0) ∧
      Tendsto f cofinite (𝓝 0) := by
  haveI : Nonempty ι := Fintype.card_pos_iff.1 (by omega)
  constructor
  · rintro rfl; exact ⟨W.laplacian_green hd, W.tendsto_green_zero hd⟩
  · rintro ⟨h1, h2⟩
    refine W.green_unique _ _ _ h1 (W.laplacian_green hd) fun a ha => ?_
    have h3 := (h2.sub (W.tendsto_green_zero hd)).abs
    rw [sub_zero, abs_zero] at h3
    have := h3.eventually_lt_const ha
    rw [eventually_cofinite] at this
    simpa using this

end Walk

end LatticeWalk.Decay
