/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.Ring

/-!
# The `q`-Mellin transform on a torus of any rank

`R` is a commutative ring and `I` indexes the coordinates of a split torus. A module over the
algebra of `q`-difference operators on the torus is an `R`-module with commuting operators `D i`
and commuting automorphisms `x i` such that `D i` commutes with `x j` for `i ≠ j` and
`D i x i = x i (q i D i + 1)` (`QDiffMod`).

A quasi-coherent sheaf on the quotient of the affine space with coordinates `s i` by the maps
`σ j`, where `σ j` sends `s j` to `q j s j + 1` and fixes the other coordinates, is a module over
the polynomial ring with commuting automorphisms `x j` over the `σ j` (`EqMod`).

* `mellin_isEquivalence`: reading `D i` as `s i` is an equivalence, for every family `q i` in `R`.
* `line`, `lineHom`: for units `q i` and `a i` the line bundle with multipliers `a i` represents the
  solutions of `x i m = a i m`, so it is the transform of the delta module at the point `a`.
* `mellin_pull_x`: the translation by `b` multiplies `x i` by `b i` on both sides.

## References

* G. Laumon, *Transformation de Fourier généralisée*, for `q = 1`. [laumon1996]
-/

set_option autoImplicit false

universe u v w

open CategoryTheory MvPolynomial

namespace MathlibExt.QMellin.Torus

variable {R : Type u} [CommRing R] {I : Type w}

/-- A module over the algebra of `q`-difference operators on the torus. -/
structure QDiffMod (q : I → R) where
  /-- The module. -/
  carrier : ModuleCat.{v} R
  /-- The operators `D i`. -/
  D : I → Module.End R carrier
  /-- The coordinates of the torus. -/
  x : I → carrier ≃ₗ[R] carrier
  /-- The `D i` commute. -/
  comm_D : ∀ i j m, D i (D j m) = D j (D i m)
  /-- The coordinates commute. -/
  comm_x : ∀ i j m, x i (x j m) = x j (x i m)
  /-- Different coordinates do not interact. -/
  D_x_of_ne : ∀ i j m, i ≠ j → D i (x j m) = x j (D i m)
  /-- The relation in one coordinate. -/
  D_x : ∀ i m, D i (x i m) = x i (q i • D i m + m)

/-- The map `s j ↦ q j s j + 1` that fixes the other coordinates. -/
noncomputable def shift [DecidableEq I] (q : I → R) (j : I) :
    MvPolynomial I R →ₐ[R] MvPolynomial I R :=
  aeval fun i => if i = j then C (q j) * X j + 1 else X i

/-- An equivariant module on the affine space. -/
structure EqMod [DecidableEq I] (q : I → R) where
  /-- The module over the polynomial ring. -/
  carrier : ModuleCat.{v} (MvPolynomial I R)
  /-- The equivariant structure. -/
  x : I → carrier ≃+ carrier
  /-- The equivariant structures commute. -/
  comm_x : ∀ i j m, x i (x j m) = x j (x i m)
  /-- They lie over the shifts. -/
  smul_x : ∀ j (p : MvPolynomial I R) (m : carrier), p • x j m = x j (shift q j p • m)

variable {q : I → R}

namespace QDiffMod

/-- A map that commutes with all operators. -/
@[ext] structure Hom (M N : QDiffMod.{u, v} q) where
  /-- The linear map. -/
  hom : M.carrier ⟶ N.carrier
  /-- It commutes with the `D i`. -/
  comm_D : ∀ i m, hom.hom (M.D i m) = N.D i (hom.hom m)
  /-- It commutes with the coordinates. -/
  comm_x : ∀ i m, hom.hom (M.x i m) = N.x i (hom.hom m)

@[simps id_hom comp_hom] noncomputable instance : Category (QDiffMod.{u, v} q) where
  Hom := Hom
  id M := ⟨𝟙 _, fun _ _ => rfl, fun _ _ => rfl⟩
  comp f g := ⟨f.hom ≫ g.hom, fun i m => by simp [f.comm_D, g.comm_D],
    fun i m => by simp [f.comm_x, g.comm_x]⟩

@[ext] theorem hom_ext {M N : QDiffMod.{u, v} q} {f g : M ⟶ N}
    (h : ∀ m, f.hom.hom m = g.hom.hom m) : f = g :=
  Hom.ext (ModuleCat.hom_ext (LinearMap.ext h))

