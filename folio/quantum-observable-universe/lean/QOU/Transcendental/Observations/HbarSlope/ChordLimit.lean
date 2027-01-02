import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The chord slope in `ħ` tends to the volume

A sequence is only given at the points `ħ = τ/N`, so its slope in `ħ` is the slope of the chord between
neighbours (`chordSlope`). If `L N - N V/τ` has a limit, `-ħ²` times the chord slope tends to `V`.

Archimedean step: T2 tendsto_neg_sq_mul_chordSlope

LaTeX label: `prop:hbar-slope-limit`
-/

set_option autoImplicit false

open Filter Topology

namespace QOU.Observations.HbarSlope

/-- The slope of the chord of `L` between the consecutive points `ħ = τ/N` and `τ/(N+1)`. -/
noncomputable def chordSlope (τ : ℝ) (L : ℕ → ℝ) (N : ℕ) : ℝ :=
  (L (N + 1) - L N) / (τ / (N + 1 : ℕ) - τ / N)

theorem tendsto_neg_sq_mul_chordSlope {τ V c : ℝ} (hτ : τ ≠ 0) {L : ℕ → ℝ}
    (h : Tendsto (fun N : ℕ => L N - N * V / τ) atTop (𝓝 c)) :
    Tendsto (fun N : ℕ => -(τ / N) ^ 2 * chordSlope τ L N) atTop (𝓝 V) := by
  have hd : Tendsto (fun N : ℕ => L (N + 1) - L N) atTop (𝓝 (V / τ)) := by
    have := ((h.comp (tendsto_add_atTop_nat 1)).sub h).add_const (V / τ)
    simp only [sub_self, zero_add] at this
    refine this.congr fun N => ?_
    simp only [Function.comp_apply]; push_cast; ring
  have hr : Tendsto (fun N : ℕ => 1 + 1 / (N : ℝ)) atTop (𝓝 1) := by
    simpa using tendsto_one_div_atTop_nhds_zero_nat.const_add (1 : ℝ)
  have := (hr.mul hd).const_mul τ
  rw [one_mul, mul_div_cancel₀ _ hτ] at this
  refine this.congr' ((eventually_gt_atTop 0).mono fun N hN => ?_)
  have hN' : (N : ℝ) ≠ 0 := by positivity
  have hN1 : (N : ℝ) + 1 ≠ 0 := by positivity
  unfold chordSlope
  have e : τ / ((N + 1 : ℕ) : ℝ) - τ / N = -(τ / (N * (N + 1))) := by
    push_cast; field_simp; ring
  show _ = -(τ / (N : ℝ)) ^ 2 * ((L (N + 1) - L N) / (τ / ((N + 1 : ℕ) : ℝ) - τ / N))
  rw [e]; field_simp

end QOU.Observations.HbarSlope
