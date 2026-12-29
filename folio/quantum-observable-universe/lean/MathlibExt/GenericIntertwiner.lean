import MathlibExt.GenericSolution
import Mathlib.LinearAlgebra.Determinant

/-!
# Invertible intertwiners at many points give one over the ring

`exists_intertwiner`: let `R` be an infinite domain with homomorphisms `ev z : R → k` to a domain that separate the elements of `R` from `0`. Let `A_j`, `B_j` be
finitely many endomorphisms of `R^ι`. If at each `z` an invertible operator carries the values of the `A_j` to those of the `B_j`, then there is `X` over `R` with
`X A_j = B_j X` and `det X ≠ 0`.

`mapEnd φ` applies a ring homomorphism to the coefficients of an endomorphism.

Base ring: an infinite domain.
-/

set_option autoImplicit false

namespace GenericSolution

open MvPolynomial

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

section MapEnd

variable {A B C : Type*} [CommRing A] [CommRing B] [CommRing C]

/-- The coefficient `(a, b)` of an endomorphism. -/
def ent (T : Module.End A (ι → A)) (a b : ι) : A := T (Pi.single b 1) a

theorem apply_ent (T : Module.End A (ι → A)) (v : ι → A) (a : ι) : T v a = ∑ b, ent T a b * v b := by
  conv_lhs => rw [show v = ∑ b, v b • (Pi.single b 1 : ι → A) from pi_eq_sum_univ' v]
  rw [map_sum, Finset.sum_apply]
  exact Finset.sum_congr rfl fun b _ => by rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]; rfl

theorem ext_ent {S T : Module.End A (ι → A)} (h : ∀ a b, ent S a b = ent T a b) : S = T :=
  LinearMap.ext fun v => funext fun a => by rw [apply_ent, apply_ent]; simp only [h]

theorem ent_mul (S T : Module.End A (ι → A)) (a b : ι) : ent (S * T) a b = ∑ c, ent S a c * ent T c b := apply_ent S _ a

/-- The endomorphism with given coefficients. -/
def ofEnt (x : ι → ι → A) : Module.End A (ι → A) := LinearMap.pi fun a => ∑ b, x a b • LinearMap.proj b

theorem ent_ofEnt (x : ι → ι → A) (a b : ι) : ent (ofEnt x) a b = x a b := by
  simp [ent, ofEnt, Pi.single_apply]

omit [Fintype ι] in
theorem ent_one (a b : ι) : ent (1 : Module.End A (ι → A)) a b = if a = b then 1 else 0 := by
  rw [ent, Module.End.one_apply, Pi.single_apply]

/-- A ring homomorphism applied to the coefficients of an endomorphism. -/
def mapEnd (φ : A →+* B) : Module.End A (ι → A) →+* Module.End B (ι → B) where
  toFun T := ofEnt fun a b => φ (ent T a b)
  map_one' := ext_ent fun a b => by rw [ent_ofEnt, ent_one, ent_one]; split_ifs; exacts [map_one φ, map_zero φ]
  map_mul' S T := ext_ent fun a b => by
    rw [ent_ofEnt, ent_mul, ent_mul, map_sum]
    exact Finset.sum_congr rfl fun c _ => by rw [map_mul, ent_ofEnt, ent_ofEnt]
  map_zero' := ext_ent fun a b => by rw [ent_ofEnt]; exact map_zero φ
  map_add' S T := ext_ent fun a b => by
    rw [ent_ofEnt]
    exact (map_add φ _ _).trans (congrArg₂ _ (ent_ofEnt (fun a b => φ (ent S a b)) a b).symm (ent_ofEnt (fun a b => φ (ent T a b)) a b).symm)

@[simp] theorem ent_mapEnd (φ : A →+* B) (T : Module.End A (ι → A)) (a b : ι) : ent (mapEnd φ T) a b = φ (ent T a b) := ent_ofEnt _ a b

