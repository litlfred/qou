/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ResidueOfLift
import QOU.Transcendental.MathlibExt.CompactSurface.ChartDerivative.CoeffEq

set_option autoImplicit false

/-!
# The holomorphic form of a linear form in the coordinates

Let `r p` be the residue of the homogeneous coordinates `F p` at the point `p`. For `a ∈ ℂ⁵` the form `(Σ aᵢ Fᵢ) r` does not depend
on the scale of the coordinates. It is holomorphic, because near each point the residue is a minor divided by a Vandermonde product
that is not zero.

Archimedean step: T3 `form_mem`
-/

open Filter Topology MathlibExt.BringResidueForm

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected CompactSurface

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

/-- The form `(Σ aᵢ Fᵢ) r`. -/
noncomputable def form (F : X.X → X.X → Fin 5 → ℂ) (r : X.X → ℂ) (a : Fin 5 → ℂ) (x : X.X) : TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ :=
  (((∑ i, a i * F x x i) * r x) • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)

theorem form_mem {F : X.X → X.X → Fin 5 → ℂ} (hF : IsEmbedding F) {r : X.X → ℂ} (hr : ∀ p, IsResidue (F p p) (tangent F p) (r p))
    (hvan : ∀ p, ∃ π : Equiv.Perm (Fin 5), van (F p p ∘ π) ≠ 0) (a : Fin 5 → ℂ) : form F r a ∈ holomorphicForms X := by
  intro x₀ u₁ hu₁
  refine DifferentiableAt.differentiableWithinAt ?_
  have hT := (chartAt ℂ x₀).open_target
  have hsymm : ∀ z ∈ (chartAt ℂ x₀).target, ContinuousAt (chartAt ℂ x₀).symm z := fun z hz =>
    (chartAt ℂ x₀).continuousAt_symm hz
  set p := (chartAt ℂ x₀).symm u₁ with hp
  obtain ⟨π, hπ⟩ := hvan p
  let G : ℂ → Fin 5 → ℂ := fun z => F p ((chartAt ℂ x₀).symm z)
  have hsrc : ∀ᶠ z in 𝓝 u₁, (chartAt ℂ x₀).symm z ∈ (chartAt ℂ p).source :=
    (hsymm u₁ hu₁).eventually ((chartAt ℂ p).open_source.mem_nhds (mem_chart_source ℂ p))
  have hch : AnalyticAt ℂ (change X x₀ p) u₁ := by
    refine Complex.analyticAt_iff_eventually_differentiableAt.2 ?_
    filter_upwards [hsrc, hT.mem_nhds hu₁] with z hz hz'
    exact change_differentiableAt hz' hz
  have hG : ∀ i, AnalyticAt ℂ (fun z => G z i) u₁ := fun i => by
    refine ((hF.holo p i).comp_of_eq hch rfl).congr ?_
    filter_upwards [hsrc] with z hz
    exact congrArg (fun x => F p x i) ((chartAt ℂ p).left_inv hz)
  -- near `u₁` the coefficient is a minor of `G, G'` divided by a Vandermonde product
  have key : coeff X (form F r a) x₀ =ᶠ[𝓝 u₁] fun z => (∑ i, a i * G z i) * (((Equiv.Perm.sign π : ℤ) : ℂ) *
      (minor (G z ∘ π) ((fun i => deriv (fun z => G z i) z) ∘ π) / van (G z ∘ π))) := by
    have hvG : ContinuousAt (fun z => van (G z ∘ π)) u₁ := by
      have hc := fun i => (hG i).continuousAt
      exact (((hc _).sub (hc _)).mul ((hc _).sub (hc _))).mul ((hc _).sub (hc _))
    filter_upwards [hT.mem_nhds hu₁, (hsymm u₁ hu₁).eventually (hF.scale p).eventually_nhds, hvG.eventually_ne hπ,
      eventually_all.2 fun i => (hG i).eventually_analyticAt] with z hz hs hvz hGz
    obtain ⟨c₀, hc₀, h0⟩ := hs.self_of_nhds
    have h1 := isResidue_lift hF (γ := (chartAt ℂ x₀).symm) (u := z) (hsymm z hz)
      (change_differentiableAt (X := X) hz (mem_chart_source ℂ _)).hasDerivAt (G := G) (fun i => (hGz i).differentiableAt) hc₀ h0 (by
        filter_upwards [(hsymm z hz).eventually hs] with w hw
        obtain ⟨c, -, hc⟩ := hw
        exact ⟨c, hc⟩) (hr _)
    have h2 := h1 π
    have h3 : (((Equiv.Perm.sign π : ℤ) : ℂ)) * (Equiv.Perm.sign π : ℤ) = 1 := by
      rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
    have hone : (form F r a ((chartAt ℂ x₀).symm z) : ℂ →L[ℂ] ℂ) (1 : ℂ) = _ := mul_one _
    rw [coeff_eq _ hz, hone, h2, mul_div_assoc, mul_div_cancel_left₀ _ hvz, ← mul_assoc (((Equiv.Perm.sign π : ℤ) : ℂ)), h3,
      one_mul]
    have h4 : ∑ i, a i * G z i = c₀ * ∑ i, a i * F ((chartAt ℂ x₀).symm z) ((chartAt ℂ x₀).symm z) i := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [show G z i = c₀ * F _ _ i from congrFun h0 i]
      ring
    rw [h4]
    have h5 := mul_inv_cancel₀ hc₀
    linear_combination (-(deriv (change X x₀ ((chartAt ℂ x₀).symm z)) z *
      ((∑ i, a i * F ((chartAt ℂ x₀).symm z) ((chartAt ℂ x₀).symm z) i) * r ((chartAt ℂ x₀).symm z)))) * h5
  refine DifferentiableAt.congr_of_eventuallyEq ?_ key
  have hd : ∀ i, DifferentiableAt ℂ (fun z => G z i) u₁ := fun i => (hG i).differentiableAt
  have hd' : ∀ i, DifferentiableAt ℂ (fun z => deriv (fun z => G z i) z) u₁ := fun i => (hG i).deriv.differentiableAt
  have h1 : DifferentiableAt ℂ (fun z => ∑ i, a i * G z i) u₁ := DifferentiableAt.fun_sum fun i _ => (hd i).const_mul (a i)
  have h2 : DifferentiableAt ℂ (fun z => minor (G z ∘ π) ((fun i => deriv (fun z => G z i) z) ∘ π)) u₁ :=
    ((hd (π 0)).mul (hd' (π 1))).sub ((hd (π 1)).mul (hd' (π 0)))
  have h3 : DifferentiableAt ℂ (fun z => van (G z ∘ π)) u₁ :=
    (((hd (π 3)).sub (hd (π 2))).mul ((hd (π 4)).sub (hd (π 2)))).mul ((hd (π 4)).sub (hd (π 3)))
  exact h1.mul ((h2.fun_div h3 hπ).const_mul _)

end RiemannSurfaceField
