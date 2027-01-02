import QOU.Transcendental.MassTheory.RootHalfTurn.BpInjective

/-!
# `halfTurn_mem`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.BraidImage`,
where the overview is.

Archimedean step: T1 halfTurn_mem
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction (braidPerm braidPerm_σ)

/-- The arrows between base configurations that act as braids. -/
def braidArrows : Subgroupoid (FundamentalGroupoid (confSet 3)) where
  arrows x y := {p | ∃ (π π' : Equiv.Perm (Fin 3)) (b : BraidGroup 2), x.as = bp π ∧ y.as = bp π' ∧
    braidPerm 2 b = π' * π⁻¹ ∧
    ∀ (A : Type) [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
      (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ),
      permU ρ π' * transpQ ρ κ c p * (permU ρ π)⁻¹ = kzBraidRep ρ κ c b}
  inv := by
    rintro x y p ⟨π, π', b, hx, hy, hb, h⟩
    refine ⟨π', π, b⁻¹, hy, hx, by rw [map_inv, hb]; group, fun A _ _ _ ρ κ c => ?_⟩
    rw [transpQ_inv, map_inv, ← h A ρ κ c]
    group
  mul := by
    rintro x y z p ⟨π, π', b, hx, hy, hb, h⟩ q ⟨τ, τ', b', hx', hy', hb', h'⟩
    obtain rfl : π' = τ := bp_injective (hy.symm.trans hx')
    refine ⟨π, τ', b' * b, hx, hy', by rw [map_mul, hb, hb']; group, fun A _ _ _ ρ κ c => ?_⟩
    rw [transpQ_comp, map_mul, ← h A ρ κ c, ← h' A ρ κ c]
    group

/-- The half turns are braid generators. -/
lemma halfTurn_mem (x y : FundamentalGroupoid (confSet 3)) :
    halfTurnArrows 2 x y ⊆ braidArrows.arrows x y := by
  rintro _ ⟨j, π, γ, hγ, rfl⟩
  have hx : x.as = bp π := Subtype.ext (by
    rw [bp_val, ← γ.source, hγ 0]; simp [genPath_zero, basePt_comp])
  have hy : y.as = bp (Equiv.swap j.castSucc j.succ * π) := Subtype.ext (by
    rw [bp_val, ← γ.target, hγ 1]; simp [genPath_one, basePt_comp])
  refine ⟨π, _, σ j, hx, hy, by rw [braidPerm_σ, mul_inv_cancel_right],
    fun A _ _ _ ρ κ c => Units.ext ?_⟩
  have e := transport_flatCocycle_eq (isOpen_confSet 3) (kzForm_isFlatOn ρ κ c)
    (fun t _ => (hasDerivAt_genPath_comp j π t).hasDerivWithinAt)
    (continuous_genPath'_comp j π).continuousOn ((genFund_spec ρ κ c j).comp_perm π) γ hγ
  have e' : (transpQ ρ κ c ⟦γ⟧ : A) = ρ π⁻¹ * genFund ρ κ c j 1 * ρ π := e
  have h1 : ρ π * ρ π⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  rw [Units.val_mul, Units.val_mul, e', ← permU_inv, permU_val, permU_val, map_mul, kzBraidRep_σ]
  simp only [mul_assoc]
  rw [h1, mul_one, ← mul_assoc (ρ π), h1, one_mul]
  rfl

end QOU.Mass.RootHalfTurn
