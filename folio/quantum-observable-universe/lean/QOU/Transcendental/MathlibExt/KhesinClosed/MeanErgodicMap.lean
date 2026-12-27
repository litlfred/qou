import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap.IntegralBav

/-!
# The mean ergodic theorem in `L¹` for two measure-preserving maps

`μ` is a finite measure. For a measure-preserving map `φ` and integrable `f` the averages
`n⁻¹ ∑_{k<n} f (φᵏ x)` converge in `L¹(μ)` (`exists_tendsto_bav`). For two maps the double averages
converge as the two numbers tend to infinity independently (`exists_tendsto_bav₂`), and the limit
has the integral of `f`.

Archimedean step: T3 exists_tendsto_bav₂
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking
variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {φ : Ω → Ω} {f h : Ω → ℝ}
variable [IsFiniteMeasure μ]

/-- **Two maps.** The double averages converge in `L¹` as both numbers tend to infinity
independently, and the limit has the integral of `f`. -/
theorem exists_tendsto_bav₂ {ψ : Ω → Ω} (hφ : MeasurePreserving φ μ μ)
    (hψ : MeasurePreserving ψ μ μ) (hf : Integrable f μ) :
    ∃ Q : Ω → ℝ, Integrable Q μ ∧ ∫ x, Q x ∂μ = ∫ x, f x ∂μ ∧
      Tendsto (fun p : ℕ × ℕ => n1 μ fun x => bav φ p.1 (bav ψ p.2 f) x - Q x)
        (atTop ×ˢ atTop) (𝓝 0) := by
  obtain ⟨P, hP, hPl⟩ := exists_tendsto_bav hψ hf
  obtain ⟨Q, hQ, hQl⟩ := exists_tendsto_bav hφ hP
  have hlim : Tendsto (fun p : ℕ × ℕ => n1 μ fun x => bav φ p.1 (bav ψ p.2 f) x - Q x)
      (atTop ×ˢ atTop) (𝓝 0) := by
    have hs := (hPl.comp tendsto_snd).add (hQl.comp (tendsto_fst (f := atTop) (g := atTop)))
    rw [add_zero] at hs
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hs (fun _ => zero_le _)
      fun p => ?_
    refine (n1_triangle (h := bav φ p.1 P)
      (integrable_bav hφ (integrable_bav hψ hf _) _).1 (integrable_bav hφ hP _).1).trans ?_
    exact add_le_add (n1_bav_sub_le hφ (integrable_bav hψ hf _).1 hP.1 _) le_rfl
  refine ⟨Q, hQ, ?_, hlim⟩
  have h1 := tendsto_integral_of_n1 hQ (Eventually.of_forall fun p : ℕ × ℕ =>
    integrable_bav hφ (integrable_bav hψ hf p.2) p.1) hlim
  refine tendsto_nhds_unique h1 (tendsto_const_nhds.congr' ?_)
  filter_upwards [(eventually_gt_atTop (0 : ℕ)).prod_mk (eventually_gt_atTop (0 : ℕ))] with p hp
  rw [integral_bav hφ (integrable_bav hψ hf _) hp.1, integral_bav hψ hf hp.2]

end MathlibExt.KhesinClosed
