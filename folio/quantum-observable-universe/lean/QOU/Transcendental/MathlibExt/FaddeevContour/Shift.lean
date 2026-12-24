/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExtensionAddInv

/-!
# The shift equations at every point that is not a pole

Archimedean step: T3 `extension_step`
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

variable {b c w : ℂ}

theorem ne_zero_of_re_pos (hb : 0 < b.re) : b ≠ 0 := by rintro rfl; simp at hb

theorem inv_re_pos (hb : 0 < b.re) : 0 < b⁻¹.re := by
  rw [inv_re]; have := normSq_pos.2 (ne_zero_of_re_pos hb); positivity

theorem not_pole_iff (hb : b ≠ 0) : ¬ Pole b w ↔ ∀ m n : ℕ, w * b ≠ -(m + n * (b * b)) := by
  simp only [Pole, not_exists]
  refine forall₂_congr fun m n => not_congr ⟨fun h => by rw [h]; field_simp, fun h => ?_⟩
  exact mul_right_cancel₀ hb (h.trans (by field_simp))

theorem analyticAt_extension' (hb : 0 < b.re) (hw : ¬ Pole b w) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => extension p.2 p.1) (w, b) :=
  analyticAt_extension hb ((not_pole_iff (ne_zero_of_re_pos hb)).1 hw)

theorem analyticAt_extension_left (hb : 0 < b.re) (hw : ¬ Pole b w) : AnalyticAt ℂ (extension b) w :=
  AnalyticAt.comp' (g := fun p : ℂ × ℂ => extension p.2 p.1) (f := fun v => (v, b)) (analyticAt_extension' hb hw)
    (by fun_prop)

theorem eventually_expMul_ne_one (hc : c ≠ 0) (w : ℂ) : ∀ᶠ v in 𝓝[≠] w, 1 - expMul c v ≠ 0 := by
  have hd : HasDerivAt (fun v => expMul c v) (expMul c w * (1 * (2 * Real.pi * I * c))) w :=
    ((hasDerivAt_id w).mul_const (2 * Real.pi * I * c)).cexp
  have := hd.eventually_ne (c := 1) (mul_ne_zero (exp_ne_zero _) (by rw [one_mul]; exact mul_ne_zero two_pi_I_ne_zero hc))
  exact this.mono fun v h => sub_ne_zero.2 h.symm

theorem Pole.of_step (hc : c = b ∨ c = b⁻¹) (h : Pole b (w + c)) : Pole b w := by
  obtain ⟨m, n, h⟩ := h
  rcases hc with rfl | rfl
  · exact ⟨m, n + 1, by push_cast; linear_combination h⟩
  · exact ⟨m + 1, n, by push_cast; linear_combination h⟩

theorem analyticAt_expMul (c w : ℂ) : AnalyticAt ℂ (expMul c) w := by unfold expMul; fun_prop

/-- **The two shift equations** `E(w + c) = (1 - e^{2πi c w}) E(w)`, `c = b` or `c = b⁻¹`, off the poles. -/
theorem extension_step (hb : 0 < b.re) (hc : c = b ∨ c = b⁻¹) (hw : ¬ Pole b w) :
    extension b (w + c) = (1 - expMul c w) * extension b w := by
  have hb0 := ne_zero_of_re_pos hb
  have hc0 : c ≠ 0 := by rcases hc with rfl | rfl; exacts [hb0, inv_ne_zero hb0]
  have h1 : ContinuousAt (fun v => extension b (v + c)) w :=
    ContinuousAt.comp' (f := fun v => v + c) (analyticAt_extension_left hb fun h => hw (h.of_step hc)).continuousAt (by fun_prop)
  have h2 : ContinuousAt (fun v => (1 - expMul c v) * extension b v) w :=
    (continuousAt_const.sub (analyticAt_expMul c w).continuousAt).mul (analyticAt_extension_left hb hw).continuousAt
  refine tendsto_nhds_unique (l := 𝓝[≠] w) (h1.tendsto.mono_left nhdsWithin_le_nhds)
    ((h2.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_)
  filter_upwards [eventually_expMul_ne_one hc0 w] with v hv
  rcases hc with rfl | rfl
  exacts [(extension_add hb hv).symm, (extension_add_inv hb hv).symm]

end Complex.Faddeev
