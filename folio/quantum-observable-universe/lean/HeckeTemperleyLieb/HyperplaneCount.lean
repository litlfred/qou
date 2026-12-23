import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.FieldTheory.Finiteness
import Mathlib.LinearAlgebra.Projectivization.Cardinality

/-!
# Hyperplanes of a subspace that contain a given subspace

Over a finite field with `q` elements, the number `θ` of hyperplanes `U` of `W` with
`A ≤ U` satisfies `θ (q − 1) + 1 = q ^ (dim W − dim A)`.
-/

namespace QOU.Springer

open Module Submodule

variable {F V : Type} [Field F] [AddCommGroup V] [Module F V] [FiniteDimensional F V]

/-- The hyperplanes of `W` that contain `A`. -/
def Hyper (A W : Submodule F V) : Set (Submodule F V) :=
  {U | A ≤ U ∧ U ≤ W ∧ finrank F U + 1 = finrank F W}

/-- Hyperplanes of `W` through `A` are the lines in the annihilator of `A` in `W*`. -/
noncomputable def hyperEquiv (A W : Submodule F V) (hA : A ≤ W) :
    Hyper A W ≃ Projectivization F (A.submoduleOf W).dualAnnihilator := by
  let D := (A.submoduleOf W).dualAnnihilator
  let e1 : Hyper A W ≃ {P : Submodule F W // A.submoduleOf W ≤ P ∧ finrank F P + 1 = finrank F W} :=
    { toFun := fun U => ⟨U.1.submoduleOf W, Submodule.comap_mono U.2.1, by
        rw [(submoduleOfEquivOfLe U.2.2.1).finrank_eq]; exact U.2.2.2⟩
      invFun := fun P => ⟨P.1.map W.subtype, by
        refine ⟨fun a ha => ⟨⟨a, hA ha⟩, P.2.1 ha, rfl⟩, map_subtype_le _ _, ?_⟩
        rw [LinearEquiv.finrank_eq (equivMapOfInjective _ W.injective_subtype P.1).symm]
        exact P.2.2⟩
      left_inv := fun U => Subtype.ext (by
        show (U.1.comap W.subtype).map W.subtype = U.1
        rw [map_comap_subtype, inf_eq_right]; exact U.2.2.1)
      right_inv := fun P => Subtype.ext (by
        show (P.1.map W.subtype).comap W.subtype = P.1
        exact comap_map_eq_of_injective W.injective_subtype _) }
  let e2 : {P : Submodule F W // A.submoduleOf W ≤ P ∧ finrank F P + 1 = finrank F W} ≃
      {L : Submodule F (Dual F W) // L ≤ D ∧ finrank F L = 1} :=
    Equiv.subtypeEquiv (Subspace.orderIsoFiniteDimensional (K := F) (V := W)).toEquiv fun P => by
      show _ ↔ P.dualAnnihilator ≤ D ∧ finrank F P.dualAnnihilator = 1
      have := Subspace.finrank_add_finrank_dualAnnihilator_eq P
      rw [Subspace.dualAnnihilator_le_dualAnnihilator_iff]
      exact and_congr_right fun _ => by omega
  let e3 : {L : Submodule F (Dual F W) // L ≤ D ∧ finrank F L = 1} ≃
      {L : Submodule F D // finrank F L = 1} :=
    { toFun := fun L => ⟨L.1.submoduleOf D, by
        rw [(submoduleOfEquivOfLe L.2.1).finrank_eq]; exact L.2.2⟩
      invFun := fun L => ⟨L.1.map D.subtype, map_subtype_le _ _, by
        rw [LinearEquiv.finrank_eq (equivMapOfInjective _ D.injective_subtype L.1).symm]
        exact L.2⟩
      left_inv := fun L => Subtype.ext (by
        show (L.1.comap D.subtype).map D.subtype = L.1
        rw [map_comap_subtype, inf_eq_right]; exact L.2.1)
      right_inv := fun L => Subtype.ext
        (comap_map_eq_of_injective D.injective_subtype _) }
  exact e1.trans (e2.trans (e3.trans (Projectivization.equivSubmodule F D).symm))

/-- **The number of hyperplanes of `W` through `A`.** -/
theorem card_hyper [Finite F] (A W : Submodule F V) (hA : A ≤ W) :
    Nat.card (Hyper A W) * (Nat.card F - 1) + 1 = Nat.card F ^ (finrank F W - finrank F A) := by
  haveI : Finite (Dual F W) := Module.finite_of_finite F
  haveI : Finite (A.submoduleOf W).dualAnnihilator := inferInstance
  rw [Nat.card_congr (hyperEquiv A W hA), ← Projectivization.card', Module.natCard_eq_pow_finrank (K := F)]
  congr 1
  have h1 := Subspace.finrank_add_finrank_dualAnnihilator_eq (A.submoduleOf W)
  rw [(submoduleOfEquivOfLe hA).finrank_eq] at h1
  omega

omit [FiniteDimensional F V] in
/-- A finite space has finitely many subspaces. -/
theorem finite_submodule [Finite V] : Finite (Submodule F V) :=
  Finite.of_injective (fun U : Submodule F V => (U : Set V)) SetLike.coe_injective

end QOU.Springer
