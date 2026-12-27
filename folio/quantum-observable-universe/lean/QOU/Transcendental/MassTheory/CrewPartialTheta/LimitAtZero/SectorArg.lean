import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitAtZero.SectorIm

/-!
# Resurgence of partial theta series: the limit of the partial theta series at 0: `sector_arg`

A step of `LimitAtZero`.

Archimedean step: T2 sector_arg
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem sector_arg {δ : ℝ} (h0 : 0 < δ) (h1 : δ ≤ 1) {w : ℂ} (hw : w ∈ sector δ) :
    Real.arcsin δ ≤ w.arg ∧ w.arg ≤ π - Real.arcsin δ := by
  have hn : 0 < ‖w‖ := norm_pos_iff.2 hw.1
  have h2 : δ ≤ Real.sin w.arg := by
    rw [sin_arg, le_div_iff₀ hn]; exact hw.2
  have h3 : 0 ≤ w.arg := arg_nonneg_iff.2 (sector_im h0 hw).le
  have h4 := arg_le_pi w
  constructor
  · rcases le_or_gt w.arg (π / 2) with h | h
    · exact (Real.arcsin_le_iff_le_sin ⟨by linarith, h1⟩
        ⟨by linarith [Real.pi_pos], by linarith⟩).2 h2
    · linarith [Real.arcsin_le_pi_div_two δ]
  · rcases le_or_gt (π / 2) w.arg with h | h
    · have := (Real.arcsin_le_iff_le_sin (x := δ) (y := π - w.arg) ⟨by linarith, h1⟩
        ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩).2 (by rwa [Real.sin_pi_sub])
      linarith
    · linarith [Real.arcsin_le_pi_div_two δ]

end MathlibExt.PartialTheta
