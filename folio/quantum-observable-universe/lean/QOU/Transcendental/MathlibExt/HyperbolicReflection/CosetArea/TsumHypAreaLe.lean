import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul
import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.Countable

/-!
# The area of a fundamental domain of a subgroup of a reflection group

Archimedean step: T3 `IsWallSystem.tsum_hypArea_le`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory CoxeterChamber

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

include h in
/-- For a set `D` that meets every `L`-orbit at most once, the parts of `D` in the images of a set
`T` under `L` have in total at most the area of `T`. -/
theorem IsWallSystem.tsum_hypArea_le [MeasurableSpace ℍ] [BorelSpace ℍ] [Countable M.Group]
    {L : Subgroup M.Group} {D T : Set ℍ} (hD : MeasurableSet D) (hT : MeasurableSet T)
    (hL : letI := h.action; ∀ g ∈ L, ∀ z ∈ D, g • z ∈ D → g = 1) (f : M.Group) :
    letI := h.action
    ∑' g : L, hypArea (D ∩ (((g : M.Group) * f) • ·) '' T) ≤ hypArea T := by
  letI := h.action
  have h1 := h.isReflectionAction
  have hemb : MeasurableEmbedding ((↑) : ℍ → ℂ) := isOpenEmbedding_coe.measurableEmbedding
  have hcont : ∀ w : M.Group, Continuous fun z : ℍ => w • z := fun w =>
    (Isometry.of_dist_eq (h1.isometry w)).continuous
  have hmeas : ∀ (w : M.Group) (S : Set ℍ), MeasurableSet S → MeasurableSet ((w • ·) '' S) := by
    intro w S hS
    have : (w • ·) '' S = (w⁻¹ • ·) ⁻¹' S := by
      ext z
      constructor
      · rintro ⟨z, hz, rfl⟩; change w⁻¹ • w • z ∈ S; rwa [inv_smul_smul]
      · intro hz; exact ⟨_, hz, smul_inv_smul w z⟩
    rw [this]; exact (hcont _).measurable hS
  have harea : ∀ (w : M.Group) (S : Set ℍ), MeasurableSet S →
      hypArea ((w • ·) '' S) = hypArea S := by
    intro w S hS
    obtain ⟨g, h2, h3⟩ := h.exists_matrix w
    rw [show ((w • ·) '' S) = (g • ·) '' S from Set.image_congr fun z _ => h3 z]
    exact hypArea_smul g h2 (hemb.measurableSet_image.2 hS)
  let S : L → Set ℍ := fun g => (((g : M.Group)⁻¹) • ·) '' D ∩ (f • ·) '' T
  have hS : ∀ g, MeasurableSet (S g) := fun g => (hmeas _ _ hD).inter (hmeas _ _ hT)
  have e1 : ∀ g : L, D ∩ (((g : M.Group) * f) • ·) '' T = ((g : M.Group) • ·) '' S g := by
    intro g
    rw [Set.image_inter (MulAction.injective (g : M.Group)), Set.image_image, Set.image_image]
    congr 1
    · simp
    · exact Set.image_congr fun z _ => MulAction.mul_smul _ _ _
  have e2 : Pairwise (Function.onFun Disjoint S) := by
    intro g k hgk
    rw [Function.onFun, Set.disjoint_left]
    rintro z ⟨⟨a, ha, h2⟩, -⟩ ⟨⟨b, hb, h3⟩, -⟩
    dsimp only at h2 h3
    have h4 : ((k : M.Group) * (g : M.Group)⁻¹) • a = b := by
      rw [MulAction.mul_smul, h2, ← h3, smul_inv_smul]
    have h5 := hL _ (mul_mem k.2 (inv_mem g.2)) a ha (by rw [h4]; exact hb)
    exact hgk (Subtype.ext (mul_inv_eq_one.1 h5).symm)
  have hdisj : hypArea (⋃ i, S i) = ∑' i, hypArea (S i) := by
    rw [hypArea, Set.image_iUnion]
    refine lintegral_iUnion (fun i => hemb.measurableSet_image.2 (hS i)) ?_ _
    intro i j hij
    exact (Set.disjoint_image_iff hemb.injective).2 (e2 hij)
  calc ∑' g : L, hypArea (D ∩ (((g : M.Group) * f) • ·) '' T)
      = ∑' g : L, hypArea (S g) := by
        refine tsum_congr fun g => ?_
        rw [e1, harea _ _ (hS g)]
    _ = hypArea (⋃ g, S g) := hdisj.symm
    _ ≤ hypArea ((f • ·) '' T) := lintegral_mono_set
        (Set.image_mono (Set.iUnion_subset fun g => Set.inter_subset_right))
    _ = hypArea T := harea _ _ hT

end MathlibExt.UpperHalfPlaneWall
