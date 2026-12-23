import MathlibExt.KanComplex.FaceRelation
import MathlibExt.SimplicialChains
import Mathlib.Algebra.Module.BigOperators
import Mathlib.LinearAlgebra.TensorProduct.Tower

/-!
# The Hurewicz theorem for a complex with one simplex below the first degree

Let `X` be a Kan complex with a single simplex of dimension `n + 1`. Then every simplex of dimension
`n + 2` is a sphere. For every ring `k` the map that sends a sphere `a` to `1 ⊗ [a]` induces an
isomorphism from the cycles modulo the boundaries of degree `n + 2`, with coefficients in `k`, to
`k ⊗ π_(n+2)(X, x)`.

The map kills the boundaries by the homotopy addition theorem (`SSet.KanPi.prod_faces`). The inverse
sends `[a]` to the class of `a - *`, where `*` is the constant sphere: a simplex with the faces
`b, c, a, *, …, *` shows that this is additive. If the constant sphere is not a cycle, then the
coefficients of every cycle have sum zero; if it is a cycle, then it is also a boundary.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial TensorProduct

universe u

namespace SSet.Hurewicz

open Sphere KanPi

variable (k : Type u) [Ring k] {X : SSet.{u}} (x : X _⦋0⦌) {n : ℕ}

