import QOU.Transcendental.Zeta.CarlsonTheorem.CarlsonShifted
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.NormSGe

/-!
# `CarlsonTheorem`, step 15 of 15: `carlson`

Split from `QOU.Transcendental.Zeta.CarlsonTheorem` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `CarlsonTheorem.lean`, which holds step 1.

Archimedean step: T3 carlson
-/

open Complex Filter Topology Set Asymptotics Bornology
namespace QOU.Transcendental.Zeta.CarlsonTheorem
section Main

theorem carlson (F : ℂ → ℂ) (τ : ℝ) (hτ : τ < Real.pi)
    (hd : DifferentiableOn ℂ F {z | 0 < z.re}) (hc : ContinuousOn F {z | 0 ≤ z.re})
    (ht : ∃ C : ℝ, ∀ z : ℂ, 0 ≤ z.re → ‖F z‖ ≤ C * Real.exp (τ * ‖z‖))
    (h0 : ∀ n : ℕ, F n = 0) : ∀ z : ℂ, 0 ≤ z.re → F z = 0 := by
  obtain ⟨C, hC⟩ := ht
  set τ' := max τ 0
  have hτ'0 : 0 ≤ τ' := le_max_right _ _
  have hτ' : τ' < Real.pi := max_lt hτ Real.pi_pos
  set C' := |C| * Real.exp τ'
  have hC'0 : 0 ≤ C' := by positivity
  have hopen0 : IsOpen {z : ℂ | 0 < z.re} := isOpen_lt continuous_const continuous_re
  set f : ℂ → ℂ := fun w => F (w + 1) with hfdef
  have hfd : DifferentiableOn ℂ f {w | -1 < w.re} := by
    intro w hw
    have hw' : w + 1 ∈ {z : ℂ | 0 < z.re} := by
      simp only [mem_setOf_eq, add_re, one_re] at hw ⊢; linarith
    exact ((hd.differentiableAt (hopen0.mem_nhds hw')).comp w
      (differentiableAt_id.add_const 1)).differentiableWithinAt
  have hfb : ∀ w : ℂ, -1 ≤ w.re → ‖f w‖ ≤ C' * Real.exp (τ' * ‖w‖) := by
    intro w hw
    have h1 := hC (w + 1) (by simp only [add_re, one_re]; linarith)
    have h2 : ‖w + 1‖ ≤ ‖w‖ + 1 := by simpa using norm_add_le w 1
    calc ‖f w‖ = ‖F (w + 1)‖ := rfl
      _ ≤ C * Real.exp (τ * ‖w + 1‖) := h1
      _ ≤ |C| * Real.exp (τ * ‖w + 1‖) :=
          mul_le_mul_of_nonneg_right (le_abs_self C) (Real.exp_pos _).le
      _ ≤ |C| * Real.exp (τ' * (‖w‖ + 1)) := by
          refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (abs_nonneg C)
          calc τ * ‖w + 1‖ ≤ τ' * ‖w + 1‖ :=
                mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _)
            _ ≤ τ' * (‖w‖ + 1) := mul_le_mul_of_nonneg_left h2 hτ'0
      _ = C' * Real.exp (τ' * ‖w‖) := by rw [mul_add, mul_one, Real.exp_add]; ring
  have hf0 : ∀ n : ℕ, f n = 0 := fun n => by
    have := h0 (n + 1); push_cast at this; exact this
  have hz := carlson_shifted hC'0 hτ'0 hτ' hfd hfb hf0
  have han : AnalyticOnNhd ℂ F {z : ℂ | 0 < z.re} := hd.analyticOnNhd hopen0
  have hev : F =ᶠ[𝓝 (2 : ℂ)] 0 := by
    have hopen : IsOpen {z : ℂ | 1 < z.re} := isOpen_lt continuous_const continuous_re
    filter_upwards [hopen.mem_nhds (by simp : (2 : ℂ) ∈ {z : ℂ | 1 < z.re})] with z hz1
    have := hz (z - 1) (by
      show 0 ≤ (z - 1).re
      rw [sub_re, one_re]; linarith [show 1 < z.re from hz1])
    simpa [hfdef] using this
  have hpre : IsPreconnected {z : ℂ | 0 < z.re} := (convex_halfSpace_re_gt 0).isPreconnected
  have hEq := han.eqOn_zero_of_preconnected_of_eventuallyEq_zero hpre
    (by simp : (2 : ℂ) ∈ {z : ℂ | 0 < z.re}) hev
  have hEq' : EqOn F 0 {z : ℂ | 0 ≤ z.re} := by
    refine EqOn.of_subset_closure hEq hc continuousOn_const (fun z (hz : 0 < z.re) => (le_of_lt hz : 0 ≤ z.re)) ?_
    rw [closure_setOf_lt_re]
  intro z hz
  exact hEq' hz

end Main
end QOU.Transcendental.Zeta.CarlsonTheorem
