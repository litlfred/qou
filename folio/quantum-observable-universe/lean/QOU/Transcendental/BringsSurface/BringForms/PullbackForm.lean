/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.FormMem
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.BiholoEquiv

set_option autoImplicit false

/-!
# A permutation of the coordinates acts on the forms by its sign

Let the biholomorphic map `φ` of Bring's curve permute the coordinates by `π`. Then the pullback of the form of `a` is the sign of
`π` times the form of `a ∘ π`.

**Why.** Both `F (φ p) ∘ φ`, with its coordinates permuted, and `F p` are lifts of the identity near `p`. The residue does not
depend on the lift, and a permutation of the coordinates multiplies it by the sign.

Archimedean step: T3 `pullback_form`
-/

open Filter Topology MathlibExt.BringResidueForm

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected CompactSurface

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

/-- The pullback `φ^* ω`. -/
noncomputable def pullback (φ : X.X → X.X) (ω : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (x : X.X) : TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ :=
  (ω (φ x)).comp (mfderiv 𝓘(ℂ) 𝓘(ℂ) φ x)

theorem pullback_form {F : X.X → X.X → Fin 5 → ℂ} (hF : IsEmbedding F) {r : X.X → ℂ}
    (hr : ∀ p, IsResidue (F p p) (tangent F p) (r p)) (hvan : ∀ p, ∃ π : Equiv.Perm (Fin 5), van (F p p ∘ π) ≠ 0) {φ : X.X → X.X}
    (hφ : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ) {π : Equiv.Perm (Fin 5)}
    (h : ∀ p, ∃ c : ℂ, c ≠ 0 ∧ ∀ i, F (φ p) (φ p) (π i) = c * F p p i) (a : Fin 5 → ℂ) :
    pullback φ (form F r a) = ((Equiv.Perm.sign π : ℤ) : ℂ) • form F r (a ∘ π) := by
  funext p
  set u := chartAt ℂ p p with hu
  have hpu : (chartAt ℂ p).symm u = p := (chartAt ℂ p).left_inv (mem_chart_source ℂ p)
  have hut : u ∈ (chartAt ℂ p).target := (chartAt ℂ p).map_source (mem_chart_source ℂ p)
  have hsymm : ContinuousAt (chartAt ℂ p).symm u := (chartAt ℂ p).continuousAt_symm hut
  let γ : ℂ → X.X := fun z => φ ((chartAt ℂ p).symm z)
  have hγu : γ u = φ p := congrArg φ hpu
  have hγ : ContinuousAt γ u := by
    refine ContinuousAt.comp ?_ hsymm
    exact (hφ _).continuousAt
  -- the derivative of `φ` in the charts
  have hd : HasDerivAt (fun z => chartAt ℂ (φ p) (γ z)) ((mfderiv 𝓘(ℂ) 𝓘(ℂ) φ p : ℂ →L[ℂ] ℂ) (1 : ℂ)) u := by
    have h1 := (hφ p).hasMFDerivAt.2
    simp only [writtenInExtChartAt, extChartAt, mfld_simps, hasFDerivWithinAt_univ] at h1
    exact h1.hasDerivAt
  set d : ℂ := (mfderiv 𝓘(ℂ) 𝓘(ℂ) φ p : ℂ →L[ℂ] ℂ) (1 : ℂ) with hdd
  -- the coordinates at `φ p` as a lift of `γ`
  let H : ℂ → Fin 5 → ℂ := fun z => F (φ p) (γ z)
  have hH : ∀ i, DifferentiableAt ℂ (fun z => H z i) u := fun i => by
    have h1 : DifferentiableAt ℂ (coordFun (φ p) fun x => F (φ p) x i) (chartAt ℂ (φ p) (γ u)) := by
      rw [hγu]; exact (hF.holo (φ p) i).differentiableAt
    refine (h1.comp u hd.differentiableAt).congr_of_eventuallyEq ?_
    have h2 := hγ.eventually ((chartAt ℂ (φ p)).open_source.mem_nhds (by rw [hγu]; exact mem_chart_source ℂ (φ p)))
    filter_upwards [h2] with z hz
    exact congrArg (fun x => F (φ p) x i) ((chartAt ℂ (φ p)).left_inv hz).symm
  have hsc : ∀ᶠ z in 𝓝 u, ∃ c : ℂ, c ≠ 0 ∧ H z = c • F (γ z) (γ z) := by
    have h1 := hF.scale (φ p)
    rw [← hγu] at h1
    have h2 := hγ.eventually h1
    rw [hγu] at h2
    exact h2
  have hHu : H u = F (φ p) (φ p) := congrArg (F (φ p)) hγu
  have h1 : IsResidue (H u) (fun i => deriv (fun z => H z i) u) (d * r (φ p)) := by
    have := isResidue_lift hF (γ := γ) (u := u) (d := d) hγ (by rw [hγu]; exact hd) (G := H) hH one_ne_zero
      (by rw [one_smul, hγu]; exact hHu) (hsc.mono fun z hz => ⟨hz.choose, hz.choose_spec.2⟩) (hr _)
    rwa [inv_one, one_mul, hγu] at this
  -- the permuted coordinates as a lift of the identity
  obtain ⟨c₀, hc₀, h0⟩ := h p
  have hid : HasDerivAt (fun z => chartAt ℂ ((chartAt ℂ p).symm u) ((chartAt ℂ p).symm z)) 1 u := by
    rw [hpu]
    refine (hasDerivAt_id u).congr_of_eventuallyEq ?_
    filter_upwards [(chartAt ℂ p).open_target.mem_nhds hut] with z hz
    exact (chartAt ℂ p).right_inv hz
  have h2 := isResidue_lift hF (γ := (chartAt ℂ p).symm) (u := u) hsymm hid (G := fun z i => H z (π i)) (fun i => hH (π i)) hc₀
    (by rw [hpu]; exact funext fun i => (congrFun hHu (π i)).trans (h0 i)) (hsc.mono fun z hz => by
      obtain ⟨b, -, hb⟩ := hz
      obtain ⟨c, -, hc⟩ := h ((chartAt ℂ p).symm z)
      refine ⟨b * c, funext fun i => ?_⟩
      show H z (π i) = b * c * F _ _ i
      rw [hb, mul_assoc]
      exact congrArg (b * ·) (hc i)) (hr _)
  have h3 : ((Equiv.Perm.sign π : ℤ) : ℂ) * (d * r (φ p)) = c₀⁻¹ * (1 * r p) := by
    rw [hpu] at h2
    have h4 := h1.comp π
    obtain ⟨σ, hσ⟩ := hvan (φ p)
    refine h4.unique h2 (π := π⁻¹ * σ) (isUnit_iff_ne_zero.2 ?_)
    rw [hHu]
    have e : (F (φ p) (φ p) ∘ π) ∘ ⇑(π⁻¹ * σ) = F (φ p) (φ p) ∘ σ := funext fun i => by
      show F (φ p) (φ p) (π (π⁻¹ (σ i))) = _
      rw [Equiv.Perm.apply_inv_self]; rfl
    rwa [e]
  have h5 : ∑ i, a i * F (φ p) (φ p) i = c₀ * ∑ i, a (π i) * F p p i := by
    rw [← Equiv.sum_comp π, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [h0 i]; ring
  have h6 : ((Equiv.Perm.sign π : ℤ) : ℂ) * (Equiv.Perm.sign π : ℤ) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
  show ((∑ i, a i * F (φ p) (φ p) i) * r (φ p)) * d = (Equiv.Perm.sign π : ℤ) * (((∑ i, a (π i) * F p p i) * r p) * 1)
  rw [h5]
  linear_combination ((Equiv.Perm.sign π : ℤ) : ℂ) * c₀ * (∑ i, a (π i) * F p p i) * h3 -
    c₀ * (∑ i, a (π i) * F p p i) * (d * r (φ p)) * h6 +
    ((Equiv.Perm.sign π : ℤ) : ℂ) * (∑ i, a (π i) * F p p i) * r p * mul_inv_cancel₀ hc₀

end RiemannSurfaceField
