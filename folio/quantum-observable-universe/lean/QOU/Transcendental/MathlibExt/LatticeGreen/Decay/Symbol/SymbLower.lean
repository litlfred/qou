import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.SymbGeQuad

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `symb_lower`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

/-- **The symbol is at least a multiple of `|θ|²` on the zone.** -/
theorem symb_lower [DecidableEq ι] : ∃ c > 0, ∀ θ ∈ zone ι, c * sq θ ≤ W.symb θ := by
  obtain ⟨c, hc, h⟩ := W.quad_lower
  obtain ⟨δ, hδ, hs⟩ := W.symb_ge_quad
  have hK : IsCompact (zone ι ∩ {θ | δ ≤ ‖θ‖}) :=
    isCompact_zone.inter_right (isClosed_le continuous_const continuous_norm)
  obtain ⟨m, hm, hm'⟩ := exists_pos_le hK W.continuous_symb fun θ hθ =>
    W.symb_pos hθ.1 (by rintro rfl; have := hθ.2; simp at this; linarith)
  set D : ℝ := Fintype.card ι + 1
  have hD : 0 < D := by positivity
  have hsq (θ : ι → ℝ) : sq θ ≤ D * ‖θ‖ ^ 2 :=
    (sq_le θ).trans (mul_le_mul_of_nonneg_right (by simp [D]) (sq_nonneg _))
  refine ⟨min (2 / π ^ 2 * c / D) (m / (D * π ^ 2)), by positivity, fun θ hθ => ?_⟩
  rcases le_total ‖θ‖ δ with h1 | h1
  · calc _ ≤ 2 / π ^ 2 * c / D * (D * ‖θ‖ ^ 2) :=
        mul_le_mul (min_le_left _ _) (hsq θ) (sq_nonneg' θ) (by positivity)
      _ = 2 / π ^ 2 * (c * ‖θ‖ ^ 2) := by field_simp
      _ ≤ 2 / π ^ 2 * W.quad θ := mul_le_mul_of_nonneg_left (h θ) (by positivity)
      _ ≤ _ := hs θ h1
  · have h2 : ‖θ‖ ≤ π := (pi_norm_le_iff_of_nonneg pi_pos.le).2 fun i =>
      abs_le.2 (hθ i trivial)
    calc _ ≤ m / (D * π ^ 2) * (D * π ^ 2) :=
        mul_le_mul (min_le_right _ _) ((hsq θ).trans (mul_le_mul_of_nonneg_left
          (pow_le_pow_left₀ (norm_nonneg _) h2 2) hD.le)) (sq_nonneg' θ) (by positivity)
      _ = m := by field_simp
      _ ≤ _ := hm' θ ⟨hθ, h1⟩

end Walk

end LatticeWalk.Decay
