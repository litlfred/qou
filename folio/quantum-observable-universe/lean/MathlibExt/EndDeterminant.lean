import Mathlib.Data.Fintype.Option
import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.Norm.Transitivity

/-!
# Determinants of left multiplications

Let `R` be a commutative ring and `V` a free module of finite rank `n`.  The left multiplication by
an endomorphism `x` on `End(V)` has determinant `det(x)ⁿ`.  The determinant of a product of linear
maps is the product of the determinants, also when the factors are different modules.

* `EndDeterminant.det_piMap`: the product.
* `EndDeterminant.det_mulLeft_end`: the left multiplication on `End(V)`.
-/

namespace MathlibExt.EndDeterminant

universe v

variable {R : Type*} [CommRing R]

theorem det_mulLeft_end {V : Type*} [AddCommGroup V] [Module R V] [Module.Free R V]
    [Module.Finite R V] (x : Module.End R V) :
    LinearMap.det (LinearMap.mulLeft R x) = LinearMap.det x ^ Module.finrank R V := by
  nontriviality R
  let b := Module.finBasis R V
  let e : (Fin (Module.finrank R V) → V) ≃ₗ[R] Module.End R V := b.constr R
  have h : LinearMap.mulLeft R x = e.toLinearMap ∘ₗ
      (LinearMap.pi fun i : Fin (Module.finrank R V) => x ∘ₗ LinearMap.proj i) ∘ₗ
          e.symm.toLinearMap := by
    refine LinearMap.ext fun y => ?_
    obtain ⟨v, rfl⟩ := e.surjective y
    refine b.ext fun i => ?_
    change x (e v (b i)) = e (fun j => x (e.symm (e v) j)) (b i)
    rw [e.symm_apply_apply, b.constr_basis, b.constr_basis]
  rw [h, LinearMap.det_conj, LinearMap.det_pi, Finset.prod_const, Finset.card_univ,
    Fintype.card_fin]

/-- The product of linear maps. -/
def piMap {ι : Type*} {E : ι → Type*} [∀ i, AddCommGroup (E i)] [∀ i, Module R (E i)]
    (f : ∀ i, E i →ₗ[R] E i) : (∀ i, E i) →ₗ[R] ∀ i, E i :=
  LinearMap.pi fun i => f i ∘ₗ LinearMap.proj i

theorem det_piMap {ι : Type*} [Fintype ι] {E : ι → Type v} [∀ i, AddCommGroup (E i)]
    [∀ i, Module R (E i)] [∀ i, Module.Free R (E i)] [∀ i, Module.Finite R (E i)]
    (f : ∀ i, E i →ₗ[R] E i) :
    LinearMap.det (piMap f) = ∏ i, LinearMap.det (f i) := by
  refine Fintype.induction_empty_option (P := fun ι _ => ∀ (E : ι → Type v)
    [∀ i, AddCommGroup (E i)] [∀ i, Module R (E i)] [∀ i, Module.Free R (E i)]
    [∀ i, Module.Finite R (E i)] (f : ∀ i, E i →ₗ[R] E i),
      LinearMap.det (piMap f) = ∏ i, LinearMap.det (f i)) ?_ ?_ ?_ ι E f
  · intro α β _ e h E _ _ _ _ f
    let u : (∀ i, E i) ≃ₗ[R] ∀ i, E (e i) := LinearEquiv.piCongrLeft' R E e.symm
    have h₁ : piMap (fun i => f (e i)) = u.toLinearMap ∘ₗ piMap f ∘ₗ u.symm.toLinearMap := by
      refine LinearMap.ext fun x => ?_
      obtain ⟨y, rfl⟩ := u.surjective x
      refine funext fun i => ?_
      change f (e i) (u y i) = u (piMap f (u.symm (u y))) i
      rw [u.symm_apply_apply]
      rfl
    have h₂ := h (fun i => E (e i)) fun i => f (e i)
    rw [h₁, LinearMap.det_conj] at h₂
    rw [h₂]
    exact @Fintype.prod_equiv _ _ _ (_) _ _ e _ _ fun _ => rfl
  · intro E _ _ _ _ f
    rw [Fintype.prod_empty, show piMap f = LinearMap.id from
      LinearMap.ext fun x => funext fun i => i.elim, LinearMap.det_id]
  · intro α _ h E _ _ _ _ f
    let u := LinearEquiv.piOptionEquivProd R (M := E)
    have h₁ : LinearMap.prodMap (f none) (piMap fun i => f (some i)) =
        u.toLinearMap ∘ₗ piMap f ∘ₗ u.symm.toLinearMap := by
      refine LinearMap.ext fun x => ?_
      obtain ⟨y, rfl⟩ := u.surjective x
      change _ = u (piMap f (u.symm (u y)))
      rw [u.symm_apply_apply]
      rfl
    have h₂ := LinearMap.det_conj (piMap f) u
    rw [← h₁, LinearMap.det_prodMap, h] at h₂
    rw [← h₂, Fintype.prod_option]

end MathlibExt.EndDeterminant
