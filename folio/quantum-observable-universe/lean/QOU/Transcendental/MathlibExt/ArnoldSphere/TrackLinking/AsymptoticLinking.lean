import QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking.N1LinkingSubLe
import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# `TrackLinking`, step 23 of 23: `asymptotic_linking`

Split from `QOU.Transcendental.MathlibExt.ArnoldSphere.TrackLinking` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 asymptotic_linking
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
namespace Track
variable {G : MFlow μ} (Q : Track G) (P : ShortPaths)
variable [IsFiniteMeasure μ]

/-- **Asymptotic linking for a tracked flow.** -/
theorem asymptotic_linking (hF : Integrable Q.pair (μ.prod μ)) :
    ∃ lam : Ω × Ω → ℝ, Integrable lam (μ.prod μ) ∧
      ∫ p, lam p ∂(μ.prod μ) = ∫ p, Q.pair p ∂(μ.prod μ) ∧
      ∀ (P : ShortPaths) (M : ℝ≥0∞), M ≠ ⊤ → (∀ a b : E3, ∫⁻ ω, Q.seg P a b ω ∂μ ≤ M) →
      (∀ᶠ T in atTop ×ˢ atTop,
        Integrable (fun p => Q.linking P T.1 T.2 p / (T.1 * T.2)) (μ.prod μ)) ∧
      Tendsto (fun T : ℝ × ℝ => ∫ p, |Q.linking P T.1 T.2 p / (T.1 * T.2) - lam p| ∂(μ.prod μ))
        (atTop ×ˢ atTop) (𝓝 0) := by
  obtain ⟨lam, hlam, hint, hlim⟩ := exists_tendsto_avg₂ G.fst G.snd hF
  refine ⟨lam, hlam, hint, fun P M hMt hM => ?_⟩
  have hpos := (eventually_gt_atTop (0 : ℝ)).prod_mk (eventually_gt_atTop (0 : ℝ))
  have hKt : M * μ univ ≠ ⊤ := (ENNReal.mul_lt_top hMt.lt_top (measure_lt_top _ _)).ne
  have hct : P.B * (μ.prod μ) univ ≠ ⊤ :=
    (ENNReal.mul_lt_top P.B_ne.lt_top (measure_lt_top _ _)).ne
  let B : ℝ × ℝ → ℝ≥0∞ := fun T => ENNReal.ofReal (T.1 * T.2)⁻¹ *
    (M * μ univ * ENNReal.ofReal T.1 + M * μ univ * ENNReal.ofReal T.2 +
      P.B * (μ.prod μ) univ)
  have hB : ∀ T : ℝ × ℝ, 0 < T.1 → 0 < T.2 → B T < ⊤ := fun T _ _ =>
    ENNReal.mul_lt_top ENNReal.ofReal_lt_top (ENNReal.add_lt_top.2 ⟨ENNReal.add_lt_top.2
      ⟨ENNReal.mul_lt_top hKt.lt_top ENNReal.ofReal_lt_top,
        ENNReal.mul_lt_top hKt.lt_top ENNReal.ofReal_lt_top⟩, hct.lt_top⟩)
  have hb : Tendsto B (atTop ×ˢ atTop) (𝓝 0) := by
    set k := (M * μ univ).toReal
    set c := (P.B * (μ.prod μ) univ).toReal
    have i1 : Tendsto (fun T : ℝ × ℝ => T.1⁻¹) (atTop ×ˢ atTop) (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_fst
    have i2 : Tendsto (fun T : ℝ × ℝ => T.2⁻¹) (atTop ×ˢ atTop) (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_snd
    have h := ((i1.add i2).const_mul k).add ((i1.mul i2).const_mul c)
    simp only [add_zero, mul_zero] at h
    have h' := ENNReal.tendsto_ofReal h
    rw [ENNReal.ofReal_zero] at h'
    refine h'.congr' ?_
    filter_upwards [hpos] with T hT
    have h1 := hT.1
    have h2 := hT.2
    have hk0 : 0 ≤ k := ENNReal.toReal_nonneg
    have hc0 : 0 ≤ c := ENNReal.toReal_nonneg
    change _ = ENNReal.ofReal (T.1 * T.2)⁻¹ * _
    rw [← ENNReal.ofReal_toReal hKt, ← ENNReal.ofReal_toReal hct,
      ← ENNReal.ofReal_mul hk0, ← ENNReal.ofReal_mul hk0,
      ← ENNReal.ofReal_add (by positivity) (by positivity),
      ← ENNReal.ofReal_add (by positivity) hc0, ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    field_simp
    ring
  have hAi : ∀ T : ℝ × ℝ, 0 < T.1 ∧ 0 < T.2 → Integrable (Q.mean T.1 T.2) (μ.prod μ) :=
    fun T hT => integrable_avg _ (integrable_avg _ hF hT.2) hT.1
  have hlm : ∀ S T : ℝ, Measurable (Q.linking P S T) := fun S T => by
    have h : Q.linking P S T = fun p => ∫ q in Ioc 0 (S + 1) ×ˢ Ioc 0 (T + 1), Q.dens P S T p q :=
      funext (Q.linking_eq P S T)
    rw [h]
    exact ((Q.measurable_dens P S T).stronglyMeasurable.integral_prod_right').measurable
  have hLi : ∀ T : ℝ × ℝ, 0 < T.1 ∧ 0 < T.2 →
      Integrable (fun p => Q.linking P T.1 T.2 p / (T.1 * T.2)) (μ.prod μ) := by
    intro T hT
    have h1 : Integrable (fun p => Q.linking P T.1 T.2 p / (T.1 * T.2) - Q.mean T.1 T.2 p)
        (μ.prod μ) :=
      ⟨((hlm _ _).div_const _).aestronglyMeasurable.sub (hAi T hT).1,
        (Q.n1_linking_sub_le P hF hMt hM hT.1 hT.2).trans_lt (hB T hT.1 hT.2)⟩
    refine (h1.add (hAi T hT)).congr (Eventually.of_forall fun p => ?_)
    exact sub_add_cancel _ _
  have hn : Tendsto (fun T : ℝ × ℝ => n1 (μ.prod μ)
      fun p => Q.linking P T.1 T.2 p / (T.1 * T.2) - lam p) (atTop ×ˢ atTop) (𝓝 0) := by
    have hsum := hb.add hlim
    rw [add_zero] at hsum
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
      (Eventually.of_forall fun _ => zero_le _) ?_
    filter_upwards [hpos] with T hT
    refine (n1_triangle (h := Q.mean T.1 T.2) (hLi T hT).1 (hAi T hT).1).trans ?_
    exact add_le_add (Q.n1_linking_sub_le P hF hMt hM hT.1 hT.2) le_rfl
  refine ⟨hpos.mono hLi, ?_⟩
  have h := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp hn
  rw [ENNReal.toReal_zero] at h
  refine h.congr' ?_
  filter_upwards [hpos] with T hT
  exact (integral_norm_eq_lintegral_enorm ((hLi T hT).1.sub hlam.1)).symm

end Track


/-- Straight chords are a system of short paths. -/
noncomputable def chords : ShortPaths where
  c a b t := a + t • (b - a)
  w a b _ := b - a
  start a b := by simp
  finish a b := by simp
  measC := by fun_prop
  measW := by fun_prop
  deriv a b := Eventually.of_forall fun t _ => by
    simpa using ((hasDerivAt_id t).smul_const (b - a)).const_add a
  B := ENNReal.ofReal (1 / 2)
  B_ne := ENNReal.ofReal_ne_top
  bound a b a' b' := by
    have hm : Measurable fun q : ℝ × ℝ => ENNReal.ofReal
        |gauss (a + q.1 • (b - a)) (a' + q.2 • (b' - a')) (b - a) (b' - a')| :=
      (measurable_gauss.comp ((by fun_prop : Measurable fun q : ℝ × ℝ =>
        (a + q.1 • (b - a), a' + q.2 • (b' - a'))).prodMk
          (measurable_const (a := (b - a, b' - a'))))).norm.ennreal_ofReal
    simp only [Real.enorm_eq_ofReal_abs]
    refine (setLIntegral_le_lintegral _ _).trans ?_
    rw [Measure.volume_eq_prod, lintegral_prod_symm' _ hm]
    exact lintegral_lines_le _ _ _ _


end MathlibExt.ArnoldSphere
