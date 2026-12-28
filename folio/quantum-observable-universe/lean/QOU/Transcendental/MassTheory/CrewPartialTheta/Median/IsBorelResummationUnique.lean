import QOU.Transcendental.MassTheory.CrewPartialTheta.FormalSeries

/-!
# `IsBorelResummation.unique`

A step of `Median`.

Archimedean step: T2 IsBorelResummation.unique
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- `s` is the Borel sum at `x` of the series `φ` in `1/x`, along the ray of angle `ε`:
`s = a_0 + ∫_0^{e^{iε}∞} e^{-px} G(p) dp`, where `G` continues the Borel transform along the ray. -/
def IsBorelResummation (φ : PowerSeries ℂ) (ε : ℝ) (x s : ℂ) : Prop :=
  ∃ G : ℂ → ℂ, HasGerm (borelSeries φ) G ∧ (∀ t : ℝ, 0 ≤ t → AnalyticAt ℂ G (t * exp (ε * I))) ∧
    IntegrableOn (fun t : ℝ => exp (-(exp (ε * I) * x * t)) * G (t * exp (ε * I)) * exp (ε * I))
      (Ioi 0) ∧
    s = PowerSeries.coeff 0 φ + ∫ t in Ioi (0 : ℝ),
      exp (-(exp (ε * I) * x * t)) * G (t * exp (ε * I)) * exp (ε * I)

/-- `v` is the median resummation at `x` of the series `φ` in `1/x`: the mean of the Borel sums
which pass the singular points on the positive axis on the left and on the right. -/
def IsMedianResummation (φ : PowerSeries ℂ) (x v : ℂ) : Prop :=
  ∃ sp sm : ℂ, (∀ᶠ ε in 𝓝[>] (0 : ℝ), IsBorelResummation φ ε x sp) ∧
    (∀ᶠ ε in 𝓝[>] (0 : ℝ), IsBorelResummation φ (-ε) x sm) ∧ v = (sp + sm) / 2

theorem IsBorelResummation.unique {φ : PowerSeries ℂ} {ε : ℝ} {x s s' : ℂ}
    (h : IsBorelResummation φ ε x s) (h' : IsBorelResummation φ ε x s') : s = s' := by
  obtain ⟨B, hg, ha, -, rfl⟩ := h
  obtain ⟨B', hg', ha', -, rfl⟩ := h'
  have hgerm : B =ᶠ[𝓝 0] B' := by
    filter_upwards [hg.2, hg'.2] with u h1 h2 using h1.unique h2
  have hpre : IsPreconnected ((fun t : ℝ => (t : ℂ) * exp (ε * I)) '' Ici 0) :=
    isPreconnected_Ici.image _ (by fun_prop : Continuous fun t : ℝ =>
      (t : ℂ) * exp (ε * I)).continuousOn
  have heq := AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq (f := B) (g := B') (𝕜 := ℂ)
    (z₀ := 0) (by rintro _ ⟨t, ht, rfl⟩; exact ha t ht) (by rintro _ ⟨t, ht, rfl⟩; exact ha' t ht)
    hpre ⟨0, mem_Ici.2 le_rfl, by simp⟩ hgerm
  congr 1
  refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
  have h1 : B (t * exp (ε * I)) = B' (t * exp (ε * I)) := heq ⟨t, mem_Ici.2 (le_of_lt ht), rfl⟩
  simp only [h1]

end MathlibExt.PartialTheta
