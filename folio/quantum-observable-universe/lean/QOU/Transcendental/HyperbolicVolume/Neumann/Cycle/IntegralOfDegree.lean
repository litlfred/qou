import QOU.BraidsAndKnots.NeumannFrames.ExistsHomToSL2C
import QOU.Transcendental.HyperbolicVolume.Generators.PoincareExtSmulH
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.WeightedInt
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegrableUnfold
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralUnfold
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.VolCoordPt
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume

/-!
# The integral over simplices that cover the manifold once

Finitely many simplices with finite or ideal vertices are given, of any orientation. Almost every point of `ℍ³` is covered once by their translates,
counted with signs. Then the signed integrals of an invariant density over the simplices add up to the integral over a fundamental domain. Flat simplices
and simplices with the opposite orientation are allowed.

Archimedean step: T3 sum_wint_of_degree
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **The integral over simplices of total degree one.** -/
theorem sum_wint_of_degree {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace) (h : IsFundamentalDomain Γ D hypVolume)
    {φ : Γ →* SL2} (hφ : ∀ γ, toSL2C (φ γ) = γ) {κ : (Fin 3 → ℝ) → ℂ} (hm : AEStronglyMeasurable (relDensity κ) H3.vol) {B : ℝ}
    (hB : ∀ y, ‖relDensity κ y‖ ≤ B) (hi : ∀ (γ : Γ) y, relDensity κ (smulH (φ γ) y) = relDensity κ y) {ι : Type*} [Fintype ι]
    (P : ι → Fin 4 → H3 ⊕ Option ℂ)
    (hdeg : ∀ᵐ y ∂H3.vol, HasSum (fun γ : Γ => ∑ i, (deg Hyperbolic.volForm (lift ∘ P i) (liftH (smulH (φ γ) y)) : ℂ)) 1) :
    IntegrableOn κ D ∧ ∑ i, wint κ (lift ∘ P i) = ∫ p in D, κ p := by
  obtain ⟨hemb, hmap⟩ := map_coordPt_vol
  have hinj : Function.Injective coordPt := hemb.injective
  have hact : ∀ (γ : Γ) y, γ • coordPt y = coordPt (smulH (φ γ) y) := fun γ y => by
    have h1 : toSL2C (φ γ) • coordPt y = coordPt (smulH (φ γ) y) := (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH (φ γ) y)
    rw [hφ] at h1; exact h1
  let f : H3 → ℂ := fun y => ∑ i, (deg Hyperbolic.volForm (lift ∘ P i) (liftH y) : ℂ) * relDensity κ y
  have hfi : ∀ i, Integrable (fun y => (deg Hyperbolic.volForm (lift ∘ P i) (liftH y) : ℂ) * relDensity κ y) H3.vol := fun i => (wint_props hm hB).1 (P i)
  have hf : Integrable f H3.vol := integrable_finset_sum _ fun i _ => hfi i
  -- the function on the space of the coordinates
  let g : (Fin 3 → ℝ) → ℂ := Function.extend coordPt f 0
  have hg : ∀ y, g (coordPt y) = f y := fun y => hinj.extend_apply _ _ _
  have hg0 : ∀ p ∉ upperHalfSpace, g p = 0 := fun p hp => Function.extend_apply' _ _ _ fun ⟨y, hy⟩ => hp (hy ▸ coordPt_mem y)
  have hgr : Integrable g (hypVolume.restrict upperHalfSpace) := by
    rw [← hmap, hemb.integrable_map_iff]
    exact hf.congr (.of_forall fun y => (hg y).symm)
  have hgi : Integrable g hypVolume := (integrableOn_iff_integrable_of_support_subset fun p hp => by_contra fun h1 => hp (hg0 p h1)).1 hgr
  have hsum : ∀ᵐ p ∂(hypVolume.restrict D), HasSum (fun γ : Γ => g (γ⁻¹ • p)) (κ p * (p 2 : ℂ) ^ 3) := by
    have h1 : ∀ᵐ p ∂(hypVolume.restrict upperHalfSpace), HasSum (fun γ : Γ => g (γ⁻¹ • p)) (κ p * (p 2 : ℂ) ^ 3) := by
      rw [← hmap, hemb.ae_map_iff]
      filter_upwards [hdeg] with y hy
      have h2 := (hy.mul_right (relDensity κ y))
      rw [one_mul] at h2
      have h3 : (fun γ : Γ => g (γ⁻¹ • coordPt y)) = (fun γ : Γ => (∑ i, (deg Hyperbolic.volForm (lift ∘ P i) (liftH (smulH (φ γ) y)) : ℂ)) *
          relDensity κ y) ∘ Equiv.inv Γ := funext fun γ => by
        rw [hact, hg]
        show ∑ i, _ * relDensity κ (smulH (φ γ⁻¹) y) = (∑ i, _) * relDensity κ y
        rw [hi, Finset.sum_mul]; rfl
      show HasSum (fun γ : Γ => g (γ⁻¹ • coordPt y)) (relDensity κ y)
      rw [h3]
      exact (Equiv.inv Γ).hasSum_iff.2 h2
    exact ae_restrict_of_ae_restrict_of_subset hD h1
  -- the two measures
  have hlt : ∀ᵐ p ∂(volume.restrict D), hypDensity p < ⊤ := .of_forall fun p => ENNReal.ofReal_lt_top
  have hr : hypVolume.restrict D = (volume.restrict D).withDensity hypDensity := restrict_withDensity' D _
  have hae : (fun p => (hypDensity p).toReal • (κ p * (p 2 : ℂ) ^ 3)) =ᵐ[volume.restrict D] κ := by
    filter_upwards [ae_restrict_of_ae_restrict_of_subset hD (ae_restrict_mem measurableSet_upperHalfSpace)] with p h4
    have h5 : (0 : ℝ) < p 2 := h4
    rw [hypDensity, ENNReal.toReal_ofReal (by positivity), Complex.real_smul]
    have h6 : (p 2 : ℂ) ≠ 0 := by exact_mod_cast h5.ne'
    push_cast
    field_simp
  refine ⟨?_, ?_⟩
  · have h1 := integrableOn_of_hasSum h hgi hsum
    rw [IntegrableOn, hr, integrable_withDensity_iff_integrable_smul' measurable_hypDensity hlt] at h1
    exact h1.congr hae
  · have h1 : ∑ i, wint κ (lift ∘ P i) = ∫ p, g p ∂hypVolume := by
      rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hg0, ← hmap, hemb.integral_map]
      simp only [hg]
      exact (integral_finset_sum _ fun i _ => hfi i).symm
    rw [h1, integral_eq_setIntegral_of_hasSum h hgi hsum, hr, integral_withDensity_eq_integral_toReal_smul measurable_hypDensity hlt]
    exact integral_congr_ae hae

end QOU.HyperbolicVolume.Neumann