/-- The polynomial ring acts through the `D i`. -/
noncomputable def polyEnd (M : QDiffMod.{u, v} q) : MvPolynomial I R →ₐ[R] Module.End R M.carrier :=
  have hcomm : IsMulCommutative (Algebra.adjoin R (Set.range M.D)) :=
    Algebra.isMulCommutative_adjoin R (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ -
      exact LinearMap.ext (M.comm_D i j))
  letI : CommRing (Algebra.adjoin R (Set.range M.D)) :=
    { (Algebra.adjoin R (Set.range M.D)).toRing with mul_comm := fun x y => hcomm.is_comm.comm x y }
  (Algebra.adjoin R (Set.range M.D)).val.comp
    (aeval fun i => ⟨M.D i, Algebra.subset_adjoin ⟨i, rfl⟩⟩)

theorem polyEnd_X (M : QDiffMod.{u, v} q) (i : I) : M.polyEnd (X i) = M.D i := by
  have hcomm : IsMulCommutative (Algebra.adjoin R (Set.range M.D)) :=
    Algebra.isMulCommutative_adjoin R (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ -
      exact LinearMap.ext (M.comm_D i j))
  letI : CommRing (Algebra.adjoin R (Set.range M.D)) :=
    { (Algebra.adjoin R (Set.range M.D)).toRing with mul_comm := fun x y => hcomm.is_comm.comm x y }
  exact congrArg Subtype.val
    (aeval_X (fun i => (⟨M.D i, Algebra.subset_adjoin ⟨i, rfl⟩⟩ :
      Algebra.adjoin R (Set.range M.D))) i)

/-- The key formula: `p(D) x j = x j (σ j p)(D)`. -/
theorem polyEnd_x [DecidableEq I] (M : QDiffMod.{u, v} q) (j : I) (p : MvPolynomial I R)
    (m : M.carrier) : M.polyEnd p (M.x j m) = M.x j (M.polyEnd (shift q j p) m) := by
  induction p using MvPolynomial.induction_on generalizing m with
  | C r =>
    have h : ∀ n, M.polyEnd (C r) n = r • n := fun n => by
      rw [← algebraMap_eq, AlgHom.commutes]; rfl
    rw [shift, aeval_C, algebraMap_eq, h, h, map_smul]
  | add p r hp hr => simp only [map_add, LinearMap.add_apply, hp, hr]
  | mul_X p i hp =>
    rw [map_mul, map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, polyEnd_X]
    have hX : M.D i (M.x j m) = M.x j (M.polyEnd (shift q j (X i)) m) := by
      rw [shift, aeval_X]
      split_ifs with h
      · subst h
        have hC : M.polyEnd (C (q i)) = algebraMap R _ (q i) := by
          rw [← algebraMap_eq, AlgHom.commutes]
        rw [M.D_x]
        congr 1
        rw [map_add, map_mul, map_one, polyEnd_X, hC]; rfl
      · rw [M.D_x_of_ne i j m h, polyEnd_X]
    rw [hX, hp]

end QDiffMod

namespace EqMod

variable [DecidableEq I]

/-- A morphism of equivariant modules. -/
@[ext] structure Hom (M N : EqMod.{u, v} q) where
  /-- The map of modules. -/
  hom : M.carrier ⟶ N.carrier
  /-- It commutes with the equivariant structures. -/
  comm : ∀ i m, hom.hom (M.x i m) = N.x i (hom.hom m)

@[simps id_hom comp_hom] noncomputable instance : Category (EqMod.{u, v} q) where
  Hom := Hom
  id M := ⟨𝟙 _, fun _ _ => rfl⟩
  comp f g := ⟨f.hom ≫ g.hom, fun i m => by simp [f.comm, g.comm]⟩

@[ext] theorem hom_ext {M N : EqMod.{u, v} q} {f g : M ⟶ N}
    (h : ∀ m, f.hom.hom m = g.hom.hom m) : f = g :=
  Hom.ext (ModuleCat.hom_ext (LinearMap.ext h))

/-- A linear bijection that commutes with the equivariant structures is an isomorphism. -/
noncomputable def mkIso {M N : EqMod.{u, v} q} (e : M.carrier ≃ₗ[MvPolynomial I R] N.carrier)
    (h : ∀ i m, e (M.x i m) = N.x i (e m)) : M ≅ N where
  hom := ⟨ModuleCat.ofHom e.toLinearMap, h⟩
  inv := ⟨ModuleCat.ofHom e.symm.toLinearMap, fun i m => e.injective (by simp [h])⟩
  hom_inv_id := by ext m; exact e.symm_apply_apply m
  inv_hom_id := by ext m; exact e.apply_symm_apply m

end EqMod

/-! ### The transform -/

variable [DecidableEq I] (q)

