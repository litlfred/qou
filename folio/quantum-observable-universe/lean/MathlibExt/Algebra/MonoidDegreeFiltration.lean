import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.RingTheory.Ideal.Quotient.Defs
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Algebra.Algebra.Operations

/-!
# The degree filtration of a monoid algebra

Let `deg : W → ℕ` be additive on a monoid `W`. The elements of `R[W]` all of whose terms have degree at least `k`
form a two-sided ideal `degGE k`, with `degGE j · degGE k ⊆ degGE (j + k)`. In the quotient by `degGE (m + 1)` an element
`1 + u` with `u` in `degGE 1` is a unit.
-/

set_option autoImplicit false

namespace MathlibExt.DegreeFiltration

/-- Coefficient access `f w := f.coeff w`. Mathlib made `MonoidAlgebra` a structure and dropped this coercion;
restoring it keeps the statements below in their original form. -/
noncomputable instance instCoeFunCoeff (S W : Type*) [Semiring S] : CoeFun (MonoidAlgebra S W) (fun _ => W → S) :=
  ⟨fun f => ⇑f.coeff⟩

universe u v

variable (R : Type u) [CommRing R] {W : Type v} [Monoid W] (deg : W →* Multiplicative ℕ)

/-- If the terms of `f` satisfy `P` and the terms of `g` satisfy `Q`, the terms of `f g` are products of such. -/
theorem mul_apply_eq_zero {R : Type u} [CommRing R] {P Q T : W → Prop} (h : ∀ a b, P a → Q b → T (a * b))
    {f g : MonoidAlgebra R W} (hf : ∀ w, ¬ P w → f w = 0) (hg : ∀ w, ¬ Q w → g w = 0) (w : W) (hw : ¬ T w) :
    (f * g) w = 0 := by
  let S : AddSubmonoid (MonoidAlgebra R W) :=
    { carrier := {x | x w = 0}
      zero_mem' := rfl
      add_mem' := fun {x y} hx hy => by
        show (x + y) w = 0
        rw [MonoidAlgebra.coeff_add, Finsupp.add_apply, show x w = 0 from hx, show y w = 0 from hy, add_zero] }
  show f * g ∈ S
  rw [MonoidAlgebra.mul_def]
  refine S.sum_mem fun a ha => S.sum_mem fun b hb => ?_
  refine Finsupp.single_eq_of_ne ?_
  rintro rfl
  by_cases h1 : P a
  · by_cases h2 : Q b
    · exact hw (h a b h1 h2)
    · exact Finsupp.mem_support_iff.1 hb (hg b h2)
  · exact Finsupp.mem_support_iff.1 ha (hf a h1)

/-- The elements all of whose terms have degree at least `k`. -/
def degGE (k : ℕ) : Ideal (MonoidAlgebra R W) where
  carrier := {f | ∀ w, Multiplicative.toAdd (deg w) < k → f w = 0}
  zero_mem' _ _ := rfl
  add_mem' {f g} hf hg w hw := by
    show (f + g) w = 0
    rw [MonoidAlgebra.coeff_add, Finsupp.add_apply, hf w hw, hg w hw, add_zero]
  smul_mem' f g hg w hw := by
    refine mul_apply_eq_zero (P := fun _ => True) (Q := fun w => k ≤ Multiplicative.toAdd (deg w))
      (T := fun w => k ≤ Multiplicative.toAdd (deg w)) (fun a b _ hb => ?_) (fun w h => absurd trivial h)
      (fun w h => hg w (by omega)) w (by omega)
    beta_reduce at *; rw [map_mul, toAdd_mul]; omega

variable {R deg}

theorem mem_degGE {k : ℕ} {f : MonoidAlgebra R W} :
    f ∈ degGE R deg k ↔ ∀ w, Multiplicative.toAdd (deg w) < k → f w = 0 := Iff.rfl

theorem mul_mem {j k : ℕ} {f g : MonoidAlgebra R W} (hf : f ∈ degGE R deg j) (hg : g ∈ degGE R deg k) :
    f * g ∈ degGE R deg (j + k) := fun w hw => by
  refine mul_apply_eq_zero (P := fun w => j ≤ Multiplicative.toAdd (deg w))
    (Q := fun w => k ≤ Multiplicative.toAdd (deg w)) (T := fun w => j + k ≤ Multiplicative.toAdd (deg w))
    (fun a b ha hb => ?_) (fun w h => hf w (by omega)) (fun w h => hg w (by omega)) w (by omega)
  beta_reduce at *; rw [map_mul, toAdd_mul]; omega

theorem mono {j k : ℕ} (h : j ≤ k) {f : MonoidAlgebra R W} (hf : f ∈ degGE R deg k) : f ∈ degGE R deg j :=
  fun w hw => hf w (by omega)

