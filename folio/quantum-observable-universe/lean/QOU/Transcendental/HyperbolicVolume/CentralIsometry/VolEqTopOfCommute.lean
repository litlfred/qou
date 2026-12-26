import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsConjSimilarity
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolEqTopOfTranslation
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.VolEqTopOfDilation
import QOU.Transcendental.HyperbolicVolume.Isometry.ExistsSqEqSmulH

/-!
# Groups with a common commuting isometry: `vol_eq_top_of_commute`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `vol_eq_top_of_commute`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **A discrete group of isometries of `H³` that commutes with an isometry `T` has infinite covolume**, if `T²` has no
fixed point. The group acts freely and discontinuously in the sense of `hU`, and `F` meets every orbit. -/
theorem vol_eq_top_of_commute {D : Subgroup (H3 ≃ᵢ H3)} [Countable D] (T : H3 ≃ᵢ H3) (hfix : ∀ p, T (T p) ≠ p)
    (hT : ∀ f ∈ D, f * T = T * f) (hU : ∀ x, ∃ U ∈ nhds x, ∀ f ∈ D, f ≠ 1 → ∀ p ∈ U, f p ∉ U)
    {F : Set H3} (hF : MeasurableSet F) (hc : ∀ p, ∃ f ∈ D, f p ∈ F) : H3.vol F = ⊤ := by
  obtain ⟨g, hg⟩ := exists_sq_eq_smulH T
  obtain ⟨h, m, c, hm, hmc, hK⟩ := exists_conj_similarity g
  set A := isom h with hA
  let D' : Subgroup (H3 ≃ᵢ H3) := D.map (MulAut.conj A).toMonoidHom
  haveI : Countable D' := by
    have h1 : ((D : Set (H3 ≃ᵢ H3))).Countable := Set.countable_coe_iff.1 (inferInstanceAs (Countable D))
    exact Set.countable_coe_iff.2 (h1.image (MulAut.conj A).toMonoidHom)
  have hinv : ∀ p, A (A⁻¹ p) = p := fun p => A.apply_symm_apply p
  have hinv' : ∀ p, A⁻¹ (A p) = p := fun p => A.symm_apply_apply p
  have hKA : ∀ p, smulH (h * g * h⁻¹) p = A (T (T (A⁻¹ p))) := fun p => by
    have h1 : A⁻¹ p = smulH h⁻¹ p := rfl
    have h2 : ∀ x, T (T x) = smulH g x := fun x => by
      rw [← isom_apply, ← hg, sq]; rfl
    rw [h2, h1, smulH_mul, smulH_mul]; rfl
  have hKfix : ∀ p, smulH (h * g * h⁻¹) p ≠ p := fun p hp => by
    rw [hKA] at hp
    refine hfix (A⁻¹ p) ?_
    rw [← hinv' (T (T (A⁻¹ p))), hp]
  have hcomm : ∀ f ∈ D', ∀ p, f (smulH (h * g * h⁻¹) p) = smulH (h * g * h⁻¹) (f p) := by
    rintro _ ⟨f, hf, rfl⟩ p
    have h1 : ∀ x, f (T x) = T (f x) := fun x => congrArg (fun e : H3 ≃ᵢ H3 => e x) (hT f hf)
    change A (f (A⁻¹ _)) = smulH _ (A (f (A⁻¹ p)))
    rw [hKA, hKA, hinv', hinv', h1, h1]
  have hU' : ∃ U ∈ nhds pO, ∀ f ∈ D', f ≠ 1 → ∀ p ∈ U, f p ∉ U := by
    obtain ⟨U, hUn, hU⟩ := hU (A⁻¹ pO)
    refine ⟨⇑A⁻¹ ⁻¹' U, (A⁻¹).continuous.continuousAt hUn, ?_⟩
    rintro _ ⟨f, hf, rfl⟩ hf1 p hp hfp
    refine hU f hf (fun h1 => hf1 (by rw [h1, map_one])) _ hp ?_
    change A⁻¹ (A (f (A⁻¹ p))) ∈ U at hfp
    rwa [hinv'] at hfp
  have hc' : ∀ p, ∃ f ∈ D', f p ∈ A '' F := fun p => by
    obtain ⟨f, hf, hfp⟩ := hc (A⁻¹ p)
    exact ⟨_, ⟨f, hf, rfl⟩, _, hfp, rfl⟩
  have hF' : MeasurableSet (A '' F) := A.toHomeomorph.measurableEmbedding.measurableSet_image.2 hF
  rw [← vol_image_isometry A.isometry]
  by_cases hm1 : ‖m‖ = 1
  · rcases hmc with rfl | rfl
    · refine vol_eq_top_of_translation (c := c) ?_ (fun p => by rw [(hK p).1, one_mul])
        (fun p => by rw [(hK p).2, norm_one, one_mul]) hcomm hU' hF' hc'
      rintro rfl
      exact hKfix pO (H3.ext (by rw [(hK _).1]; simp) (by rw [(hK _).2]; simp))
    · exact absurd (H3.ext (by rw [(hK _).1]; simp [pO]) (by rw [(hK _).2, hm1, one_mul])) (hKfix pO)
  · have hc0 : c = 0 := hmc.resolve_left fun h1 => hm1 (by rw [h1, norm_one])
    subst hc0
    exact vol_eq_top_of_dilation hm hm1 (fun p => by rw [(hK p).1, add_zero]) (fun p => (hK p).2) hcomm hU' hF' hc'

end QOU.HyperbolicVolume