/-- The underlying module over the polynomial ring. -/
noncomputable def res (M : QDiffMod.{u, v} q) : ModuleCat.{v} (MvPolynomial I R) :=
  letI := Module.compHom M.carrier M.polyEnd.toRingHom
  ModuleCat.of (MvPolynomial I R) M.carrier

/-- **The transform.** The same module, with `D i` read as the coordinate `s i`. -/
noncomputable def mellin : QDiffMod.{u, v} q ⥤ EqMod.{u, v} q where
  obj M :=
    { carrier := res q M
      x := fun i => (M.x i).toAddEquiv
      comm_x := M.comm_x
      smul_x := fun j p m => M.polyEnd_x j p m }
  map {M N} f :=
    have key : ∀ (p : MvPolynomial I R) m,
        f.hom.hom (M.polyEnd p m) = N.polyEnd p (f.hom.hom m) := by
      intro p
      induction p using MvPolynomial.induction_on with
      | C r =>
        intro m
        rw [← algebraMap_eq, AlgHom.commutes, AlgHom.commutes]
        exact f.hom.hom.map_smul r m
      | add p r hp hr => intro m; simp only [map_add, LinearMap.add_apply, hp, hr]
      | mul_X p i hp =>
        intro m
        rw [map_mul, map_mul, Module.End.mul_apply, Module.End.mul_apply, hp,
          QDiffMod.polyEnd_X, QDiffMod.polyEnd_X, f.comm_D]
    ⟨ModuleCat.ofHom (X := res q M) (Y := res q N)
      { toFun := f.hom.hom
        map_add' := f.hom.hom.map_add
        map_smul' := key }, f.comm_x⟩
  map_id _ := rfl
  map_comp _ _ := rfl

instance : (mellin.{u, v} q).Faithful where
  map_injective {M N f g} h := by
    ext m
    exact congrArg (fun k : (mellin q).obj M ⟶ (mellin q).obj N => k.hom.hom m) h

instance : (mellin.{u, v} q).Full where
  map_surjective {M N} g := by
    let k : M.carrier → N.carrier := fun m => g.hom.hom m
    have kp : ∀ (p : MvPolynomial I R) m, k (M.polyEnd p m) = N.polyEnd p (k m) := fun p m =>
      g.hom.hom.map_smul p m
    have kr : ∀ (r : R) m, k (r • m) = r • k m := fun r m => by
      have h := kp (C r) m
      rw [← algebraMap_eq, AlgHom.commutes, AlgHom.commutes] at h
      exact h
    refine ⟨⟨ModuleCat.ofHom { toFun := k, map_add' := g.hom.hom.map_add, map_smul' := kr },
      fun i m => ?_, g.comm⟩, rfl⟩
    have h := kp (X i) m
    rwa [QDiffMod.polyEnd_X, QDiffMod.polyEnd_X] at h

section EssSurj

variable {q} (N : EqMod.{u, v} q)

/-- The scalars of an equivariant module. -/
@[reducible] noncomputable def scal : Module R N.carrier :=
  Module.compHom _ (C : R →+* MvPolynomial I R)

/-- An equivariant module as a module over the `q`-difference operators: `D i` acts as `s i`. -/
noncomputable def inv : QDiffMod.{u, v} q :=
  letI := scal N
  have hC : ∀ (r : R) (m : N.carrier), r • m = (C r : MvPolynomial I R) • m := fun _ _ => rfl
  { carrier := ModuleCat.of R N.carrier
    D := fun i =>
      { toFun := fun m => (X i : MvPolynomial I R) • m
        map_add' := smul_add _
        map_smul' := fun r m => by rw [RingHom.id_apply, hC, hC, smul_comm] }
    x := fun i =>
      { N.x i with
        map_smul' := fun r m => by
          change N.x i (r • m) = r • N.x i m
          rw [hC, hC, N.smul_x, shift, aeval_C, algebraMap_eq] }
    comm_D := fun i j m =>
      smul_comm (X i : MvPolynomial I R) (X j : MvPolynomial I R) (m : N.carrier)
    comm_x := N.comm_x
    D_x_of_ne := fun i j m h => by
      change (X i : MvPolynomial I R) • N.x j m = N.x j ((X i : MvPolynomial I R) • m)
      rw [N.smul_x, shift, aeval_X, if_neg h]
    D_x := fun i m => by
      change (X i : MvPolynomial I R) • N.x i m =
        N.x i ((C (q i) : MvPolynomial I R) • (X i : MvPolynomial I R) • m + m)
      rw [N.smul_x, shift, aeval_X, if_pos rfl, add_smul, one_smul, mul_smul] }

/-- The transform of `inv N` is `N`. -/
noncomputable def mellinInv : (mellin q).obj (inv N) ≅ N :=
  EqMod.mkIso
    { toFun := fun m => m
      invFun := fun m => m
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_add' := fun _ _ => rfl
      map_smul' := fun p m => by
        change (inv N).polyEnd p m = p • (show N.carrier from m)
        induction p using MvPolynomial.induction_on generalizing m with
        | C r => rw [← algebraMap_eq, AlgHom.commutes]; rfl
        | add p r hp hr =>
          rw [map_add]
          exact (congrArg₂ (· + ·) (hp m) (hr m)).trans (add_smul p r (show N.carrier from m)).symm
        | mul_X p i hp =>
          rw [map_mul]
          refine (hp ((inv N).polyEnd (X i) m)).trans ?_
          rw [QDiffMod.polyEnd_X]
          exact (mul_smul p (X i) (show N.carrier from m)).symm }
    fun _ _ => rfl

end EssSurj

/-- **The `q`-Mellin transform on a torus of any rank** is an equivalence, for every family `q`. -/
-- Ref: [laumon1996]
instance mellin_isEquivalence : (mellin.{u, v} q).IsEquivalence where
  essSurj := ⟨fun N => ⟨inv N, ⟨mellinInv N⟩⟩⟩

/-! ### Line bundles, delta modules and translations -/

section Line

variable (q : I → Rˣ)

/-- The inverse of the shift, for units `q j`. -/
noncomputable def unshift (j : I) : MvPolynomial I R →ₐ[R] MvPolynomial I R :=
  aeval fun i => if i = j then C (((q j)⁻¹ : Rˣ) : R) * (X j - 1) else X i

@[simp] theorem unshift_C (j : I) (r : R) : unshift q j (C r) = C r := aeval_C _ _

@[simp] theorem shift_C (q : I → R) (j : I) (r : R) : shift q j (C r) = C r := aeval_C _ _

@[simp] theorem unshift_shift (j : I) (p : MvPolynomial I R) :
    unshift q j (shift (fun i => (q i : R)) j p) = p := by
  have h : (unshift q j).comp (shift (fun i => (q i : R)) j) = AlgHom.id R _ := by
    refine MvPolynomial.algHom_ext fun i => ?_
    by_cases hij : i = j
    · subst hij
      simp [unshift, shift, ← mul_assoc, ← C_mul]
    · simp [unshift, shift, hij]
  exact DFunLike.congr_fun h p

@[simp] theorem shift_unshift (j : I) (p : MvPolynomial I R) :
    shift (fun i => (q i : R)) j (unshift q j p) = p := by
  have h : (shift (fun i => (q i : R)) j).comp (unshift q j) = AlgHom.id R _ := by
    refine MvPolynomial.algHom_ext fun i => ?_
    by_cases hij : i = j
    · subst hij
      simp [unshift, shift, ← mul_assoc, ← C_mul]
    · simp [unshift, shift, hij]
  exact DFunLike.congr_fun h p

theorem unshift_comm (i j : I) (p : MvPolynomial I R) :
    unshift q i (unshift q j p) = unshift q j (unshift q i p) := by
  by_cases hij : i = j
  · rw [hij]
  have h : (unshift q i).comp (unshift q j) = (unshift q j).comp (unshift q i) := by
    refine MvPolynomial.algHom_ext fun k => ?_
    by_cases hi : k = i
    · subst hi
      simp [unshift, hij]
    · by_cases hj : k = j
      · subst hj
        simp [unshift, hi]
      · simp [unshift, hi, hj]
  exact DFunLike.congr_fun h p

/-- The line bundle with multipliers `a i`: the polynomial ring with `x i p = a i σ i⁻¹ p`. -/
noncomputable def line (a : I → Rˣ) : EqMod.{u, max u w} (fun i => (q i : R)) where
  carrier := ModuleCat.of (MvPolynomial I R) (MvPolynomial I R)
  x := fun i =>
    { toFun := fun p => C (a i : R) * unshift q i p
      invFun := fun p => C (((a i)⁻¹ : Rˣ) : R) * shift (fun i => (q i : R)) i p
      left_inv := fun p => by
        beta_reduce
        rw [map_mul, shift_unshift, shift_C, ← mul_assoc, ← C_mul, Units.inv_mul, C_1, one_mul]
      right_inv := fun p => by
        beta_reduce
        rw [map_mul, unshift_shift, unshift_C, ← mul_assoc, ← C_mul, Units.mul_inv, C_1, one_mul]
      map_add' := fun p r => by rw [map_add, mul_add] }
  comm_x i j p := by
    change (C (a i : R) * unshift q i (C (a j : R) * unshift q j p) : MvPolynomial I R) =
      C (a j : R) * unshift q j (C (a i : R) * unshift q i p)
    rw [map_mul, map_mul, unshift_C, unshift_C, unshift_comm]; ring
  smul_x j p m := by
    change p * (C (a j : R) * unshift q j m) =
      C (a j : R) * unshift q j (shift (fun i => (q i : R)) j p * m)
    rw [map_mul, unshift_shift]; ring

/-- The line bundle with multipliers `a i` represents the solutions of `x i n = a i n`. The delta
module at the point `a` represents them on the other side, so the transform sends it to this line
bundle. -/
noncomputable def lineHom (a : I → Rˣ) (N : EqMod.{u, max u w} (fun i => (q i : R))) :
    (line q a ⟶ N) ≃ {n : N.carrier // ∀ i, N.x i n = (C (a i : R) : MvPolynomial I R) • n} where
  toFun f := ⟨f.hom.hom (1 : MvPolynomial I R), fun i => by
    have h : f.hom.hom (C (a i : R) * unshift q i 1 : MvPolynomial I R) =
      N.x i (f.hom.hom (1 : MvPolynomial I R)) := f.comm i (1 : MvPolynomial I R)
    rw [← h, map_one]
    exact f.hom.hom.map_smul (C (a i : R)) (1 : MvPolynomial I R)⟩
  invFun n := ⟨ModuleCat.ofHom (LinearMap.toSpanSingleton (MvPolynomial I R) N.carrier n.1),
    fun i p => by
      change (C (a i : R) * unshift q i p) • n.1 = N.x i ((show MvPolynomial I R from p) • n.1)
      have h := N.smul_x i (unshift q i p) n.1
      rw [n.2 i] at h
      rw [mul_comm, mul_smul]
      exact h.trans (congrArg (fun r : MvPolynomial I R => N.x i (r • n.1)) (shift_unshift q i p))⟩
  left_inv f := by
    ext p
    change (show MvPolynomial I R from p) • f.hom.hom (1 : MvPolynomial I R) = f.hom.hom p
    refine (f.hom.hom.map_smul _ _).symm.trans ?_
    exact congrArg f.hom.hom (mul_one (show MvPolynomial I R from p))
  right_inv n := Subtype.ext (one_smul (MvPolynomial I R) n.1)

end Line

/-- The translation by `b`: the coordinate `x i` acts as `b i x i`. -/
def pull {q : I → R} (b : I → Rˣ) (M : QDiffMod.{u, v} q) : QDiffMod.{u, v} q where
  carrier := M.carrier
  D := M.D
  x := fun i => (M.x i).trans (LinearEquiv.smulOfUnit (b i))
  comm_D := M.comm_D
  comm_x i j m := by
    change (b i : R) • M.x i ((b j : R) • M.x j m) = (b j : R) • M.x j ((b i : R) • M.x i m)
    rw [map_smul, map_smul, M.comm_x i j, smul_comm]
  D_x_of_ne i j m h := by
    change M.D i ((b j : R) • M.x j m) = (b j : R) • M.x j (M.D i m)
    rw [map_smul, M.D_x_of_ne i j m h]
  D_x i m := by
    change M.D i ((b i : R) • M.x i m) = (b i : R) • M.x i (q i • M.D i m + m)
    rw [map_smul, M.D_x]

/-- Under the transform, translation by `b` becomes multiplication of `x i` by `b i`, the tensor
product with the line bundle with multipliers `b i`. -/
theorem mellin_pull_x {q : I → R} (b : I → Rˣ) (M : QDiffMod.{u, v} q) (i : I) (m : M.carrier) :
    ((mellin q).obj (pull b M)).x i m = (b i : R) • M.x i m := rfl

/-- **The correspondence for a torus of any rank.** -/
-- Ref: [laumon1996]
theorem torus_correspondence (q a : I → Rˣ) :
    (mellin.{u, v} fun i => (q i : R)).IsEquivalence ∧
    (∀ N : EqMod.{u, max u w} (fun i => (q i : R)), Nonempty ((line q a ⟶ N) ≃
      {n : N.carrier // ∀ i, N.x i n = (C (a i : R) : MvPolynomial I R) • n})) ∧
    (∀ (M : QDiffMod.{u, v} fun i => (q i : R)) (i : I) (m : M.carrier),
      ((mellin fun i => (q i : R)).obj (pull a M)).x i m = (a i : R) • M.x i m) :=
  ⟨inferInstance, fun N => ⟨lineHom q a N⟩, fun _ _ _ => rfl⟩

end MathlibExt.QMellin.Torus
