/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Group.UniqueProds.VectorSpace
import Mathlib.FieldTheory.Galois.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.RingTheory.Localization.Integral
import QOU.Transcendental.MathlibExt.HermiteLindemann.ExpSum

/-!
# The Hermite–Lindemann theorem

`e^α` is transcendental for every algebraic `α ≠ 0`.

If `e^α` were a root of an integer polynomial `Q ≠ 0`, then `Q(e^α) = 0` would be a relation in the
group ring `ℤ[L]` of the additive group of `L`, the splitting field of the minimal polynomial of `α`. That ring is a domain,
so the product of the conjugates of this relation, times a suitable orbit sum, is an invariant
element with non-zero constant coefficient at which the exponential sum still vanishes
(`AddMonoidAlgebra.exists_invariant_of_polynomial_root`). This contradicts
`Complex.HermiteLindemann.sum_exp_ne_zero`.

Archimedean step: T3 `transcendental_exp`

-- Ref: [lindemann1882]
-/

set_option autoImplicit false

namespace Complex

open Polynomial Finset IntermediateField

/-- **Hermite–Lindemann**: `e^α` is transcendental for algebraic `α ≠ 0`. -/
theorem transcendental_exp {α : ℂ} (hα : IsAlgebraic ℚ α) (hα0 : α ≠ 0) :
    Transcendental ℚ (Complex.exp α) := by
  intro hw
  obtain ⟨Q, hQ0, hQ⟩ := (IsFractionRing.isAlgebraic_iff ℤ ℚ ℂ).mpr hw
  let P := minpoly ℚ α
  have hP : P ≠ 0 := minpoly.ne_zero hα.isIntegral
  let L := adjoin ℚ (P.rootSet ℂ)
  haveI : P.IsSplittingField ℚ L := adjoin_rootSet_isSplittingField (IsAlgClosed.splits_codomain P)
  haveI : FiniteDimensional ℚ L := IsSplittingField.finiteDimensional L P
  haveI : IsGalois ℚ L :=
    IsGalois.of_separable_splitting_field (p := P) (minpoly.irreducible hα.isIntegral).separable
  let G := L ≃ₐ[ℚ] L
  haveI : Fintype G := Fintype.ofFinite G
  let φ : L →+* ℂ := algebraMap L ℂ
  let α' : L := ⟨α, subset_adjoin ℚ _ ((mem_rootSet_of_ne hP).mpr (minpoly.aeval ℚ α))⟩
  have hα' : α' ≠ 0 := fun h => hα0 (congrArg Subtype.val h)
  let ev : AddMonoidAlgebra ℤ L →+* ℂ :=
    (AddMonoidAlgebra.lift ℤ L ℂ (Complex.expMonoidHom.comp
      (AddMonoidHom.toMultiplicative φ.toAddMonoidHom))).toRingHom
  have hev : ∀ E : AddMonoidAlgebra ℤ L,
      ev E = ∑ β ∈ E.support, (E β : ℂ) * Complex.exp (φ β) := by
    intro E
    change AddMonoidAlgebra.lift ℤ L ℂ _ E = _
    rw [AddMonoidAlgebra.lift_apply, Finsupp.sum]
    refine sum_congr rfl fun β _ => ?_
    rw [zsmul_eq_mul]
    rfl
  have hinj : Function.Injective fun k : ℕ => k • α' := fun j k h => by
    have : (j : L) * α' = k * α' := by simpa using h
    exact_mod_cast mul_right_cancel₀ hα' this
  have hroot : aeval (ev (AddMonoidAlgebra.single α' 1)) Q = 0 := by
    have : ev (AddMonoidAlgebra.single α' 1) = Complex.exp α := by
      change AddMonoidAlgebra.lift ℤ L ℂ _ _ = _
      rw [AddMonoidAlgebra.lift_single, one_smul]
      rfl
    rw [this, hQ]
  obtain ⟨E, hE, hE0, hEv⟩ :=
    AddMonoidAlgebra.exists_invariant_of_polynomial_root (G := G) ev hinj hQ0 hroot
  refine HermiteLindemann.sum_exp_ne_zero (G := G) φ ?_ hE hE0 ?_ ((hev E).symm.trans hEv)
  · intro x hx hfix
    obtain ⟨r, rfl⟩ := (IsGalois.mem_range_algebraMap_iff_fixed x).mpr hfix
    obtain ⟨t, rfl⟩ := IsIntegrallyClosed.isIntegral_iff.mp
      ((isIntegral_algebraMap_iff (algebraMap ℚ L).injective).mp hx)
    exact ⟨t, by simp⟩
  · intro β _
    exact (IsFractionRing.isAlgebraic_iff ℤ ℚ L).mpr (Algebra.IsAlgebraic.isAlgebraic β)

end Complex