theorem mem_zero (f : MonoidAlgebra R W) : f ∈ degGE R deg 0 := fun _ h => absurd h (Nat.not_lt_zero _)

instance (k : ℕ) : (degGE R deg k).IsTwoSided :=
  ⟨fun {_} b h => by simpa using mul_mem h (mem_zero (deg := deg) b)⟩

theorem of_mem {w : W} {k : ℕ} (h : k ≤ Multiplicative.toAdd (deg w)) : MonoidAlgebra.of R W w ∈ degGE R deg k :=
  fun v hv => Finsupp.single_eq_of_ne (by rintro rfl; omega)

theorem pow_mem {f : MonoidAlgebra R W} (hf : f ∈ degGE R deg 1) (n : ℕ) : f ^ n ∈ degGE R deg n := by
  induction n with
  | zero => exact mem_zero _
  | succ n ih => rw [pow_succ]; exact mul_mem ih hf

/-- The sum of the terms of degree `n`. -/
def Homog (R : Type u) [CommRing R] (deg : W →* Multiplicative ℕ) (n : ℕ) : Submodule R (MonoidAlgebra R W) where
  carrier := {f | ∀ w, Multiplicative.toAdd (deg w) ≠ n → f w = 0}
  zero_mem' _ _ := rfl
  add_mem' {f g} hf hg w hw := by
    show (f + g) w = 0
    rw [MonoidAlgebra.coeff_add, Finsupp.add_apply, hf w hw, hg w hw, add_zero]
  smul_mem' r f hf w hw := by
    show (r • f) w = 0
    rw [MonoidAlgebra.coeff_smul, Finsupp.smul_apply, hf w hw, smul_zero]

theorem of_mem_homog {w : W} {n : ℕ} (h : Multiplicative.toAdd (deg w) = n) :
    MonoidAlgebra.of R W w ∈ Homog R deg n :=
  fun v hv => Finsupp.single_eq_of_ne (by rintro rfl; exact hv h)

theorem homog_mul_mem {j k : ℕ} {f g : MonoidAlgebra R W} (hf : f ∈ Homog R deg j) (hg : g ∈ Homog R deg k) :
    f * g ∈ Homog R deg (j + k) := fun w hw => by
  refine mul_apply_eq_zero (P := fun w => Multiplicative.toAdd (deg w) = j)
    (Q := fun w => Multiplicative.toAdd (deg w) = k) (T := fun w => Multiplicative.toAdd (deg w) = j + k)
    (fun a b ha hb => ?_) hf hg w hw
  beta_reduce at *; rw [map_mul, toAdd_mul]; omega

theorem homog_le {n : ℕ} {f : MonoidAlgebra R W} (hf : f ∈ Homog R deg n) : f ∈ degGE R deg n :=
  fun w hw => hf w (by omega)

/-- A homogeneous element of degree `n` with no term of degree `n` is zero. -/
theorem homog_eq_zero {n : ℕ} {f : MonoidAlgebra R W} (hf : f ∈ Homog R deg n) (h : f ∈ degGE R deg (n + 1)) :
    f = 0 := MonoidAlgebra.ext <| Finsupp.ext fun w => by
  by_cases hw : Multiplicative.toAdd (deg w) = n
  · exact h w (by omega)
  · exact hf w hw

/-- The truncation `R[W] / degGE (m + 1)`. -/
noncomputable abbrev Trunc (R : Type u) [CommRing R] (deg : W →* Multiplicative ℕ) (m : ℕ) : Type _ :=
  MonoidAlgebra R W ⧸ degGE R deg (m + 1)

/-- The quotient map as an algebra homomorphism. -/
noncomputable abbrev toTrunc (R : Type u) [CommRing R] (deg : W →* Multiplicative ℕ) (m : ℕ) : MonoidAlgebra R W →ₐ[R] Trunc R deg m :=
  Ideal.Quotient.mkₐ R (degGE R deg (m + 1))

theorem toTrunc_eq_zero {m : ℕ} {f : MonoidAlgebra R W} : toTrunc R deg m f = 0 ↔ f ∈ degGE R deg (m + 1) :=
  Ideal.Quotient.eq_zero_iff_mem

theorem isUnit_one_add {m : ℕ} {f : MonoidAlgebra R W} (hf : f ∈ degGE R deg 1) :
    IsUnit (1 + toTrunc R deg m f) := by
  refine IsNilpotent.isUnit_one_add ⟨m + 1, ?_⟩
  rw [← map_pow, toTrunc_eq_zero]
  exact pow_mem hf _

end MathlibExt.DegreeFiltration
