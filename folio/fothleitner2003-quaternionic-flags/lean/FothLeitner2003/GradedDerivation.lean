import Mathlib.LinearAlgebra.ExteriorAlgebra.Basic
import Mathlib.LinearAlgebra.CliffordAlgebra.Fold

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Twisted derivations of an exterior algebra over a derivation of the base

Let `A` be a commutative ring, `M` an `A`-module and `σ` an `A`-algebra endomorphism of
`B = ⋀_A M`. A `σ`-derivation is an additive map `D : B → B` with
`D (w w') = σ w · D w' + D w · w'`. It need not be `A`-linear.

`tder_exists`: suppose given a derivation `δ : A → B` and an additive `D₀ : M → B` with
`D₀ (a x) = a D₀ x + δ a · x`. If `σ x · δ a = δ a · x` and `σ x · D₀ x + D₀ x · x = 0`, there is a
`σ`-derivation `D` with `D a = δ a` and `D x = D₀ x`; `tder_ext` says that it is unique.

The proof makes `B × B` an `A`-module by `a (u, v) = (a u + δ a · v, a v)`. The operators
`(u, v) ↦ (σ x · u + D₀ x · v, x · v)` are linear for this structure, are `A`-linear in `x` and
have square zero. So the universal property of the exterior algebra gives an action of `B` on
`B × B`, and `D w` is the first component of `w · (0, 1)`.
-/

namespace FothLeitner2003.Multivector

open ExteriorAlgebra

variable {A M : Type*} [CommRing A] [AddCommGroup M] [Module A M]

local notation "B" => ExteriorAlgebra A M

/-- Induction on an exterior algebra by left multiplication with vectors. -/
theorem left_induction {C : B → Prop} (alg : ∀ a, C (algebraMap A B a))
    (add : ∀ x y, C x → C y → C (x + y)) (mul : ∀ u x, C x → C (ι A u * x)) (x : B) : C x :=
  CliffordAlgebra.left_induction (0 : QuadraticForm A M) alg add
    (fun x u hx => mul u x hx) x

/-- Data for a `σ`-derivation. -/
structure TData (A M : Type*) [CommRing A] [AddCommGroup M] [Module A M] where
  /-- The twist. -/
  σ : ExteriorAlgebra A M →ₐ[A] ExteriorAlgebra A M
  /-- The values on scalars. -/
  δ : A →+ ExteriorAlgebra A M
  /-- The values on vectors. -/
  D₀ : M →+ ExteriorAlgebra A M
  δ_mul : ∀ a b, δ (a * b) = a • δ b + b • δ a
  D₀_smul : ∀ (a : A) x, D₀ (a • x) = a • D₀ x + δ a * ι A x
  comm : ∀ a x, σ (ι A x) * δ a = δ a * ι A x
  sq : ∀ x, σ (ι A x) * D₀ x + D₀ x * ι A x = 0

namespace TData

variable (d : TData A M)

lemma δ_one : d.δ 1 = 0 := by
  have h := d.δ_mul 1 1
  rw [mul_one, one_smul] at h
  exact left_eq_add.mp h

/-- `B × B` with the twisted action of `A`. -/
def Tw (_ : TData A M) : Type _ := B × B

instance : AddCommGroup d.Tw := inferInstanceAs (AddCommGroup (B × B))

instance : Module A d.Tw where
  smul a z := (a • z.1 + d.δ a * z.2, a • z.2)
  one_smul z := Prod.ext (by
    change (1 : A) • z.1 + d.δ 1 * z.2 = z.1
    rw [δ_one, zero_mul, add_zero, one_smul]) (one_smul A z.2)
  mul_smul a b z := Prod.ext (by
    change (a * b) • z.1 + d.δ (a * b) * z.2 = a • (b • z.1 + d.δ b * z.2) + d.δ a * (b • z.2)
    rw [d.δ_mul, add_mul, smul_add, mul_smul, smul_mul_assoc, smul_mul_assoc, mul_smul_comm,
      add_assoc]) (mul_smul a b z.2)
  smul_zero a := Prod.ext (by
    change a • (0 : B) + d.δ a * 0 = 0
    rw [smul_zero, mul_zero, add_zero]) (smul_zero a)
  smul_add a z w := Prod.ext (by
    change a • (z.1 + w.1) + d.δ a * (z.2 + w.2) = (a • z.1 + d.δ a * z.2) + (a • w.1 + d.δ a * w.2)
    rw [smul_add, mul_add]; abel) (smul_add a z.2 w.2)
  add_smul a b z := Prod.ext (by
    change (a + b) • z.1 + d.δ (a + b) * z.2 = (a • z.1 + d.δ a * z.2) + (b • z.1 + d.δ b * z.2)
    rw [add_smul, map_add, add_mul]; abel) (add_smul a b z.2)
  zero_smul z := Prod.ext (by
    change (0 : A) • z.1 + d.δ 0 * z.2 = 0
    rw [zero_smul, map_zero, zero_mul, add_zero]) (zero_smul A z.2)

