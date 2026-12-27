import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.DerivZeroOfEven

/-!
# `FormCTwoLoopIndependence`: `no_even_extension`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 no_even_extension
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- A function squeezed between two positive linear functions to the right of `0` is not the
restriction of an even function differentiable at `0`. -/
theorem no_even_extension {f : ℝ → ℝ} {m M δ : ℝ} (hm : 0 < m) (hδ : 0 < δ)
    (hf : ∀ x, 0 < x → x < δ → m * x ≤ f x ∧ f x ≤ M * x) :
    ¬ ∃ F : ℝ → ℝ, (∀ x, F (-x) = F x) ∧ DifferentiableAt ℝ F 0 ∧
      ∃ ε > 0, ∀ x, 0 < x → x < ε → F x = f x := by
  rintro ⟨F, he, hd, ε, hε, hFf⟩
  have hder : HasDerivAt F 0 0 := by
    have h := hd.hasDerivAt
    rwa [deriv_zero_of_even he h] at h
  have hev : ∀ᶠ x in 𝓝[>] (0 : ℝ), 0 < x ∧ x < δ ∧ x < ε := by
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Iio_mem_nhds hδ),
      nhdsWithin_le_nhds (Iio_mem_nhds hε)] with x h1 h2 h3 using ⟨h1, h2, h3⟩
  have hF0 : F 0 = 0 := by
    have h1 : Tendsto F (𝓝[>] 0) (𝓝 (F 0)) :=
      hd.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    have hlin : ∀ c : ℝ, Tendsto (fun x : ℝ => c * x) (𝓝[>] 0) (𝓝 0) := fun c => by
      have : Tendsto (fun x : ℝ => c * x) (𝓝 0) (𝓝 (c * 0)) :=
        (continuous_const.mul continuous_id).tendsto 0
      rw [mul_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    refine tendsto_nhds_unique h1 (tendsto_of_tendsto_of_tendsto_of_le_of_le' (hlin m) (hlin M)
      ?_ ?_)
    · filter_upwards [hev] with x hx
      rw [hFf x hx.1 hx.2.2]; exact (hf x hx.1 hx.2.1).1
    · filter_upwards [hev] with x hx
      rw [hFf x hx.1 hx.2.2]; exact (hf x hx.1 hx.2.1).2
  have hs := (hasDerivAt_iff_tendsto_slope.mp hder).mono_left
    (nhdsWithin_mono 0 (fun x (hx : 0 < x) => hx.ne' : Set.Ioi (0 : ℝ) ⊆ {0}ᶜ))
  have hlt := hs.eventually (Iio_mem_nhds hm)
  obtain ⟨x, hx, hxm⟩ := (hev.and hlt).exists
  have hsl : slope F 0 x = F x / x := by
    rw [slope_def_field, hF0, sub_zero, sub_zero]
  rw [hsl, hFf x hx.1 hx.2.2, div_lt_iff₀ hx.1] at hxm
  linarith [(hf x hx.1 hx.2.1).1]

end QOU.Archimedean.FormCTwoLoopIndependence
