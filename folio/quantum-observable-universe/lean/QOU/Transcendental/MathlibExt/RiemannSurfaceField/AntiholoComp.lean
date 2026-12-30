/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.BiholoEquiv
import Mathlib.Analysis.Calculus.Deriv.Star

set_option autoImplicit false

/-!
# Antiholomorphic maps of Riemann surfaces

A map `f` is antiholomorphic if it is continuous and, in the charts at `p` and `f p`, the complex conjugate of `f` is complex
differentiable at `p`, for every point `p`. Two antiholomorphic maps compose to a holomorphic map, and an antiholomorphic and a
holomorphic map, in any order, to an antiholomorphic map (`antiholo_comp`).

*Proof.* In the charts, if `conj ∘ f` and `conj ∘ g` are differentiable, then so is `g ∘ f = conj ∘ (conj ∘ g ∘ conj) ∘ (conj ∘ f)`,
because `conj ∘ k ∘ conj` is differentiable when `k` is. ∎

Archimedean step: T3 `antiholo_comp`
-/

open Filter Topology ComplexConjugate

open scoped Manifold

namespace RiemannSurfaceField

variable {X Y Z : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [TopologicalSpace Y] [ChartedSpace ℂ Y]
  [TopologicalSpace Z] [ChartedSpace ℂ Z]

/-- The map `f` in the charts at `p` and `f p`. -/
noncomputable def inCharts (f : X → Y) (p : X) (z : ℂ) : ℂ := chartAt ℂ (f p) (f ((chartAt ℂ p).symm z))

/-- **Antiholomorphic maps:** in the charts at `p` and `f p` the conjugate of `f` is complex differentiable at `p`. -/
def Antiholo (f : X → Y) : Prop :=
  Continuous f ∧ ∀ p, DifferentiableAt ℂ (fun z => conj (inCharts f p z)) (chartAt ℂ p p)

theorem antiholo_comp {f : X → Y} {g : Y → Z} :
    (Antiholo g → Antiholo f → MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (g ∘ f)) ∧
    (MDifferentiable 𝓘(ℂ) 𝓘(ℂ) g → Antiholo f → Antiholo (g ∘ f)) ∧
    (Antiholo g → MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f → Antiholo (g ∘ f)) := by
  -- the composition in the charts
  have hc : Continuous f → ∀ p, (fun z => inCharts (g ∘ f) p z) =ᶠ[𝓝 (chartAt ℂ p p)]
      fun z => inCharts g (f p) (inCharts f p z) := fun hf p => by
    have hs : Tendsto (chartAt ℂ p).symm (𝓝 (chartAt ℂ p p)) (𝓝 p) := by
      have := ((chartAt ℂ p).continuousAt_symm (mem_chart_target ℂ p)).tendsto
      rwa [(chartAt ℂ p).left_inv (mem_chart_source ℂ p)] at this
    filter_upwards [(hf.continuousAt.tendsto.comp hs).eventually
      ((chartAt ℂ (f p)).open_source.mem_nhds (mem_chart_source ℂ (f p)))] with z hz
    simp only [inCharts, Function.comp_apply] at hz ⊢
    rw [(chartAt ℂ (f p)).left_inv hz]
  have hv : ∀ p, inCharts f p (chartAt ℂ p p) = chartAt ℂ (f p) (f p) := fun p =>
    congrArg (fun x => chartAt ℂ (f p) (f x)) ((chartAt ℂ p).left_inv (mem_chart_source ℂ p))
  have hd : ∀ {A B : Type _} [TopologicalSpace A] [ChartedSpace ℂ A] [TopologicalSpace B] [ChartedSpace ℂ B] {h : A → B},
      MDifferentiable 𝓘(ℂ) 𝓘(ℂ) h → ∀ p, DifferentiableAt ℂ (inCharts h p) (chartAt ℂ p p) := fun hh p => by
    have := ((mdifferentiableAt_iff _ _).1 (hh p)).2
    simp only [mfld_simps, differentiableWithinAt_univ] at this
    exact this
  have hd' : ∀ {h : Y → Z}, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) h → ∀ p, DifferentiableAt ℂ (inCharts h p) (chartAt ℂ p p) := fun hh p => by
    have := ((mdifferentiableAt_iff _ _).1 (hh p)).2
    simp only [mfld_simps, differentiableWithinAt_univ] at this
    exact this
  have hconj : ∀ {k : ℂ → ℂ} {z : ℂ}, DifferentiableAt ℂ k (conj z) →
      DifferentiableAt ℂ (fun w => conj (k (conj w))) z := fun {k z} hk => by
    have := _root_.DifferentiableAt.conj_conj hk
    rwa [Complex.conj_conj] at this
  refine ⟨fun hg hf p => ?_, fun hg hf => ⟨hg.continuous.comp hf.1, fun p => ?_⟩, fun hg hf => ⟨hg.1.comp hf.continuous, fun p => ?_⟩⟩
  · refine (mdifferentiableAt_iff _ _).2 ⟨(hg.1.comp hf.1).continuousAt, ?_⟩
    have h1 : DifferentiableAt ℂ (fun w => conj (conj (inCharts g (f p) (conj w)))) (conj (inCharts f p (chartAt ℂ p p))) :=
      hconj (k := fun w => conj (inCharts g (f p) w)) (by rw [Complex.conj_conj, hv]; exact hg.2 (f p))
    have h2 : DifferentiableAt ℂ (inCharts (g ∘ f) p) (chartAt ℂ p p) :=
      (h1.comp (chartAt ℂ p p) (hf.2 p)).congr_of_eventuallyEq ((hc hf.1 p).trans (Eventually.of_forall fun z => by simp))
    simp only [mfld_simps, differentiableWithinAt_univ]
    exact h2
  · have h1 : DifferentiableAt ℂ (fun w => conj (inCharts g (f p) (conj w))) (conj (inCharts f p (chartAt ℂ p p))) :=
      hconj (k := inCharts g (f p)) (by rw [Complex.conj_conj, hv]; exact hd' hg (f p))
    exact (h1.comp (chartAt ℂ p p) (hf.2 p)).congr_of_eventuallyEq ((hc hf.1 p).mono fun z hz => by simp [hz])
  · have h1 : DifferentiableAt ℂ (fun w => conj (inCharts g (f p) w)) (inCharts f p (chartAt ℂ p p)) := by
      rw [hv]; exact hg.2 (f p)
    exact (h1.comp (chartAt ℂ p p) (hd hf p)).congr_of_eventuallyEq ((hc hf.continuous p).mono fun z hz => by simp [hz])

end RiemannSurfaceField
