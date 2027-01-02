/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.ContinuousAtOfOrd

set_option autoImplicit false

/-!
# Values of meromorphic functions: `mdifferentiable_of_ord`

Archimedean step: T3 `mdifferentiable_of_ord`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

section maps

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]
  [TopologicalSpace Y] [ChartedSpace ℂ Y] [T1Space Y] [ConnectedSpace Y] [CompactSpace Y]
  {n : ℕ} {G : Y → Y → Fin n → ℂ} (hG : IsEmbedding G) {φ : X → Y} {e : MeroFun Y →ₐ[ℂ] MeroFun X}
  (he : ∀ p f, MeroFun.ordAt p (e f) = MeroFun.ordAt (φ p) f)

include hG

include he

/-- **A map that is given by an embedding of the fields is holomorphic.** -/
theorem mdifferentiable_of_ord : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ := fun p => by
  have hcont := continuousAt_of_ord hG he p
  obtain ⟨i, l, hl, d, hd, hT⟩ := hG.exists_coordinate (φ p)
  obtain ⟨S, hS, hSa, hSv⟩ := ((hasValue_map he).2 (hG.hasValue_quot hl i)).exists_lift
  set t : Y → ℂ := fun y => G (φ p) y i / G (φ p) y l
  have hp := mem_chart_source ℂ p
  have hq := mem_chart_source ℂ (φ p)
  have h1 : ∀ᶠ x in 𝓝 p, coordFun (φ p) t (chartAt ℂ (φ p) (φ x)) = S x := by
    filter_upwards [hSv, hcont.eventually (hG.scale (φ p)), hcont.eventually ((hG.continuousAt_lift (φ p) l).eventually_ne hl),
      hcont.eventually ((chartAt ℂ (φ p)).open_source.mem_nhds hq)] with x hx hc h0 hs
    obtain ⟨c, hc0, hc⟩ := hc
    have h2 : G (φ x) (φ x) l ≠ 0 := fun e => h0 (by rw [hc, Pi.smul_apply, e, smul_zero])
    rw [((hasValue_map he).1 hx).unique (hG.hasValue_quot h2 i)]
    refine (congrArg t ((chartAt ℂ (φ p)).left_inv hs)).trans ?_
    change G (φ p) (φ x) i / G (φ p) (φ x) l = _
    rw [hc, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, mul_div_mul_left _ _ hc0]
  have hchart : ContinuousAt (fun x => chartAt ℂ (φ p) (φ x)) p := ((chartAt ℂ (φ p)).continuousAt hq).comp hcont
  have h2 : ∀ᶠ x in 𝓝 p, hT.localInverse _ _ _ hd (S x) = chartAt ℂ (φ p) (φ x) := by
    filter_upwards [h1, hchart.eventually (hT.hasStrictFDerivAt_equiv hd).eventually_left_inverse] with x hx hy
    rw [← hx]
    exact hy
  have hsymm : Tendsto (chartAt ℂ p).symm (𝓝 (chartAt ℂ p p)) (𝓝 p) := by
    have := ((chartAt ℂ p).continuousAt_symm (mem_chart_target ℂ p)).tendsto
    rwa [(chartAt ℂ p).left_inv hp] at this
  have h3 : DifferentiableAt ℂ (fun z => chartAt ℂ (φ p) (φ ((chartAt ℂ p).symm z))) (chartAt ℂ p p) := by
    have h4 : coordFun p S (chartAt ℂ p p) = coordFun (φ p) t (chartAt ℂ (φ p) (φ p)) := by
      exact (congrArg S ((chartAt ℂ p).left_inv hp)).trans (hS.trans (congrArg t ((chartAt ℂ (φ p)).left_inv hq)).symm)
    have h5 := (hT.to_localInverse hd).hasDerivAt.differentiableAt
    rw [← h4] at h5
    exact (h5.comp _ hSa.differentiableAt).congr_of_eventuallyEq ((hsymm.eventually h2).mono fun z hz => hz.symm)
  refine (mdifferentiableAt_iff _ _).2 ⟨hcont, ?_⟩
  simp only [mfld_simps, differentiableWithinAt_univ]
  exact h3

end maps

end RiemannSurfaceField