/-- An additive map to a `k`-module extends to the tensor product with `k`, also if `k` is not
commutative. -/
noncomputable def tensorLift {A M : Type*} [AddCommGroup A] [AddCommGroup M] [Module k M]
    (g : A →+ M) : k ⊗[ℤ] A →ₗ[k] M :=
  { TensorProduct.liftAddHom
      { toFun := fun r => (DistribMulAction.toAddMonoidHom M r).comp g
        map_zero' := by ext; exact zero_smul k _
        map_add' := fun r s => by ext; exact add_smul r s _ }
      fun z r a => by
        change (z • r) • g a = r • g (z • a)
        rw [map_zsmul, smul_assoc, smul_comm] with
    map_smul' := fun r t => by
      induction t using TensorProduct.induction_on with
      | zero => simp
      | tmul s a => exact mul_smul r s _
      | add t t' h h' =>
        simp only [ZeroHom.toFun_eq_coe, AddMonoidHom.toZeroHom_coe, RingHom.id_apply, smul_add,
          map_add] at h h' ⊢
        rw [h, h'] }

/-- The cycles modulo the boundaries, from a map that kills the boundaries and is surjective on the
cycles, with a map back modulo the boundaries. -/
noncomputable def quotEquiv {B C D T : Type*} [AddCommGroup B] [AddCommGroup C] [AddCommGroup D]
    [AddCommGroup T] [Module k B] [Module k C] [Module k D] [Module k T] (d : C →ₗ[k] D)
    (d' : B →ₗ[k] C) (φ : C →ₗ[k] T) (ψ : T →ₗ[k] C ⧸ LinearMap.range d') (h : ∀ b, φ (d' b) = 0)
    (hψ : ∀ z, d z = 0 → ψ (φ z) = (LinearMap.range d').mkQ z) (hφ : ∀ t, ∃ z, d z = 0 ∧ φ z = t) :
    (LinearMap.ker d ⧸ (LinearMap.range d').comap (LinearMap.ker d).subtype) ≃ₗ[k] T :=
  (Submodule.quotEquivOfEq _ (LinearMap.ker (φ.domRestrict (LinearMap.ker d))) (by
    ext z
    constructor
    · rintro ⟨b, hb⟩
      change φ z = 0
      rw [← h b, hb]
      rfl
    · intro hz
      have h₁ := hψ z z.2
      rw [show φ z = 0 from hz, map_zero] at h₁
      exact (Submodule.Quotient.mk_eq_zero (LinearMap.range d')).mp h₁.symm)).trans
    ((φ.domRestrict (LinearMap.ker d)).quotKerEquivOfSurjective fun t => by
      obtain ⟨z, hz, rfl⟩ := hφ t
      exact ⟨⟨z, hz⟩, rfl⟩)

/-- The boundary of the simplicial chains, as a linear map. -/
noncomputable abbrev bd (X : SSet.{u}) (m : ℕ) :
    ((chains k).obj X).X (m + 1) →ₗ[k] ((chains k).obj X).X m := (((chains k).obj X).d (m + 1) m).hom

/-- Every simplex is a sphere if there is one simplex in the dimension before. -/
def toSphere [Subsingleton (X _⦋n⦌)] (a : X _⦋n + 1⦌) : Sphere x n := ⟨a, fun _ => Subsingleton.elim _ _⟩

variable [HornFilling X] [Subsingleton (X _⦋n + 1⦌)]

/-- The Hurewicz map backwards, on chains. -/
noncomputable def chainToPi :
    ((chains k).obj X).X (n + 2) →ₗ[k] k ⊗[ℤ] Additive (KanPi x (n + 1)) :=
  (chainsBasis X (n + 2)).constr ℕ fun a => 1 ⊗ₜ Additive.ofMul (mk (toSphere x a))

theorem chainToPi_single (a : X _⦋n + 2⦌) :
    chainToPi k x (single a) = 1 ⊗ₜ Additive.ofMul (mk (toSphere x a)) :=
  (chainsBasis X (n + 2)).constr_basis ℕ _ a

/-- **The boundaries go to zero.** -/
theorem chainToPi_bd (z : ((chains k).obj X).X (n + 3)) : chainToPi k x (bd k X (n + 2) z) = 0 := by
  refine mem_of_single (LinearMap.ker (chainToPi k x ∘ₗ bd k X (n + 2))) (fun a => ?_) z
  rw [LinearMap.mem_ker, LinearMap.comp_apply]
  refine (congrArg _ (chains_d_single (k := k) a)).trans ?_
  let f : ℕ → Sphere x (n + 1) := fun j => if h : j < n + 4 then toSphere x (X.δ ⟨j, h⟩ a) else 1
  have hf : Bounds f := ⟨a, fun j => by simp only [f, dif_pos j.2]; rfl⟩
  have h := congrArg (fun t => (1 : k) ⊗ₜ[ℤ] Additive.ofMul t) (prod_faces f hf)
  simp only [ofMul_prod, ofMul_zpow, tmul_sum, tmul_smul, ofMul_one, tmul_zero] at h
  rw [map_sum, ← h, Finset.sum_range]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [map_zsmul, chainToPi_single]
  simp only [f, dif_pos j.2]

/-- The chains modulo the boundaries. -/
abbrev Quot (X : SSet.{u}) (n : ℕ) := ((chains k).obj X).X (n + 2) ⧸ LinearMap.range (bd k X (n + 2))

omit [HornFilling X] [Subsingleton (X _⦋n + 1⦌)] in
/-- The relation given by a simplex with spheres as faces. -/
theorem sum_mkQ_eq_zero {f : ℕ → Sphere x (n + 1)} (hf : Bounds f) :
    ∑ j : Fin (n + 4), (-1 : ℤ) ^ (j : ℕ) •
      (LinearMap.range (bd k X (n + 2))).mkQ (single (f j).1) = 0 := by
  obtain ⟨z, hz⟩ := hf
  simp only [← map_zsmul, ← map_sum]
  refine (Submodule.Quotient.mk_eq_zero _).mpr ⟨single z, ?_⟩
  refine (chains_d_single (k := k) z).trans (Finset.sum_congr rfl fun j _ => ?_)
  rw [hz]

/-- The class of a sphere minus the class of the constant sphere. -/
noncomputable def sphereClass (a : Sphere x (n + 1)) : Quot k X n :=
  (LinearMap.range (bd k X (n + 2))).mkQ (single a.1) -
    (LinearMap.range (bd k X (n + 2))).mkQ (single (1 : Sphere x (n + 1)).1)

omit [HornFilling X] [Subsingleton (X _⦋n + 1⦌)] in
theorem sphereClass_isProd {a b c : Sphere x (n + 1)} (h : IsProd a b c) :
    sphereClass k x c = sphereClass k x a + sphereClass k x b := by
  have h₁ := (sum_mkQ_eq_zero k x h).trans (sum_mkQ_eq_zero k x (bounds_one (x := x))).symm
  rw [← sub_eq_zero, ← Finset.sum_sub_distrib] at h₁
  simp only [← smul_sub] at h₁
  change ∑ j : Fin (n + 4), (-1 : ℤ) ^ (j : ℕ) • sphereClass k x (four b c a 1 j) = 0 at h₁
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ, Fin.sum_univ_succ, Finset.sum_eq_zero] at h₁
  · have h₂ : sphereClass k x b + (-sphereClass k x c + sphereClass k x a) = 0 := by
      simp only [Fin.val_zero, Fin.val_succ, zero_add, add_zero, pow_zero, pow_one, one_smul,
        show (-1 : ℤ) ^ (1 + 1) = 1 from rfl, neg_smul, four] at h₁
      exact h₁
    rw [← sub_eq_zero, ← neg_eq_zero, ← h₂]
    abel
  · intro j _
    have h₂ : four b c a 1 (j.succ.succ.succ : Fin (n + 4)) = 1 := by
      simp only [Fin.val_succ]
      rcases (j : ℕ) with _ | j <;> rfl
    rw [h₂, sphereClass, sub_self, smul_zero]

/-- The Hurewicz map: the class of a sphere goes to its chain minus the constant chain. -/
noncomputable def piToQuot : Additive (KanPi x (n + 1)) →+ Quot k X n where
  toFun a := Quotient.lift (s := setoid x (n + 1)) (sphereClass k x) (fun a b h => by
    have h₁ := sphereClass_isProd k x (show IsProd a 1 b from h)
    rw [h₁, show sphereClass k x (1 : Sphere x (n + 1)) = 0 from sub_self _, add_zero]) a.toMul
  map_zero' := sub_self _
  map_add' a b := by
    obtain ⟨a, ha⟩ := mk_surjective a.toMul
    obtain ⟨b, hb⟩ := mk_surjective b.toMul
    obtain ⟨c, hc⟩ := IsProd.exists_mul a b
    rw [toMul_add, ← ha, ← hb, isProd_iff.mp hc]
    exact sphereClass_isProd k x hc

omit [Subsingleton (X _⦋n + 1⦌)] in
theorem piToQuot_mk (a : Sphere x (n + 1)) :
    piToQuot k x (Additive.ofMul (mk a)) = sphereClass k x a := rfl

/-- The extension of the Hurewicz map to coefficients in `k`. -/
noncomputable def tensorToQuot : k ⊗[ℤ] Additive (KanPi x (n + 1)) →ₗ[k] Quot k X n :=
  tensorLift k (piToQuot k x)

omit [Subsingleton (X _⦋n + 1⦌)] in
theorem tensorToQuot_tmul (r : k) (a : Additive (KanPi x (n + 1))) :
    tensorToQuot k x (r ⊗ₜ a) = r • piToQuot k x a := rfl

variable {m : ℕ} in
/-- The sum of the coefficients. -/
noncomputable def coeffSum : ((chains k).obj X).X m →ₗ[k] k :=
  (chainsBasis X m).constr ℕ fun _ => 1

omit [HornFilling X] [Subsingleton (X _⦋n + 1⦌)] in
theorem coeffSum_single {m : ℕ} (a : X _⦋m⦌) : coeffSum k (single a) = 1 :=
  (chainsBasis X m).constr_basis ℕ _ a

theorem tensorToQuot_chainToPi (z : ((chains k).obj X).X (n + 2)) :
    tensorToQuot k x (chainToPi k x z) = (LinearMap.range (bd k X (n + 2))).mkQ z -
      coeffSum k z • (LinearMap.range (bd k X (n + 2))).mkQ (single (1 : Sphere x (n + 1)).1) := by
  refine mem_of_single (LinearMap.eqLocus (tensorToQuot k x ∘ₗ chainToPi k x)
    ((LinearMap.range (bd k X (n + 2))).mkQ - (coeffSum k).smulRight
      ((LinearMap.range (bd k X (n + 2))).mkQ (single (1 : Sphere x (n + 1)).1)))) (fun a => ?_) z
  change tensorToQuot k x (chainToPi k x (single a)) = _ - coeffSum k (single a) • _
  rw [chainToPi_single, tensorToQuot_tmul, piToQuot_mk, one_smul, coeffSum_single, one_smul]
  rfl

omit [HornFilling X] [Subsingleton (X _⦋n + 1⦌)] in
/-- The constant sphere is a boundary in one parity. -/
theorem mkQ_one (h : Odd n) :
    (LinearMap.range (bd k X (n + 2))).mkQ (single (1 : Sphere x (n + 1)).1) = 0 := by
  have h₁ := sum_mkQ_eq_zero k x (bounds_one (x := x) (n := n + 1))
  simp only [Pi.one_apply, ← Finset.sum_smul, Fin.sum_neg_one_pow] at h₁
  rwa [if_neg (by rw [Nat.not_even_iff_odd]; exact h.add_even (by decide)), one_smul] at h₁

omit [HornFilling X] in
theorem bd_eq (z : ((chains k).obj X).X (n + 2)) :
    bd k X (n + 1) z = coeffSum k z • if Even n then single (pt x (n + 1)) else 0 := by
  refine mem_of_single (LinearMap.eqLocus (bd k X (n + 1)) ((coeffSum k).smulRight
      (if Even n then single (pt x (n + 1)) else 0))) (fun a => ?_) z
  change bd k X (n + 1) (single a) = coeffSum k (single a) • _
  rw [coeffSum_single, one_smul]
  refine (chains_d_single (k := k) a).trans ?_
  simp only [show ∀ i, X.δ i a = pt x (n + 1) from fun i => Subsingleton.elim _ _,
    ← Finset.sum_smul, Fin.sum_neg_one_pow]
  by_cases h : Even n
  · rw [if_pos h, if_neg (show ¬Even (n + 1 + 2) by
      obtain ⟨r, hr⟩ := h; rintro ⟨s, hs⟩; omega), one_smul]
  · rw [if_neg h, if_pos (show Even (n + 1 + 2) by
      obtain ⟨r, hr⟩ := Nat.not_even_iff_odd.mp h; exact ⟨r + 2, by omega⟩), zero_smul]

/-- On cycles the two maps are inverse to each other. -/
theorem tensorToQuot_chainToPi_of_cycle {z : ((chains k).obj X).X (n + 2)}
    (hz : bd k X (n + 1) z = 0) :
    tensorToQuot k x (chainToPi k x z) = (LinearMap.range (bd k X (n + 2))).mkQ z := by
  rw [tensorToQuot_chainToPi, sub_eq_self]
  by_cases h : Even n
  · rw [bd_eq k x, if_pos h] at hz
    have h₁ := congrArg (coeffSum k) hz
    rw [map_smul, coeffSum_single, smul_eq_mul, mul_one, map_zero] at h₁
    rw [h₁, zero_smul]
  · rw [mkQ_one k x (Nat.not_even_iff_odd.mp h), smul_zero]

theorem exists_cycle (t : k ⊗[ℤ] Additive (KanPi x (n + 1))) :
    ∃ z : ((chains k).obj X).X (n + 2), bd k X (n + 1) z = 0 ∧ chainToPi k x z = t := by
  induction t using TensorProduct.induction_on with
  | zero => exact ⟨0, map_zero _, map_zero _⟩
  | add t t' h h' =>
    obtain ⟨z, hz, rfl⟩ := h
    obtain ⟨z', hz', rfl⟩ := h'
    exact ⟨z + z', by rw [map_add, hz, hz', add_zero], map_add _ _ _⟩
  | tmul r a =>
    obtain ⟨a, ha⟩ := mk_surjective a.toMul
    refine ⟨r • (single a.1 - single (1 : Sphere x (n + 1)).1), ?_, ?_⟩
    · rw [bd_eq k x, map_smul, map_sub, coeffSum_single, coeffSum_single, sub_self,
        smul_zero, zero_smul]
    · rw [map_smul, map_sub, chainToPi_single, chainToPi_single, ← tmul_sub, smul_tmul',
        smul_eq_mul, mul_one]
      change r ⊗ₜ[ℤ] (Additive.ofMul (mk a) - Additive.ofMul (mk 1)) = _
      rw [mk_one, ofMul_one, sub_zero, ha]
      rfl

/-- **The Hurewicz theorem for a complex with one simplex in the dimension before.** -/
noncomputable def homologyEquiv :
    (LinearMap.ker (bd k X (n + 1)) ⧸ (LinearMap.range (bd k X (n + 2))).comap
      (LinearMap.ker (bd k X (n + 1))).subtype) ≃ₗ[k] k ⊗[ℤ] Additive (KanPi x (n + 1)) :=
  quotEquiv k (bd k X (n + 1)) (bd k X (n + 2)) (chainToPi k x) (tensorToQuot k x) (chainToPi_bd k x)
    (fun _ => tensorToQuot_chainToPi_of_cycle k x) (exists_cycle k x)

end SSet.Hurewicz
