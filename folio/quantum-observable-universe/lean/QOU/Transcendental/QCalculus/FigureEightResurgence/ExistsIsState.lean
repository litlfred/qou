import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import QOU.Transcendental.MathlibExt.FaddeevStateExtension
import Mathlib.Analysis.Analytic.Uniqueness

/-!
# Existence and uniqueness of the extension

One step of the chain in `FigureEightResurgence.lean`.

Existence is the theorem on the state integral. For uniqueness, two extensions agree on a strip in `ζ`.

Archimedean step: T3 exists_isState
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The analytic extension of the state integral exists, and it is unique.** -/
theorem exists_isState : ∃ G : ℂ → ℂ → ℂ, IsState G ∧
    ∀ G' : ℂ → ℂ → ℂ, IsState G' → ∀ ζ b : ℂ, 0 < b.re → G' ζ b = G ζ b := by
  obtain ⟨G, h1, h2⟩ := Complex.Faddeev.exists_state_extension
  refine ⟨G, ⟨h1, h2⟩, fun G' hG' ζ b hb => ?_⟩
  have a : ∀ H : ℂ → ℂ → ℂ, IsState H → AnalyticOnNhd ℂ (fun z => H z b) univ := fun H hH z _ =>
    AnalyticAt.fun_comp (g := fun p : ℂ × ℂ => H p.1 p.2) (f := fun z : ℂ => (z, b)) (hH.ana z b hb)
      (analyticAt_id.prod analyticAt_const)
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  have hbi : 0 < b⁻¹.re := by rw [inv_re]; have := normSq_pos.2 hb0; positivity
  have w : 0 < Complex.Faddeev.stripWidth b := by
    unfold Complex.Faddeev.stripWidth
    have := lt_min hb hbi
    rw [add_re]; positivity
  have near : (fun z => G' z b) =ᶠ[𝓝 0] fun z => G z b := by
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) w] with z hz
    rw [mem_ball_zero_iff] at hz
    have hz' := (abs_re_le_norm z).trans_lt hz
    rw [hG'.eq z b hb hz', h2 z b hb hz']
  exact congrFun (AnalyticOnNhd.eq_of_eventuallyEq (a G' hG') (a G ⟨h1, h2⟩) near) ζ

end QOU.QCalculus.FigureEightResurgence
