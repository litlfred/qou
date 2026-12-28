import MathlibExt.TwistedTorsion.AdjointDuality
import Mathlib.LinearAlgebra.Charpoly.BaseChange

/-!
# Change of rings for the reduced determinant of a closed braid

Let `f : R → S` be a homomorphism of commutative rings, `A` and `A'` free modules over `R` and `S`, and `j : A → A'` a
map over `f` that takes a basis to a basis. If the tuples `X` on `A` and `X'` on `A'` agree along `j`, then

  `reducedDet w X' = f (reducedDet w X)`,

and the same holds for the determinant of the twisted Burau map.

* `Along j X X'`: the units `X` and `X'` agree along `j`.
* `det_along`: the determinant along `j`.
* `reducedDet_along`, `det_twistedBurau_along`, `det_one_sub_along`.
-/

set_option autoImplicit false

namespace TwistedTorsion

open ClosedBraid
open scoped TensorProduct

variable {R S A A' : Type*} [CommRing R] [CommRing S] [AddCommGroup A] [Module R A] [AddCommGroup A'] [Module S A']
  {f : R →+* S} {n : ℕ}

/-- The units `X` and `X'` agree along `j`. -/
def Along (j : A →ₛₗ[f] A') (X : (Module.End R A)ˣ) (X' : (Module.End S A')ˣ) : Prop := ∀ a, j (X • a) = X' • j a

variable {j : A →ₛₗ[f] A'}

/-- The pairs of units that agree along `j`, as a subgroup. -/
def alongGroup (j : A →ₛₗ[f] A') : Subgroup ((Module.End R A)ˣ × (Module.End S A')ˣ) where
  carrier := {p | Along j p.1 p.2}
  one_mem' a := by simp
  mul_mem' {p q} hp hq a := by
    rw [Prod.fst_mul, Prod.snd_mul, mul_smul, mul_smul]
    exact (hp _).trans (congrArg _ (hq a))
  inv_mem' {p} hp a := by
    have h := hp (p.1⁻¹ • a)
    rw [smul_inv_smul] at h
    rw [Prod.fst_inv, Prod.snd_inv, h, inv_smul_smul]

theorem Along.acts {X : Fin (n + 1) → (Module.End R A)ˣ} {X' : Fin (n + 1) → (Module.End S A')ˣ}
    (h : ∀ k, Along j (X k) (X' k)) (w : Word n) (k : Fin (n + 1)) : Along j (acts w X k) (acts w X' k) := by
  have h1 := acts_mem (S := alongGroup j) (Y := fun k => (X k, X' k)) h w k
  have h2 := congrFun (map_acts (MonoidHom.fst (Module.End R A)ˣ (Module.End S A')ˣ) w fun k => (X k, X' k)) k
  have h3 := congrFun (map_acts (MonoidHom.snd (Module.End R A)ˣ (Module.End S A')ˣ) w fun k => (X k, X' k)) k
  have h4 : Along j (ClosedBraid.acts w (fun k => (X k, X' k)) k).1 (ClosedBraid.acts w (fun k => (X k, X' k)) k).2 := h1
  exact h2 ▸ h3 ▸ h4

theorem twistedBurau_along {X : Fin (n + 1) → (Module.End R A)ˣ} {X' : Fin (n + 1) → (Module.End S A')ˣ}
    (h : ∀ k, Along j (X k) (X' k)) (w : Word n) (z : Fin (n + 1) → A) :
    twistedBurau w X' (fun k => j (z k)) = fun k => j (twistedBurau w X z k) := by
  induction w with
  | nil => rfl
  | cons g w ih =>
    have ha := Along.acts h w
    have hi : ∀ k a, j ((ClosedBraid.acts w X k)⁻¹ • a) = (ClosedBraid.acts w X' k)⁻¹ • j a := fun k a =>
      (alongGroup j).inv_mem (x := (ClosedBraid.acts w X k, ClosedBraid.acts w X' k)) (ha k) a
    rw [twistedBurau, LinearMap.comp_apply, ih, twistedBurau]
    show stepBurau g _ _ = fun k => j (stepBurau g _ _ k)
    obtain ⟨i, _ | _⟩ := g <;> simp only [stepBurau, map_put (⇑j)] <;> congr 1 <;>
      simp only [map_add, map_sub, mul_smul, ha _ _, hi]

section Det

variable {κ : Type*} [Fintype κ] (b : Module.Basis κ R A) (b' : Module.Basis κ S A')

/-- **The determinant along a change of rings.** -/
theorem det_along (hj : ∀ i, j (b i) = b' i) {F : A →ₗ[R] A} {F' : A' →ₗ[S] A'} (h : ∀ a, F' (j a) = j (F a)) :
    LinearMap.det F' = f (LinearMap.det F) := by
  have := Module.Free.of_basis b
  have := Module.Finite.of_basis b
  letI := f.toAlgebra
  let e : S ⊗[R] A ≃ₗ[S] A' := (b.baseChange S).equiv b' (Equiv.refl κ)
  have he : ∀ a, e (1 ⊗ₜ a) = j a := fun a => by
    conv_lhs => rw [← b.sum_repr a]
    conv_rhs => rw [← b.sum_repr a]
    rw [TensorProduct.tmul_sum, map_sum, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    have h1 : (1 : S) ⊗ₜ[R] (b.repr a i • b i) = f (b.repr a i) • b.baseChange S i := by
      rw [Module.Basis.baseChange_apply, TensorProduct.tmul_smul, TensorProduct.smul_tmul', TensorProduct.smul_tmul']
      congr 1
    rw [h1, map_smul, Module.Basis.equiv_apply, Equiv.refl_apply, map_smulₛₗ, hj]
  have hF : F' = (e : S ⊗[R] A →ₗ[S] A') ∘ₗ F.baseChange S ∘ₗ (e.symm : A' →ₗ[S] S ⊗[R] A) := b'.ext fun i => by
    have h1 : e.symm (b' i) = 1 ⊗ₜ b i := e.injective (by rw [e.apply_symm_apply, he, hj])
    show F' (b' i) = e (F.baseChange S (e.symm (b' i)))
    rw [h1, LinearMap.baseChange_tmul, he, ← h, hj]
  rw [hF, LinearMap.det_conj, LinearMap.det_baseChange]
  rfl

theorem det_one_sub_along (hj : ∀ i, j (b i) = b' i) {X : (Module.End R A)ˣ} {X' : (Module.End S A')ˣ}
    (h : Along j X X') :
    LinearMap.det (1 - (X' : Module.End S A')) = f (LinearMap.det (1 - (X : Module.End R A))) :=
  det_along b b' hj fun a => by
    show j a - X' • j a = j (a - X • a)
    rw [map_sub, h]

/-- The map of tuples. -/
def tuples (j : A →ₛₗ[f] A') (m : ℕ) : (Fin m → A) →ₛₗ[f] Fin m → A' where
  toFun z k := j (z k)
  map_add' _ _ := funext fun _ => map_add j _ _
  map_smul' _ _ := funext fun _ => map_smulₛₗ j _ _

omit [Fintype κ] in
theorem tuples_basis (hj : ∀ i, j (b i) = b' i) (m : ℕ) (p : (_ : Fin m) × κ) :
    tuples j m (Pi.basis (fun _ => b) p) = Pi.basis (fun _ => b') p := by
  obtain ⟨l, i⟩ := p
  refine funext fun k => ?_
  show j _ = _
  rw [Pi.basis_apply, Pi.basis_apply]
  by_cases h : k = l
  · subst h; simp [hj]
  · simp [Pi.single_eq_of_ne h]

variable {X : Fin (n + 1) → (Module.End R A)ˣ} {X' : Fin (n + 1) → (Module.End S A')ˣ}

theorem det_twistedBurau_along (hj : ∀ i, j (b i) = b' i) (h : ∀ k, Along j (X k) (X' k)) (w : Word n) :
    LinearMap.det (twistedBurau w X') = f (LinearMap.det (twistedBurau w X)) :=
  det_along (j := tuples j (n + 1)) (Pi.basis fun _ => b) (Pi.basis fun _ => b') (tuples_basis b b' hj _)
    (twistedBurau_along h w)

/-- **The reduced determinant along a change of rings.** -/
theorem reducedDet_along (hj : ∀ i, j (b i) = b' i) (h : ∀ k, Along j (X k) (X' k)) (w : Word n) :
    reducedDet w X' = f (reducedDet w X) := by
  refine det_along (j := tuples j n) (Pi.basis fun _ => b) (Pi.basis fun _ => b') (tuples_basis b b' hj _)
    fun z => funext fun k => ?_
  have h0 : (LinearMap.pi (Fin.cons 0 fun i => LinearMap.proj i) : (Fin n → A') →ₗ[S] Fin (n + 1) → A')
      (tuples j n z) = fun k => j ((LinearMap.pi (Fin.cons 0 fun i => LinearMap.proj i) :
        (Fin n → A) →ₗ[R] Fin (n + 1) → A) z k) := by
    refine funext fun k => ?_
    refine Fin.cases ?_ (fun i => ?_) k <;> simp [tuples]
  simp only [deleteFirst, LinearMap.comp_apply, h0, LinearMap.funLeft_apply, LinearMap.sub_apply, LinearMap.id_apply,
    Pi.sub_apply]
  rw [twistedBurau_along h w]
  exact (map_sub j _ _).symm

end Det

end TwistedTorsion
