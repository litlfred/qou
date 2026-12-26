import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.GroupTheory.Index

/-!
# A free subgroup of finite index in a finitely generated abelian group

`CommGroup.exists_free_finiteIndex`: a finitely generated commutative group `B` contains a subgroup of finite
index isomorphic to `Zʳ`, where `Z` is infinite cyclic, written as the free group on one generator in the
universe of `B`.
-/

set_option autoImplicit false

universe u

/-- The free group on one generator is `ℤ`. -/
def FreeGroup.punitMulEquiv : FreeGroup PUnit.{u + 1} ≃* Multiplicative ℤ :=
  MonoidHom.toMulEquiv (FreeGroup.lift fun _ => Multiplicative.ofAdd 1)
    (zpowersHom (FreeGroup PUnit.{u + 1}) (FreeGroup.of PUnit.unit))
    (FreeGroup.ext_hom _ _ fun _ => by
      rw [MonoidHom.comp_apply, FreeGroup.lift_apply_of]
      exact zpow_one (FreeGroup.of PUnit.unit))
    (MonoidHom.ext_mint (by
      rw [MonoidHom.comp_apply, zpowersHom_apply, toAdd_ofAdd, zpow_one, FreeGroup.lift_apply_of]
      rfl))

namespace CommGroup

/-- **A finitely generated abelian group has a free subgroup of finite index.** -/
theorem exists_free_finiteIndex (B : Type u) [CommGroup B] [Group.FG B] :
    ∃ (r : ℕ) (φ : (Fin r → FreeGroup PUnit.{u + 1}) →* B), Function.Injective φ ∧ φ.range.FiniteIndex := by
  obtain ⟨r, ι, _, p, hp, a, ⟨e⟩⟩ := AddCommGroup.equiv_free_prod_directSum_zmod (Additive B)
  have (i : ι) : NeZero (p i ^ a i) := ⟨pow_ne_zero _ (hp i).ne_zero⟩
  have : Finite (DirectSum ι fun i => ZMod (p i ^ a i)) := Finite.of_injective _ DFunLike.coe_injective
  let D := DirectSum ι fun i => ZMod (p i ^ a i)
  let v : (Fin r → FreeGroup PUnit.{u + 1}) ≃* Multiplicative (Fin r →₀ ℤ) :=
    (MulEquiv.piCongrRight fun _ => FreeGroup.punitMulEquiv).trans
      (AddEquiv.toMultiplicative (Finsupp.linearEquivFunOnFinite ℤ ℤ (Fin r)).toAddEquiv.symm)
  let i₁ : Multiplicative (Fin r →₀ ℤ) →* B :=
    AddMonoidHom.toMultiplicative (e.symm.toAddMonoidHom.comp (AddMonoidHom.inl _ D))
  let q : B →* Multiplicative D :=
    AddMonoidHom.toMultiplicative ((AddMonoidHom.snd _ D).comp e.toAddMonoidHom)
  have hi : Function.Injective i₁ := fun x y h => congrArg Prod.fst (e.symm.injective h)
  have hr : (i₁.comp v.toMonoidHom).range = q.ker := by
    refine le_antisymm ?_ fun b hb => ?_
    · rintro _ ⟨x, rfl⟩
      exact congrArg Prod.snd (e.apply_symm_apply (Multiplicative.toAdd (v x), 0))
    · refine ⟨v.symm (Multiplicative.ofAdd (e (Additive.ofMul b)).1), ?_⟩
      refine (congrArg i₁ (v.apply_symm_apply _)).trans ?_
      have h : ((e (Additive.ofMul b)).1, (0 : D)) = e (Additive.ofMul b) :=
        Prod.ext rfl (show (e (Additive.ofMul b)).2 = 0 from hb).symm
      exact (congrArg e.symm h).trans (e.symm_apply_apply (Additive.ofMul b))
  refine ⟨r, i₁.comp v.toMonoidHom, hi.comp v.injective, hr ▸ ?_⟩
  exact inferInstanceAs q.ker.FiniteIndex

end CommGroup