lemma smul_def (a : A) (z : d.Tw) :
    a • z = ((a • z.1 + d.δ a * z.2, a • z.2) : B × B) := rfl

/-- The operator `(u, v) ↦ (σ x · u + D₀ x · v, x · v)`. -/
def op : M →ₗ[A] Module.End A d.Tw where
  toFun x :=
    { toFun := fun z => ((d.σ (ι A x) * z.1 + d.D₀ x * z.2, ι A x * z.2) : B × B)
      map_add' := fun z w => Prod.ext (by
        change d.σ (ι A x) * (z.1 + w.1) + d.D₀ x * (z.2 + w.2) =
          (d.σ (ι A x) * z.1 + d.D₀ x * z.2) + (d.σ (ι A x) * w.1 + d.D₀ x * w.2)
        rw [mul_add, mul_add]; abel) (mul_add _ _ _)
      map_smul' := fun a z => Prod.ext (by
        change d.σ (ι A x) * (a • z.1 + d.δ a * z.2) + d.D₀ x * (a • z.2) =
          a • (d.σ (ι A x) * z.1 + d.D₀ x * z.2) + d.δ a * (ι A x * z.2)
        rw [mul_add, ← mul_assoc, d.comm, mul_smul_comm, mul_smul_comm, smul_add, mul_assoc]
        abel) (mul_smul_comm _ _ _) }
  map_add' x y := LinearMap.ext fun z => Prod.ext (by
    change d.σ (ι A (x + y)) * z.1 + d.D₀ (x + y) * z.2 =
      (d.σ (ι A x) * z.1 + d.D₀ x * z.2) + (d.σ (ι A y) * z.1 + d.D₀ y * z.2)
    rw [map_add, map_add, map_add, add_mul, add_mul]; abel) (by
    change ι A (x + y) * z.2 = ι A x * z.2 + ι A y * z.2
    rw [map_add, add_mul])
  map_smul' a x := LinearMap.ext fun z => Prod.ext (by
    change d.σ (ι A (a • x)) * z.1 + d.D₀ (a • x) * z.2 =
      a • (d.σ (ι A x) * z.1 + d.D₀ x * z.2) + d.δ a * (ι A x * z.2)
    rw [map_smul, map_smul, d.D₀_smul, add_mul, smul_mul_assoc, smul_mul_assoc, smul_add, mul_assoc]
    abel) (by
    change ι A (a • x) * z.2 = a • (ι A x * z.2)
    rw [map_smul, smul_mul_assoc])

lemma op_sq (x : M) : d.op x * d.op x = 0 := LinearMap.ext fun z => Prod.ext (by
    change d.σ (ι A x) * (d.σ (ι A x) * z.1 + d.D₀ x * z.2) + d.D₀ x * (ι A x * z.2) = 0
    rw [mul_add, ← mul_assoc, ← map_mul, ι_sq_zero, map_zero, zero_mul, zero_add, ← mul_assoc,
      ← mul_assoc, ← add_mul, d.sq, zero_mul]) (by
    change ι A x * (ι A x * z.2) = 0
    rw [← mul_assoc, ι_sq_zero, zero_mul])

/-- The action of `B` on `B × B`. -/
noncomputable def act : B →ₐ[A] Module.End A d.Tw := ExteriorAlgebra.lift A ⟨d.op, d.op_sq⟩

/-- The `σ`-derivation, as a function. -/
noncomputable def der (w : B) : B := (d.act w ((0, 1) : B × B)).1

