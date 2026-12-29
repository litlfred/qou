import Mathlib.Algebra.EuclideanDomain.Int
import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.RingTheory.PrincipalIdealDomain

/-!
# Integral coordinates in a torsion-free abelian group

Finitely many elements of a torsion-free abelian group are integral combinations of finitely many
elements that are independent over the integers.
-/

set_option autoImplicit false

namespace AddCommGroup

open Finset

theorem exists_int_coordinates {V : Type*} [AddCommGroup V] [IsAddTorsionFree V] {κ : Type*}
    [Finite κ] (v : κ → V) : ∃ (r : ℕ) (e : Fin r → V) (c : κ → Fin r → ℤ),
      (∀ k, v k = ∑ a, c k a • e a) ∧ ∀ n : Fin r → ℤ, ∑ a, n a • e a = 0 → n = 0 := by
  let S : Submodule ℤ V := Submodule.span ℤ (Set.range v)
  haveI : Module.Finite ℤ S := Module.Finite.span_of_finite ℤ (Set.finite_range v)
  haveI : HasUniqueDiv V := ⟨fun _ hn a b hab =>
    IsAddTorsionFree.eq_of_nsmul_eq_nsmul_of_addCommute hn (AddCommute.all a b) hab⟩
  haveI : Module.IsTorsionFree ℤ S :=
    S.injective_subtype.moduleIsTorsionFree _ fun _ _ => rfl
  haveI : Module.Free ℤ S := Module.free_of_finite_type_torsion_free'
  let b := (Module.Free.chooseBasis ℤ S).reindex (Fintype.equivFin _)
  have hv : ∀ k, v k ∈ S := fun k => Submodule.subset_span ⟨k, rfl⟩
  refine ⟨_, fun a => (b a : V), fun k a => b.repr ⟨v k, hv k⟩ a, fun k => ?_, fun n hn => ?_⟩
  · refine (congrArg S.subtype (b.sum_repr ⟨v k, hv k⟩)).symm.trans ?_
    rw [map_sum]
    exact sum_congr rfl fun a _ => map_smul S.subtype _ _
  · have h : ∑ a, n a • b a = 0 := Subtype.ext (by simpa using hn)
    exact funext fun a => Fintype.linearIndependent_iff.1 b.linearIndependent n h a

end AddCommGroup
