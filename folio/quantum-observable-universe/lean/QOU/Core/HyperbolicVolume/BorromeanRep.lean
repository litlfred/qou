import MathlibExt.BraidBlocks
import MathlibExt.LinkVolumeClass
import QOU.Core.HyperbolicVolume.BorromeanIndex

/-!
# The representation of the Borromean group over the Gaussian integers

The colouring `borVec` of the strands of `(σ₀ σ₁⁻¹)³` closes (`borromean_closed`), so it gives a
representation of the link group in `SL₂(ℤ[i])`, with image `borGroup`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open Mat2 SLtwo MathlibExt.LinkVolumeClass MathlibExt.BraidBlocks MathlibExt.CrossingChains
  MathlibExt.GateChains

theorem borWord_valid : Valid 2 borWord := by simp [Valid, borWord]

/-- The matrix of a vector, as a point of the set of all elements of `SL₂(ℤ[i])`. -/
def matPt (v : Vec GaussianInt) : (full (SLtwo GaussianInt)).Pts := ⟨par v, trivial⟩

/-- **The representation of the Borromean group over `ℤ[i]`**, and its image. -/
theorem exists_borromean_rep : ∃ ρ : LinkGroup 2 borWord →* SLtwo GaussianInt,
    (∀ k, ρ (x 2 borWord k) = par (borVec k)) ∧ ρ.range = borGroup := by
  have hcl : ∀ k ≤ 2, actW (SLtwo GaussianInt) borWord (matPt ∘ borVec) k = (matPt ∘ borVec) k := by
    intro k hk
    have h1 : matPt ∘ actW (SLtwo GaussianInt) borWord borVec
        = actW (SLtwo GaussianInt) borWord (matPt ∘ borVec) :=
      comp_actW matPt (MonoidHom.id _) (fun g v => Subtype.ext (par_smul g v)) (fun _ => rfl)
        borWord borVec
    rw [← h1]
    exact Subtype.ext (borromean_closed k hk)
  obtain ⟨ρ, hρ⟩ := exists_hom borWord_valid hcl
  have hx : ∀ k, ρ (x 2 borWord k) = par (borVec k) := by
    intro k
    have h1 : x 2 borWord k = x 2 borWord (min k 2) := by simp [x, fcol]
    have h2 : borVec (min k 2) = borVec k := by
      rcases Nat.lt_or_ge k 2 with h | h
      · rw [min_eq_left h.le]
      · rw [min_eq_right h]
        simp only [borVec]
        rw [if_neg (by omega : ¬ k = 0), if_neg (by omega : ¬ k = 1)]; rfl
    rw [h1, ← h2]; exact hρ _ (min_le_right _ _)
  refine ⟨ρ, hx, le_antisymm ?_ ?_⟩
  · rw [MonoidHom.range_eq_map, ← PresentedGroup.closure_range_of, MonoidHom.map_closure,
      Subgroup.closure_le]
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    have h := hx i
    have e : x 2 borWord i = PresentedGroup.of i := by
      simp [x, fcol, PresentedGroup.of, min_eq_left (Nat.lt_succ_iff.1 i.2)]
    rw [e] at h
    rw [h]
    exact Subgroup.subset_closure ⟨_, rfl⟩
  · refine (Subgroup.closure_le _).2 ?_
    rintro _ ⟨k, rfl⟩
    exact ⟨_, hx k⟩

end QOU.HyperbolicVolume
