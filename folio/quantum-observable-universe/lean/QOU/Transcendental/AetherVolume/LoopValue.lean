import QOU.Transcendental.AetherVolume.RealShape

/-!
# For which loop values a cell has volume

* `volume_eq_zero_iff`: for real `d` the volume at a root of `x² - d x + 1` is zero exactly when `d² ≥ 4`. So at `d = q + q⁻¹` with `q` real the cell is
  flat.

Archimedean step: T3 `volume_eq_zero_iff`
-/

set_option autoImplicit false

namespace QOU.AetherVolume

open BlochWignerLobachevsky

/-- **For real loop value `d` the cell is flat exactly when `d² ≥ 4`.** -/
theorem volume_eq_zero_iff {d : ℝ} {x : ℂ} (h : x ^ 2 - d * x + 1 = 0) : BlochWigner_lob x = 0 ↔ 4 ≤ d ^ 2 := by
  rw [volume_eq_zero_iff_real]
  have h1 := congrArg Complex.re h
  have h2 := congrArg Complex.im h
  simp [pow_two] at h1 h2
  constructor
  · intro h0
    rw [h0] at h1
    nlinarith [sq_nonneg (2 * x.re - d)]
  · intro hd
    by_contra h0
    have h3 : 2 * x.re = d := mul_right_cancel₀ h0 (by linarith)
    have := mul_self_pos.2 h0
    nlinarith

end QOU.AetherVolume
