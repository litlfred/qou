import Mathlib.RingTheory.Idempotents
import Mathlib.Algebra.Module.Opposite
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Module.Submodule.LinearMap
import Mathlib.Tactic.NoncommRing

/-!
# Homomorphisms between the right ideals `eA` and `fA`

A. Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group* (1999), Lemma 2.20:
for idempotents `e`, `f` of an algebra `A`, evaluation at `e` is an isomorphism
`Hom_A(eA, fA) ≅ f A e` (`homEquiv`), and for `e = f` it is an isomorphism of algebras
`End_A(eA) ≅ e A e` (`endEquiv`).

Right modules are modules over `Aᵐᵒᵖ`. The ground ring `R` is any commutative ring.
-/

-- Ref: [mathas1999] Lemma 2.20 (p. 15).

open MulOpposite

namespace MathlibExt.IdempotentHom

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The right ideal `e A`. -/
def rightIdeal (e : A) : Submodule Aᵐᵒᵖ A where
  carrier := {x | ∃ a, x = e * a}
  add_mem' := by
    rintro _ _ ⟨a, rfl⟩ ⟨b, rfl⟩
    exact ⟨a + b, (mul_add e a b).symm⟩
  zero_mem' := ⟨0, (mul_zero e).symm⟩
  smul_mem' := by
    rintro c _ ⟨a, rfl⟩
    exact ⟨a * c.unop, by rw [← mul_assoc]; rfl⟩

theorem self_mem {e : A} (he : IsIdempotentElem e) : e ∈ rightIdeal e := ⟨e, he.eq.symm⟩

theorem mul_of_mem {e : A} (he : IsIdempotentElem e) {x : A} (hx : x ∈ rightIdeal e) :
    e * x = x := by
  obtain ⟨a, rfl⟩ := hx
  rw [← mul_assoc, he.eq]

variable (R) in
/-- The `R`-module `f A e`. -/
def sandwich (f e : A) : Submodule R A where
  carrier := {x | ∃ a, x = f * a * e}
  add_mem' := by
    rintro _ _ ⟨a, rfl⟩ ⟨b, rfl⟩
    exact ⟨a + b, by rw [mul_add, add_mul]⟩
  zero_mem' := ⟨0, by rw [mul_zero, zero_mul]⟩
  smul_mem' := by
    rintro r _ ⟨a, rfl⟩
    exact ⟨r • a, by rw [mul_smul_comm, smul_mul_assoc]⟩

/-- A homomorphism on `e A` is multiplication by its value at `e`. -/
theorem apply_eq {e : A} (he : IsIdempotentElem e) {M : Submodule Aᵐᵒᵖ A}
    (φ : rightIdeal e →ₗ[Aᵐᵒᵖ] M) (x : rightIdeal e) :
    (φ x : A) = (φ ⟨e, self_mem he⟩ : A) * x := by
  have h : x = op (x : A) • (⟨e, self_mem he⟩ : rightIdeal e) :=
    Subtype.ext (mul_of_mem he x.2).symm
  conv_lhs => rw [h, map_smul]
  rfl

variable (R) in
/-- **`Hom_A(eA, fA) ≅ f A e`**, `φ ↦ φ(e)`, as `R`-modules. -/
def homEquiv {e f : A} (he : IsIdempotentElem e) (hf : IsIdempotentElem f) :
    (rightIdeal e →ₗ[Aᵐᵒᵖ] rightIdeal f) ≃ₗ[R] sandwich R f e where
  toFun φ := ⟨φ ⟨e, self_mem he⟩, φ ⟨e, self_mem he⟩, by
    rw [mul_of_mem hf (φ _).2]
    exact apply_eq he φ ⟨e, self_mem he⟩⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun x :=
    { toFun := fun y => ⟨x * y, by
        obtain ⟨a, ha⟩ := x.2
        exact ⟨a * e * y, by rw [ha]; noncomm_ring⟩⟩
      map_add' := fun y z => Subtype.ext (mul_add _ _ _)
      map_smul' := fun c y => Subtype.ext (mul_assoc _ _ _).symm }
  left_inv φ := LinearMap.ext fun x => Subtype.ext (apply_eq he φ x).symm
  right_inv x := Subtype.ext (by
    obtain ⟨a, ha⟩ := x.2
    change (x : A) * e = x
    rw [ha, mul_assoc, he.eq])

/-- **`End_A(eA) ≅ e A e`**, `φ ↦ φ(e)`, as rings; the unit of `e A e` is `e`. -/
def endEquiv {e : A} (he : IsIdempotentElem e) :
    Module.End Aᵐᵒᵖ (rightIdeal e) ≃+* he.Corner where
  toFun φ := ⟨φ ⟨e, self_mem he⟩, (Subsemigroup.mem_corner_iff he).2
    ⟨mul_of_mem he (φ _).2, (apply_eq he φ ⟨e, self_mem he⟩).symm⟩⟩
  invFun x := (homEquiv ℤ he he).symm ⟨x.1, x.1, by
    have h := (Subsemigroup.mem_corner_iff he).1 x.2
    rw [h.1, h.2]⟩
  left_inv φ := (homEquiv ℤ he he).symm_apply_apply φ
  right_inv x := Subtype.ext ((Subsemigroup.mem_corner_iff he).1 x.2).2
  map_mul' φ ψ := Subtype.ext (apply_eq he φ (ψ ⟨e, self_mem he⟩))
  map_add' _ _ := rfl

/-- **Mathas (1999), Lemma 2.20.** Let `e` and `f` be idempotents of an algebra `A` over a
commutative ring `R`. Then `φ ↦ φ(e)` is an isomorphism of `R`-modules from `Hom_A(eA, fA)` to
`f A e`. If `e = f`, it is an isomorphism of algebras from `End_A(eA)` to `e A e`.
Cited result: hecke-alg#lemma:2.20 -/
theorem lemma_2_20 {e f : A} (he : IsIdempotentElem e) (hf : IsIdempotentElem f) :
    (∃ F : (rightIdeal e →ₗ[Aᵐᵒᵖ] rightIdeal f) ≃ₗ[R] sandwich R f e,
      ∀ φ, (F φ : A) = φ ⟨e, self_mem he⟩) ∧
    ∃ G : Module.End Aᵐᵒᵖ (rightIdeal e) ≃+* he.Corner,
      (∀ φ, (G φ).1 = (φ ⟨e, self_mem he⟩ : A)) ∧ ∀ (r : R) φ, (G (r • φ)).1 = r • (G φ).1 :=
  ⟨⟨homEquiv R he hf, fun _ => rfl⟩, endEquiv he, fun _ => rfl, fun _ _ => rfl⟩

end MathlibExt.IdempotentHom
