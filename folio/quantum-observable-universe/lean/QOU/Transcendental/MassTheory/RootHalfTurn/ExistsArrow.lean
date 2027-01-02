import QOU.Transcendental.MassTheory.RootHalfTurn.HalfTurnMem

/-!
# `exists_arrow`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.BraidImage`,
where the overview is.

Archimedean step: T1 exists_arrow
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)

/-- Every order of the base configuration is reached from any other by half turns. -/
lemma exists_arrow (τ π : Equiv.Perm (Fin 3)) :
    ∃ p : FundamentalGroupoid.mk (bp π) ⟶ FundamentalGroupoid.mk (bp (τ * π)),
      p ∈ (Subgroupoid.generated (halfTurnArrows 2)).arrows _ _ := by
  have hτ : τ ∈ Submonoid.closure (Set.range fun i : Fin 2 => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction hτ using Submonoid.closure_induction generalizing π with
  | mem τ h =>
    obtain ⟨j, rfl⟩ := h
    let γ : Path (bp π) (bp (Equiv.swap j.castSucc j.succ * π)) :=
      { toFun := fun t => permC π ⟨genPath j t, kzRegion_subset_injective _ (genPath_mem j t.2)⟩
        continuous_toFun := by
          refine (permC π).continuous.comp (Continuous.subtype_mk ?_ _)
          exact (continuous_iff_continuousAt.mpr fun t => (hasDerivAt_genPath j t).continuousAt).comp
            continuous_subtype_val
        source' := Subtype.ext (by rw [bp_val]; simp [permC, genPath_zero, basePt_comp])
        target' := Subtype.ext (by rw [bp_val]; simp [permC, genPath_one, basePt_comp]) }
    exact ⟨⟦γ⟧, Subgroupoid.subset_generated _ _ _ ⟨j, π, γ, fun t => rfl, rfl⟩⟩
  | one =>
    obtain ⟨p, hp⟩ : ∃ p : FundamentalGroupoid.mk (bp π) ⟶ FundamentalGroupoid.mk (bp π),
        p ∈ (Subgroupoid.generated (halfTurnArrows 2)).arrows _ _ := by
      let γ : Path (bp π) (bp (Equiv.swap (0 : Fin 2).castSucc (0 : Fin 2).succ * π)) :=
        { toFun := fun t => permC π ⟨genPath 0 t, kzRegion_subset_injective _ (genPath_mem 0 t.2)⟩
          continuous_toFun := by
            refine (permC π).continuous.comp (Continuous.subtype_mk ?_ _)
            exact (continuous_iff_continuousAt.mpr fun t =>
              (hasDerivAt_genPath 0 t).continuousAt).comp continuous_subtype_val
          source' := Subtype.ext (by rw [bp_val]; simp [permC, genPath_zero, basePt_comp])
          target' := Subtype.ext (by rw [bp_val]; simp [permC, genPath_one, basePt_comp]) }
      have h : (⟦γ⟧ : FundamentalGroupoid.mk (bp π) ⟶ FundamentalGroupoid.mk _) ∈
          (Subgroupoid.generated (halfTurnArrows 2)).arrows _ _ :=
        Subgroupoid.subset_generated _ _ _ ⟨0, π, γ, fun t => rfl, rfl⟩
      exact ⟨_, Subgroupoid.mul _ h (Subgroupoid.inv _ h)⟩
    rw [one_mul]
    exact ⟨p, hp⟩
  | mul τ τ' _ _ h h' =>
    obtain ⟨p, hp⟩ := h' π
    obtain ⟨q, hq⟩ := h (τ' * π)
    rw [mul_assoc]
    exact ⟨p ≫ q, Subgroupoid.mul _ hp hq⟩

end QOU.Mass.RootHalfTurn