lemma act_apply (w : B) : ∀ z : B × B, d.act w z =
    ((d.σ w * z.1 + d.der w * z.2, w * z.2) : B × B) := by
  induction w using left_induction with
  | alg a =>
    intro z
    have h : ∀ z : B × B, d.act (algebraMap A B a) z =
        ((a • z.1 + d.δ a * z.2, a • z.2) : B × B) := fun z => by
      rw [AlgHom.commutes]; rfl
    rw [der, h, h, AlgHom.commutes, ← Algebra.smul_def, ← Algebra.smul_def, smul_zero, zero_add,
      mul_one]
  | add x y hx hy =>
    intro z
    have h : d.der (x + y) = d.der x + d.der y := by rw [der, map_add]; rfl
    rw [map_add, h]
    refine (congrArg₂ (· + ·) (hx z) (hy z)).trans (Prod.ext ?_ (add_mul _ _ _).symm)
    change (d.σ x * z.1 + d.der x * z.2) + (d.σ y * z.1 + d.der y * z.2) = _
    rw [map_add, add_mul, add_mul]; abel_nf
  | mul u x hx =>
    have h : ∀ z : B × B, d.act (ι A u * x) z =
        ((d.σ (ι A u) * (d.σ x * z.1 + d.der x * z.2) + d.D₀ u * (x * z.2),
          ι A u * (x * z.2)) : B × B) := fun z => by
      rw [map_mul, Module.End.mul_apply, hx, act, ExteriorAlgebra.lift_ι_apply]; rfl
    have h' : d.der (ι A u * x) = d.σ (ι A u) * d.der x + d.D₀ u * x := by
      rw [der, h]; simp
    intro z
    rw [h, h', map_mul]
    refine Prod.ext ?_ (mul_assoc _ _ _).symm
    simp only [mul_add, add_mul, mul_assoc, add_assoc]

lemma der_algebraMap (a : A) : d.der (algebraMap A B a) = d.δ a := by
  rw [der, AlgHom.commutes]
  change a • (0 : B) + d.δ a * 1 = _
  rw [smul_zero, zero_add, mul_one]

lemma der_ι (x : M) : d.der (ι A x) = d.D₀ x := by
  rw [der, act, ExteriorAlgebra.lift_ι_apply]
  change d.σ (ι A x) * 0 + d.D₀ x * 1 = _
  rw [mul_zero, zero_add, mul_one]

lemma der_add (x y : B) : d.der (x + y) = d.der x + d.der y := by rw [der, map_add]; rfl

lemma der_mul (x y : B) : d.der (x * y) = d.σ x * d.der y + d.der x * y := by
  have h := congrArg Prod.fst (d.act_apply x (d.act y ((0, 1) : B × B)))
  have h2 : (d.act y ((0, 1) : B × B)).2 = y := by rw [act_apply]; exact mul_one y
  change (d.act x (d.act y ((0, 1) : B × B))).1 = _ at h
  rw [h2] at h
  rw [der, map_mul]
  exact h

end TData

/-- `D` is a `σ`-derivation. -/
def IsTDer (σ : B →ₐ[A] B) (D : B →+ B) : Prop := ∀ x y, D (x * y) = σ x * D y + D x * y

/-- **Existence.** -/
theorem tder_exists (d : TData A M) : ∃ D : B →+ B, IsTDer d.σ D ∧
    (∀ a, D (algebraMap A B a) = d.δ a) ∧ ∀ x, D (ι A x) = d.D₀ x :=
  ⟨AddMonoidHom.mk' d.der d.der_add, d.der_mul, d.der_algebraMap, d.der_ι⟩

/-- **Uniqueness.** -/
theorem tder_ext {σ : B →ₐ[A] B} {D D' : B →+ B} (h : IsTDer σ D) (h' : IsTDer σ D')
    (h0 : ∀ a, D (algebraMap A B a) = D' (algebraMap A B a)) (h1 : ∀ x, D (ι A x) = D' (ι A x)) :
    D = D' := by
  refine AddMonoidHom.ext fun x => ?_
  induction x using left_induction with
  | alg a => exact h0 a
  | add x y hx hy => rw [map_add, map_add, hx, hy]
  | mul u x hx => rw [h, h', hx, h1]

end FothLeitner2003.Multivector