theorem mapEnd_comp (φ : A →+* B) (ψ : B →+* C) (T : Module.End A (ι → A)) : mapEnd ψ (mapEnd φ T) = mapEnd (ψ.comp φ) T :=
  ext_ent fun a b => by simp

theorem mapEnd_smul (φ : A →+* B) (c : A) (T : Module.End A (ι → A)) : mapEnd φ (c • T) = φ c • mapEnd φ T :=
  ext_ent fun a b => by
    rw [ent_mapEnd]; exact (map_mul φ _ _).trans (congrArg (_ * ·) (ent_mapEnd φ T a b).symm)

theorem mapEnd_injective {φ : A →+* B} (h : Function.Injective φ) : Function.Injective (mapEnd (ι := ι) φ) := fun S T e =>
  ext_ent fun a b => h (by rw [← ent_mapEnd, ← ent_mapEnd, e])

theorem mapEnd_apply (φ : A →+* B) (T : Module.End A (ι → A)) (v : ι → A) : mapEnd φ T (fun b => φ (v b)) = fun a => φ (T v a) :=
  funext fun a => by rw [apply_ent, apply_ent, map_sum]; simp

theorem mapEnd_algebraMap (φ : A →+* B) (c : A) : mapEnd (ι := ι) φ (algebraMap A _ c) = algebraMap B _ (φ c) := by
  rw [Algebra.algebraMap_eq_smul_one, mapEnd_smul, map_one, ← Algebra.algebraMap_eq_smul_one]

end MapEnd

/-- The determinant as a polynomial in the coefficients. -/
noncomputable def detP (ι : Type*) [Fintype ι] [DecidableEq ι] : MvPolynomial (ι × ι) ℤ :=
  ∑ π : Equiv.Perm ι, C (Equiv.Perm.sign π : ℤ) * ∏ i, X (π i, i)

