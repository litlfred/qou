import QOU.Transcendental.MathlibExt.StateAxis.BentEq
import QOU.Transcendental.MathlibExt.StateAxis.BentLow
import QOU.Transcendental.MathlibExt.StateAxis.BentHigh
import QOU.Transcendental.MathlibExt.StateAxis.BentSeg
import QOU.Transcendental.MathlibExt.StateAxis.BentLeft
import QOU.Transcendental.MathlibExt.StateAxis.BentRight
import QOU.Transcendental.MathlibExt.StateAxis.KernelLower
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The size of the state integral at zeta = -1/b on the imaginary axis

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 bent_le
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open Complex.Faddeev in
/-- **The state integral of `5₂` at `ζ = −1/b` for `b² = it`** is at most a multiple of `(Re b)⁻¹ e^{M/t}`, where `M` is the value of
the exponent at the saddle `−1 + ic` on the line `Re z = −1`. -/
theorem bent_le {G : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) {c : ℝ} (c0 : 0.257 < c) (c1 : c < 0.2745)
    (crit : upperDer 2 (-1) (-1 + c * I) = 0) : ∃ C : ℝ, ∀ (t : ℝ) (b : ℂ), 0 < t → 2 * Real.pi * t ≤ 1 → 0 < b.re →
      b ^ 2 = t * I → ‖G (-b⁻¹) b‖ ≤ C * (b.re⁻¹ * Real.exp (upper 2 (-1) (-1 + c * I) / t)) := by
  have pi := Real.pi_pos
  obtain ⟨M, hM⟩ : ∃ M, M = upper 2 (-1) (-1 + c * I) := ⟨_, rfl⟩
  obtain ⟨K, hK⟩ : ∃ K, K = Real.exp 54 + 8 * Real.exp 49 := ⟨_, rfl⟩
  have K1 : Real.exp 54 ≤ K := by rw [hK]; linarith [Real.exp_pos 49]
  have K2 : 8 * Real.exp 49 ≤ K := by rw [hK]; linarith [Real.exp_pos 54]
  have K0 : 0 < K := (Real.exp_pos 54).trans_le K1
  refine ⟨K * Real.exp 1 * 11, fun t b ht t1 hr hb => ?_⟩
  rw [← hM]
  have tt : t ≤ 1 / 6 := by nlinarith [Real.pi_gt_d2]
  obtain ⟨eb, et⟩ := axis_root ht hb
  obtain ⟨h₁, e1⟩ : ∃ h₁, h₁ = (t + c - 1 / 2) / (4 * b.re) := ⟨_, rfl⟩
  obtain ⟨h₂, e2⟩ : ∃ h₂, h₂ = (t + c) / (4 * b.re) := ⟨_, rfl⟩
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  rw [bent_eq hG ht t1 hr hb (by linarith) (by linarith) e1 e2, Complex.HalfStrip.broken]
  have ker : ∀ w : ℂ, powKernel 2 1 b 0 w * exp (-(2 * Real.pi * I * b⁻¹) * w) = powKernel 2 1 b (((-1 : ℝ) : ℂ) / b) w := by
    intro w
    rw [powKernel, powKernel, mul_zero, zero_mul, exp_zero, mul_one]; congr 2; push_cast; ring
  simp only [ker]
  obtain ⟨R, hR⟩ : ∃ R, R = Real.exp (M / t) := ⟨_, rfl⟩
  have R0 : 0 < R := hR ▸ Real.exp_pos _
  have p1 := (bent_low c0 c1 crit le_rfl (by linarith) hK (by simpa using hM) ht t1 hr hb e1 e2).2
  have p2 := bent_high c0 c1 crit le_rfl (by norm_num) hK (by simpa using hM) ht t1 hr hb e1 e2
  have p3 := bent_seg c0 c1 crit le_rfl (by norm_num) hK (by simpa using hM) ht t1 hr hb e1 e2
  rw [zero_div, sub_zero] at p1 p3
  rw [← hR] at p1 p2 p3 ⊢
  have hr' := hr
  obtain ⟨β, hβ⟩ : ∃ β, β = b.re := ⟨_, rfl⟩
  rw [← hβ] at p1 p2 p3 hr ⊢
  refine (norm_add₃_le.trans (add_le_add (add_le_add p1 p2) p3)).trans ?_
  have o : 1 ≤ Real.exp 1 := Real.one_le_exp zero_le_one
  have q : K * R * (8 * β)⁻¹ ≤ K * Real.exp 1 * R * (8 * β)⁻¹ := by
    have : K * 1 ≤ K * Real.exp 1 := by gcongr
    rw [mul_one] at this
    gcongr
  refine (add_le_add le_rfl q).trans ?_
  have : K * Real.exp 1 * R * (2 * β)⁻¹ + K * Real.exp 1 * R * (10 * β⁻¹) + K * Real.exp 1 * R * (8 * β)⁻¹ =
      K * Real.exp 1 * (1 / 2 + 10 + 1 / 8) * (β⁻¹ * R) := by rw [mul_inv, mul_inv]; ring
  rw [this]
  gcongr
  norm_num

end Complex.StateAxis
