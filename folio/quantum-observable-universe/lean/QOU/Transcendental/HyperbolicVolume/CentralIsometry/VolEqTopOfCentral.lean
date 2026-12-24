import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsIsometryEquiv
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolEqTopOfCommute
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsFixedOfInvolution

/-!
# Groups with a common commuting isometry: `IsHyperbolicCover.vol_eq_top_of_central`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `IsHyperbolicCover.vol_eq_top_of_central`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **A complete hyperbolic manifold whose deck group has a nontrivial centre has infinite volume.** Let `H³ → X` be a
covering by isometries, and let `T ≠ 1` be an isometry over `X` that commutes with all isometries over `X`. A measurable set that covers `X` has infinite volume. -/
theorem IsHyperbolicCover.vol_eq_top_of_central {X : Type*} [TopologicalSpace X] {q : H3 → X} (hq : IsHyperbolicCover q)
    (T : H3 ≃ᵢ H3) (hTq : ∀ z, q (T z) = q z) (hT1 : T ≠ 1) (hT : ∀ f : H3 ≃ᵢ H3, (∀ z, q (f z) = q z) → f * T = T * f) {F : Set H3}
    (hF : MeasurableSet F) (hFX : q '' F = univ) : H3.vol F = ⊤ := by
  let D : Subgroup (H3 ≃ᵢ H3) :=
    { carrier := {f | ∀ z, q (f z) = q z}
      one_mem' := fun _ => rfl
      mul_mem' := fun {f g} hf hg z => by change q (f (g z)) = q z; rw [hf, hg]
      inv_mem' := fun {f} hf z => by rw [← hf (f⁻¹ z)]; exact congrArg q (f.apply_symm_apply z) }
  have hD1 : ∀ f ∈ D, ∀ p, f p = p → f = 1 := fun f hf p hp => IsometryEquiv.ext (congrFun
    (hq.cov.eq_of_comp_eq f.continuous continuous_id (funext hf) p hp))
  have hfix : ∀ p, T (T p) ≠ p := fun p hp => by
    have h1 : T * T = 1 := hD1 _ (D.mul_mem hTq hTq) p hp
    obtain ⟨y, hy⟩ := exists_fixed_of_involution T fun z => congrArg (fun e : H3 ≃ᵢ H3 => e z) h1
    exact hT1 (hD1 T hTq y hy)
  haveI : Countable D := by
    haveI : DiscreteTopology (q ⁻¹' {q pO}) := (hq.cov (q pO)).discreteTopology_fiber
    haveI : SecondCountableTopology H3 := H3.isOpenEmbedding_coords.isInducing.secondCountableTopology
    haveI : Countable (q ⁻¹' {q pO}) := TopologicalSpace.separableSpace_iff_countable.1 inferInstance
    refine Function.Injective.countable (f := fun f : D => (⟨(f : H3 ≃ᵢ H3) pO, f.2 pO⟩ : q ⁻¹' {q pO})) ?_
    intro f g hfg
    have h2 : (f : H3 ≃ᵢ H3) pO = (g : H3 ≃ᵢ H3) pO := congrArg Subtype.val hfg
    refine Subtype.ext (inv_mul_eq_one.1 (hD1 _ (D.mul_mem (D.inv_mem f.2) g.2) pO ?_))
    change (f : H3 ≃ᵢ H3).symm ((g : H3 ≃ᵢ H3) pO) = pO
    rw [← h2]; exact (f : H3 ≃ᵢ H3).symm_apply_apply _
  refine vol_eq_top_of_commute (D := D) T hfix hT (fun x => ?_) hF fun p => ?_
  · obtain ⟨U, hU, hxU, hinj⟩ := hq.cov.isLocalHomeomorph.isLocallyInjective x
    exact ⟨U, hU.mem_nhds hxU, fun f hf hf1 p hp hfp => hf1 (hD1 f hf p (hinj hfp hp (hf p)))⟩
  · obtain ⟨y, hy, hyp⟩ : q p ∈ q '' F := hFX ▸ mem_univ _
    obtain ⟨f, hf, hfy⟩ := hq.exists_isometryEquiv hyp.symm
    exact ⟨f, hf, hfy ▸ hy⟩

end QOU.HyperbolicVolume