theorem det_eq {A : Type*} [CommRing A] (T : Module.End A (ι → A)) : LinearMap.det T = aeval (fun p : ι × ι => ent T p.1 p.2) (detP ι) := by
  rw [← LinearMap.det_toMatrix', (LinearMap.toMatrix' T).det_apply', detP, map_sum]
  refine Finset.sum_congr rfl fun π _ => ?_
  rw [map_mul, map_prod, aeval_C]
  simp only [aeval_X]
  refine congrArg₂ _ (by simp) (Finset.prod_congr rfl fun i _ => ?_)
  rw [LinearMap.toMatrix'_apply, ent]
  (try exact congrArg (fun v => T v (π i)) (funext fun j => by rw [Pi.single_apply]))

theorem det_mapEnd {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (T : Module.End A (ι → A)) :
    LinearMap.det (mapEnd φ T) = φ (LinearMap.det T) := by
  rw [det_eq, det_eq]
  simp only [ent_mapEnd]
  rw [aeval_def, aeval_def, eval₂_comp_left]
  exact congrArg (fun f => eval₂ f _ (detP ι)) (RingHom.ext_int _ _)

/-- The linear system `X A_j = B_j X` for the coefficients of `X`. -/
def comm {R J : Type*} [CommRing R] (A B : J → Module.End R (ι → R)) (t : J × ι × ι) (p : ι × ι) : R :=
  (if p.1 = t.2.1 then ent (A t.1) p.2 t.2.2 else 0) - if p.2 = t.2.2 then ent (B t.1) t.2.1 p.1 else 0

theorem sys_comm {R S J : Type*} [CommRing R] [CommRing S] (A B : J → Module.End R (ι → R)) (φ : R →+* S) (X : Module.End S (ι → S)) (t : J × ι × ι) :
    sys (fun i j => φ (comm A B i j)) (fun p => ent X p.1 p.2) t =
      ent (X * mapEnd φ (A t.1)) t.2.1 t.2.2 - ent (mapEnd φ (B t.1) * X) t.2.1 t.2.2 := by
  obtain ⟨j, a, b⟩ := t
  rw [sys, ent_mul, ent_mul]
  simp only [comm, map_sub, sub_mul, Finset.sum_sub_distrib, apply_ite φ, map_zero, ite_mul, zero_mul, ent_mapEnd]
  refine congrArg₂ _ ?_ ?_
  · rw [Fintype.sum_prod_type, Finset.sum_eq_single a (fun c _ hc => Finset.sum_eq_zero fun d _ => if_neg hc) fun h => absurd (Finset.mem_univ _) h]
    exact Finset.sum_congr rfl fun d _ => by rw [if_pos rfl, mul_comm]
  · rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [Finset.sum_eq_single b (fun d _ hd => if_neg hd) fun h => absurd (Finset.mem_univ _) h, if_pos rfl]

/-- **Invertible intertwiners at many points give one over the ring.** -/
theorem exists_intertwiner {R k Z J : Type*} [CommRing R] [IsDomain R] [Infinite R] [CommRing k] [IsDomain k] [Fintype J] [DecidableEq J] (ev : Z → R →+* k)
    (hev : ∀ f : R, f ≠ 0 → ∃ z, ev z f ≠ 0) (A B : J → Module.End R (ι → R))
    (h : ∀ z, ∃ X : Module.End k (ι → k), LinearMap.det X ≠ 0 ∧ ∀ j, X * mapEnd (ev z) (A j) = mapEnd (ev z) (B j) * X) :
    ∃ X : Module.End R (ι → R), LinearMap.det X ≠ 0 ∧ ∀ j, X * A j = B j * X := by
  have hP : ∀ (c : k) (x : ι × ι → k), c ≠ 0 → aeval x (detP ι) ≠ 0 → aeval (c • x) (detP ι) ≠ 0 := fun c x hc hx => by
    have h1 : ∀ y : ι × ι → k, aeval y (detP ι) = LinearMap.det (ofEnt fun a b => y (a, b)) := fun y => by
      rw [det_eq]; exact congrArg (fun f => aeval f (detP ι)) (funext fun p => (ent_ofEnt (fun a b => y (a, b)) p.1 p.2).symm)
    rw [h1] at hx ⊢
    have h2 : (ofEnt fun a b => (c • x) (a, b)) = c • ofEnt fun a b => x (a, b) := ext_ent fun a b => by
      rw [ent_ofEnt]; exact congrArg (c * ·) (ent_ofEnt (fun a b => x (a, b)) a b).symm
    rw [h2, LinearMap.det_smul]
    exact mul_ne_zero (pow_ne_zero _ hc) hx
  have hsol : ∀ z, ∃ x : ι × ι → k, (∀ i, sys (fun i j => ev z (comm A B i j)) x i = 0) ∧ aeval x (detP ι) ≠ 0 := fun z => by
    obtain ⟨X, h1, h2⟩ := h z
    refine ⟨fun p => ent X p.1 p.2, fun t => ?_, by rwa [← det_eq]⟩
    rw [sys_comm, h2, sub_self]
  obtain ⟨x, hx1, hx2⟩ := exists_solution ev hev (comm A B) (detP ι) hP hsol
  have he : (fun p : ι × ι => ent (ofEnt fun a b => x (a, b)) p.1 p.2) = x := funext fun p => ent_ofEnt _ _ _
  refine ⟨ofEnt fun a b => x (a, b), by rw [det_eq, he]; exact hx2, fun j => ext_ent fun a b => sub_eq_zero.1 ?_⟩
  have h1 := sys_comm A B (RingHom.id R) (ofEnt fun a b => x (a, b)) (j, a, b)
  rw [he] at h1
  have h2 : ∀ T : Module.End R (ι → R), mapEnd (RingHom.id R) T = T := fun T => ext_ent fun a b => by rw [ent_mapEnd]; rfl
  rw [h2, h2] at h1
  exact h1.symm.trans (hx1 _)

end GenericSolution
