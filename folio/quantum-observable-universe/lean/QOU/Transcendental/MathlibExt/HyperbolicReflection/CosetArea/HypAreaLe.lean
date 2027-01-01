import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Area.HypAreaSmul
import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.HypAreaIUnionLe

/-!
# The area of a fundamental domain of a subgroup of a reflection group

Archimedean step: T3 `IsWallSystem.hypArea_le`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane MeasureTheory CoxeterChamber

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

/-- If `W` is the union of the cosets `L (f k)`, where `k` runs over a finite type, then a set that
meets every `L`-orbit at most once has at most that number of times the area of the chamber. -/
theorem IsWallSystem.hypArea_le [Finite B] {o : ℍ} (ho : ∀ i, 0 < wall (n i) o)
    {L : Subgroup M.Group} {κ : Type} [Fintype κ] (f : κ → M.Group)
    (hF : ∀ w, ∃ g ∈ L, ∃ k, w = g * f k) {D : Set ℍ}
    (hD : MeasurableSet (((↑) : ℍ → ℂ) '' D))
    (hL : letI := h.action; ∀ g ∈ L, ∀ z ∈ D, g • z ∈ D → g = 1) :
    hypArea D ≤ Fintype.card κ * hypArea (chamber fun i => wall (n i)) := by
  letI := h.action
  have h1 := h.isReflectionAction
  letI : MeasurableSpace ℍ := borel ℍ
  haveI : BorelSpace ℍ := ⟨rfl⟩
  have hemb : MeasurableEmbedding ((↑) : ℍ → ℂ) := isOpenEmbedding_coe.measurableEmbedding
  have := h.countable ho
  rw [hemb.measurableSet_image] at hD
  set T := chamber fun i => wall (n i) with hTdef
  have hT : MeasurableSet T := by
    have : IsClosed T := by
      rw [hTdef, chamber, Set.setOf_forall]
      exact isClosed_iInter fun i => isClosed_le continuous_const (continuous_wall _)
    exact this.measurableSet
  have hsub : D ⊆ ⋃ k : κ, ⋃ g : L, D ∩ (((g : M.Group) * f k) • ·) '' T := by
    intro z hz
    obtain ⟨w, hw⟩ := h1.exists_smul_mem ho z
    obtain ⟨g, hg, k, h2⟩ := hF w⁻¹
    refine Set.mem_iUnion.2 ⟨k, Set.mem_iUnion.2 ⟨⟨g, hg⟩, hz, w • z, hw, ?_⟩⟩
    change (g * f k) • w • z = z
    rw [← h2, inv_smul_smul]
  calc hypArea D ≤ hypArea (⋃ k : κ, ⋃ g : L, D ∩ (((g : M.Group) * f k) • ·) '' T) :=
        lintegral_mono_set (Set.image_mono hsub)
    _ ≤ ∑' k : κ, ∑' g : L, hypArea (D ∩ (((g : M.Group) * f k) • ·) '' T) :=
        (hypArea_iUnion_le _).trans (ENNReal.tsum_le_tsum fun k => hypArea_iUnion_le _)
    _ ≤ ∑' _ : κ, hypArea T := ENNReal.tsum_le_tsum fun k =>
        h.tsum_hypArea_le hD hT hL (f k)
    _ = Fintype.card κ * hypArea T := by simp [tsum_fintype]

end MathlibExt.UpperHalfPlaneWall
