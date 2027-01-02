import QOU.Transcendental.MassTheory.RootHalfTurn.MemBraidArrows

/-!
# The monodromy of every motion of three points is that of a braid

Let `γ` be a path of configurations of three points from `x` to `x ∘ π`, so that it returns to the
same set of points. `exists_braid` gives a braid `b ∈ B₃` with permutation `π` such that for every
representation `ρ` of `S₃` and every coupling `κ` the monodromy `ρ(π) T(γ)` of the
Knizhnik-Zamolodchikov connection is `g θ(b) g⁻¹`, where `θ = kzBraidRep ρ κ c` and `g` is the
transport from the base configuration to `x`. The braid depends on the motion `γ` only, and not on
`ρ`, `κ`, `c`.

The proof uses that the half turns generate all motions (`artin_generation`).

Archimedean step: T1 exists_braid
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)

/-- **The monodromy of every motion is that of a braid.** -/
theorem exists_braid {x : confSet 3} (π : Equiv.Perm (Fin 3)) (α : Path (bp 1) x)
    (γ : Path x (permC π x)) :
    ∃ b : BraidGroup 2, braidPerm 2 b = π ∧
      ∀ (A : Type) [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
        (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ),
        permU ρ π * transp ρ κ c γ =
          transp ρ κ c α * kzBraidRep ρ κ c b * (transp ρ κ c α)⁻¹ := by
  have e : permC π (bp 1) = bp π := Subtype.ext (by rw [bp_val]; simp [bp, permC, basePt₁, basePt_comp])
  let δ : Path (bp π) (permC π x) := (α.map (permC π).continuous).cast e.symm rfl
  obtain ⟨π₀, π', b, h1, h2, hb, h⟩ := mem_braidArrows π ⟦(α.trans γ).trans δ.symm⟧
  obtain rfl : 1 = π₀ := bp_injective h1
  obtain rfl : π = π' := bp_injective h2
  refine ⟨b, by rw [hb, inv_one, mul_one], fun A _ _ _ ρ κ c => ?_⟩
  have h3 := h A ρ κ c
  have h4 : transp ρ κ c δ = (permU ρ π)⁻¹ * transp ρ κ c α * permU ρ π := by
    rw [← transp_perm]
    rfl
  have h5 : transp ρ κ c δ.symm = (transp ρ κ c δ)⁻¹ := by
    unfold transp; rw [LocalCocycle.transport_symm, MulOpposite.unop_inv]
  have h6 : permU ρ (1 : Equiv.Perm (Fin 3)) = 1 := map_one _
  rw [transpQ_mk, transp_trans, transp_trans, h5, h4, h6] at h3
  rw [← h3]
  group

end QOU.Mass.RootHalfTurn
