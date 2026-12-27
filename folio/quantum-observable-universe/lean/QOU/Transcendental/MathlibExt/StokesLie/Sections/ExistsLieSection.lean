import QOU.Transcendental.MathlibExt.StokesLie.Sections.ExistsSection

/-!
# Sections of the Lie algebra sheaf and of the bundle: `exists_lieSection`

A step of `Sections`.

Archimedean step: T2 exists_lieSection
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {ι : Type*} [LinearOrder ι] {V : ι → Type*} [∀ i, NormedAddCommGroup (V i)]
  [∀ i, NormedSpace ℂ (V i)]

namespace Graded

variable (M : Graded ℂ ι V)

/-- **Every holomorphic section of the bundle comes from a section of the sheaf of Lie
algebras.** -/
theorem exists_lieSection {q : ℂˣ} (hq : 1 < ‖(q : ℂ)‖) {S : ι → ι → Prop} [DecidableRel S]
    (hS : ∀ i j, S i j → i < j) {D : Set (ℂˣ ⧸ Subgroup.zpowers q)}
    {s : ℂˣ ⧸ Subgroup.zpowers q → M.Total q S} (hs : M.IsSection q S D s) :
    ∃ f, M.LieSection q S (QuotientGroup.mk ⁻¹' D) f ∧ ∀ z : ℂˣ,
      (z : ℂˣ ⧸ Subgroup.zpowers q) ∈ D → s z = M.cls q S z (M.res S (f z)) := by
  obtain ⟨-, X, hX, hsX⟩ := hs
  let f : ℂˣ → ∀ i j : ι, V j →L[ℂ] V i := fun z i j => if h : S i j then X z ⟨(i, j), h⟩ else 0
  have hf : ∀ z, M.res S (f z) = X z := fun z => funext fun p => dif_pos p.2
  refine ⟨f, (M.lieSection_iff hq hS (inv_preimage q D) f).2 ⟨fun z _ i j h => dif_neg h,
    fun i j => ?_, fun i j => ?_⟩, fun z hz => by rw [hf, hsX z hz]⟩
  · by_cases h : S i j
    · simpa only [f, dif_pos h] using hX ⟨(i, j), h⟩
    · simpa only [f, dif_neg h] using holoOn_zero _
  · intro z hz hqz
    by_cases h : S i j
    · have h1 := (hsX _ hqz).symm.trans ((congrArg s (mk_mul q z)).trans (hsX z hz))
      rw [← M.cls_step q S z] at h1
      have h2 := congrFun (M.cls_injective (zpow_eq_one hq) S _ h1) ⟨(i, j), h⟩
      simp only [f, dif_pos h]
      rw [h2, homOp_apply]
    · simp only [f, dif_neg h, map_zero, smul_zero]

end Graded

end MathlibExt.StokesLie
