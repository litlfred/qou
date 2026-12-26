import Mathlib.RingTheory.Frobenius
import Mathlib.RingTheory.Invariant.Basic
import Mathlib.FieldTheory.Finite.GaloisField
import Mathlib.GroupTheory.Coset.Card
import Mathlib.GroupTheory.QuotientGroup.Basic

/-!
# Counting Frobenius elements at a prime

`G` is a finite group acting on `B` with invariants `A`. Let `Q` be a maximal ideal of `B` with
finite residue field, lying over `P`. The Frobenius elements at `Q` are the elements of the
stabilizer of `Q` that act on `B ⧸ Q` as `x ↦ x ^ #(A ⧸ P)`. They form a coset of the inertia
group, so their number times `[B ⧸ Q : A ⧸ P]` is the order of the stabilizer.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open scoped Pointwise

namespace GaloisCount

/-- The fibres of a group homomorphism over points of its range have the size of its kernel. -/
theorem card_fiber {H M : Type*} [Group H] [Group M] (f : H →* M) {g : H} :
    Nat.card (f ⁻¹' {f g}) = Nat.card f.ker := by
  refine Nat.card_congr
    { toFun := fun x => ⟨g⁻¹ * x, by
        rw [MonoidHom.mem_ker, map_mul, map_inv, show f x = f g from x.2, inv_mul_cancel]⟩
      invFun := fun h => ⟨g * h, by
        rw [Set.mem_preimage, Set.mem_singleton_iff, map_mul, h.2, mul_one]⟩
      left_inv := fun x => by simp
      right_inv := fun h => by simp }

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
  (G : Type*) [Group G] [MulSemiringAction G B] [SMulCommClass G A B]

/-- A Frobenius element at a prime `Q` fixes `Q`. -/
theorem smul_eq_of_isArithFrobAt {Q : Ideal B} [Q.IsPrime] {σ : G}
    (h : IsArithFrobAt A σ Q) : σ • Q = Q := by
  have h1 : Q.comap (MulSemiringAction.toAlgHom A B σ) = Q := AlgHom.IsArithFrobAt.comap_eq h
  have key : ∀ y, σ • y ∈ Q ↔ y ∈ Q := fun y => by
    conv_rhs => rw [← h1]
    rfl
  rw [Ideal.pointwise_smul_eq_comap]
  ext x
  rw [Ideal.mem_comap, ← key]
  change σ • (σ⁻¹ • x) ∈ Q ↔ x ∈ Q
  rw [smul_inv_smul]

variable [Finite G] [Algebra.IsInvariant A B G]

section residue

attribute [local instance] Ideal.Quotient.field

variable (Q : Ideal B) [hQ : Q.IsMaximal] [Finite (B ⧸ Q)]

include G in
theorem under_isMaximal : (Q.under A).IsMaximal :=
  haveI := Algebra.IsInvariant.isIntegral A B G
  Ideal.isMaximal_comap_of_isIntegral_of_isMaximal Q

variable [(Q.under A).IsMaximal]

instance : Finite (A ⧸ Q.under A) :=
  Finite.of_injective _ Ideal.algebraMap_quotient_injective

/-- The Frobenius of the residue field extension. -/
noncomputable def frobAut : (B ⧸ Q) ≃ₐ[A ⧸ Q.under A] (B ⧸ Q) :=
  letI := Fintype.ofFinite (A ⧸ Q.under A)
  FiniteField.frobeniusAlgEquivOfAlgebraic (A ⧸ Q.under A) (B ⧸ Q)

theorem frobAut_apply (x : B ⧸ Q) : frobAut (A := A) Q x = x ^ Nat.card (A ⧸ Q.under A) := by
  letI := Fintype.ofFinite (A ⧸ Q.under A)
  rw [Nat.card_eq_fintype_card]
  rfl

theorem stabilizerHom_eq_frobAut_iff (g : MulAction.stabilizer G Q) :
    Ideal.Quotient.stabilizerHom Q (Q.under A) G g = frobAut (A := A) Q ↔ IsArithFrobAt A (g : G) Q := by
  constructor
  · intro h x
    rw [← Ideal.Quotient.eq]
    have := DFunLike.congr_fun h (Ideal.Quotient.mk Q x)
    rw [Ideal.Quotient.stabilizerHom_apply, frobAut_apply] at this
    rw [map_pow]
    exact this
  · intro h
    refine AlgEquiv.ext fun x => ?_
    obtain ⟨x, rfl⟩ := Ideal.Quotient.mk_surjective x
    rw [Ideal.Quotient.stabilizerHom_apply, frobAut_apply, ← map_pow]
    exact Ideal.Quotient.eq.2 (h x)

/-- **Frobenius elements at `Q` form a coset of inertia**: their number times the residue degree
is the order of the stabilizer of `Q`. -/
theorem card_frob_mul_finrank :
    Nat.card {σ : G | IsArithFrobAt A σ Q} * Module.finrank (A ⧸ Q.under A) (B ⧸ Q) =
      Nat.card (MulAction.stabilizer G Q) := by
  let φ := Ideal.Quotient.stabilizerHom Q (Q.under A) G
  have hφ : Function.Surjective φ := Ideal.Quotient.stabilizerHom_surjective G (Q.under A) Q
  obtain ⟨g₀, hg₀⟩ := hφ (frobAut Q)
  have e : {σ : G | IsArithFrobAt A σ Q} ≃ φ ⁻¹' {φ g₀} :=
    { toFun := fun σ => ⟨⟨σ, smul_eq_of_isArithFrobAt G σ.2⟩, by
        rw [Set.mem_preimage, Set.mem_singleton_iff, hg₀]
        exact (stabilizerHom_eq_frobAut_iff G Q _).2 σ.2⟩
      invFun := fun g => ⟨g.1, by
        refine (stabilizerHom_eq_frobAut_iff G Q _).1 ?_
        rw [← hg₀]; exact g.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [Nat.card_congr e, card_fiber, Subgroup.card_eq_card_quotient_mul_card_subgroup φ.ker,
    Nat.card_congr (QuotientGroup.quotientKerEquivOfSurjective φ hφ).toEquiv,
    mul_comm]
  haveI : Module.Finite (A ⧸ Q.under A) (B ⧸ Q) := Module.Finite.of_finite
  rw [IsGalois.card_aut_eq_finrank]

end residue

end GaloisCount
