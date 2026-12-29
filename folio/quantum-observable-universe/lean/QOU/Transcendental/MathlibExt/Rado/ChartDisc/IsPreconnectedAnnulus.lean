/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.GammaSubsetClosureD

/-!
# Chart discs on a surface modelled on `ℂ`: `isPreconnected_annulus`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `isPreconnected_annulus`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

/-- The open annulus `ρ < ‖z - c‖ < b` is connected: it is the image of a circle times an
interval. -/
theorem isPreconnected_annulus (c : ℂ) {ρ b : ℝ} (hρ : 0 ≤ ρ) :
    IsPreconnected (ball c b \ closedBall c ρ) := by
  have hS : IsConnected (sphere (0 : ℂ) 1) :=
    isConnected_sphere (by rw [Complex.rank_real_complex]; norm_num) 0 zero_le_one
  have hprod := (hS.isPreconnected.prod (isPreconnected_Ioo (a := ρ) (b := b)))
  have himg := hprod.image (fun p : ℂ × ℝ => c + (p.2 : ℂ) * p.1)
    (by fun_prop : Continuous fun p : ℂ × ℝ => c + (p.2 : ℂ) * p.1).continuousOn
  convert himg using 1
  ext z
  simp only [mem_diff, mem_ball, mem_closedBall, not_le, mem_image, mem_prod, mem_sphere_iff_norm,
    sub_zero, mem_Ioo, Prod.exists, dist_eq_norm]
  constructor
  · rintro ⟨hb, hr⟩
    have hne : z - c ≠ 0 := by
      intro h; rw [h, norm_zero] at hr; linarith
    refine ⟨(z - c) / (‖z - c‖ : ℂ), ‖z - c‖, ⟨?_, hr, hb⟩, ?_⟩
    · rw [norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 hne)]
    · field_simp [Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 hne)]
      ring
  · rintro ⟨w, t, ⟨hw, ht1, ht2⟩, rfl⟩
    have ht0 : 0 ≤ t := hρ.trans ht1.le
    have : ‖c + (t : ℂ) * w - c‖ = t := by
      rw [add_sub_cancel_left, norm_mul, hw, mul_one, Complex.norm_real, Real.norm_of_nonneg ht0]
    rw [this]; exact ⟨ht2, ht1⟩

end ChartDisc

end MathlibExt.Rado
