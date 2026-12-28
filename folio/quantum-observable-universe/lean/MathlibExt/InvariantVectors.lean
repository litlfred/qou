import MathlibExt.CoordinateProjection
import Mathlib.Algebra.Star.Module
import Mathlib.Algebra.Star.BigOperators

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The projection onto the invariant vectors of a unitary array

`W` is a finite unitary array with entries in a complex `*`-algebra `A`. A vector `ξ` is invariant
if `∑ⱼ ξⱼ W i j = ξᵢ`. `inv W` is the orthogonal projection onto the invariant vectors.

* `sum_inv_right`, `sum_inv_left`: `W P = P = P W`.
* `inv_intertwine`: if `W' T = T W` for a complex array `T`, then `P' T = T P`. The adjoint of `T`
  is then an intertwiner as well (`star_intertwine`), so both preserve invariant vectors.
* `inv_equiv`: `P` does not depend on the names of the indices.
-/

namespace InvariantVectors

open Finset

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℂ A] [StarModule ℂ A]
variable {I I' : Type*} [Fintype I] [DecidableEq I] [Fintype I'] [DecidableEq I']

/-- `W` is unitary. -/
structure IsUnitary (W : I → I → A) : Prop where
  uv : ∀ i j, ∑ k, W i k * star (W j k) = if i = j then 1 else 0
  vu : ∀ i j, ∑ k, star (W k i) * W k j = if i = j then 1 else 0

/-- The invariant vectors. -/
def fixed (W : I → I → A) : Submodule ℂ (EuclideanSpace ℂ I) where
  carrier := {ξ | ∀ i, ∑ j, ξ j • W i j = ξ i • 1}
  add_mem' {x y} hx hy i := by
    simp only [PiLp.add_apply, add_smul, sum_add_distrib]
    rw [hx i, hy i]
  zero_mem' i := by simp
  smul_mem' c x hx i := by
    simp only [PiLp.smul_apply, smul_eq_mul, mul_smul, ← smul_sum]
    rw [hx i]

/-- The projection onto the invariant vectors. -/
noncomputable def inv (W : I → I → A) (i j : I) : ℂ := CoordinateProjection.proj (fixed W) i j

theorem sum_inv_right (W : I → I → A) (i j : I) : ∑ k, inv W k j • W i k = inv W i j • 1 :=
  CoordinateProjection.col_mem (fixed W) j i

theorem star_inv (W : I → I → A) (i j : I) : star (inv W i j) = inv W j i :=
  CoordinateProjection.star_proj _ i j

theorem sum_inv_left {W : I → I → A} (hW : IsUnitary W) (i j : I) :
    ∑ k, inv W i k • W k j = inv W i j • 1 := by
  have e : ∀ k, inv W i k • (1 : A) = ∑ m, inv W i m • star (W k m) := fun k => by
    have := congrArg star (sum_inv_right W k i)
    simp only [star_sum, star_smul, star_inv, star_one] at this
    exact this.symm
  calc _ = ∑ k, ∑ m, inv W i m • (star (W k m) * W k j) := by
        refine sum_congr rfl fun k _ => ?_
        rw [← one_mul (W k j), ← smul_mul_assoc, e, sum_mul]
        simp only [smul_mul_assoc, one_mul]
    _ = ∑ m, inv W i m • ∑ k, star (W k m) * W k j := by
        rw [sum_comm]; simp only [smul_sum]
    _ = _ := by simp [hW.vu]

theorem star_intertwine {W : I → I → A} {W' : I' → I' → A} (hW : IsUnitary W) (hW' : IsUnitary W')
    {T : I' → I → ℂ} (hT : ∀ i j, ∑ k, T k j • W' i k = ∑ k, T i k • W k j) (r : I) (s : I') :
    ∑ j, star (T s j) • W r j = ∑ i, star (T i r) • W' i s := by
  have e : ∀ i j, ∑ k, star (T k j) • star (W' i k) = ∑ k, star (T i k) • star (W k j) := by
    intro i j
    simpa only [star_sum, star_smul] using congrArg star (hT i j)
  calc _ = ∑ j, ∑ k, star (T k j) • (W r j * ∑ i, star (W' i k) * W' i s) := by
        refine sum_congr rfl fun j _ => ?_
        simp [hW'.vu]
    _ = ∑ j, ∑ i, W r j * (∑ k, star (T k j) • star (W' i k)) * W' i s := by
        refine sum_congr rfl fun j _ => ?_
        simp only [mul_sum, sum_mul, smul_sum, mul_smul_comm, smul_mul_assoc, mul_assoc]
        exact sum_comm
    _ = ∑ i, ∑ j, ∑ k, star (T i k) • (W r j * star (W k j)) * W' i s := by
        rw [sum_comm]
        simp only [e, mul_sum, sum_mul, mul_smul_comm]
    _ = ∑ i, ∑ k, star (T i k) • ((∑ j, W r j * star (W k j)) * W' i s) := by
        refine sum_congr rfl fun i _ => ?_
        rw [sum_comm]
        simp only [sum_mul, smul_sum, smul_mul_assoc]
    _ = _ := by simp [hW.uv]

/-- **Naturality.** -/
theorem inv_intertwine {W : I → I → A} {W' : I' → I' → A} (hW : IsUnitary W) (hW' : IsUnitary W')
    {T : I' → I → ℂ} (hT : ∀ i j, ∑ k, T k j • W' i k = ∑ k, T i k • W k j) (a : I') (b : I) :
    ∑ k, inv W' a k * T k b = ∑ k, T a k * inv W k b := by
  refine CoordinateProjection.proj_intertwine (fixed W) (fixed W') (T := T) ?_ ?_ a b
  · intro ξ hξ i
    change ∑ j, (∑ l, T j l * ξ l) • W' i j = (∑ l, T i l * ξ l) • (1 : A)
    calc _ = ∑ l, ξ l • ∑ j, T j l • W' i j := by
          simp only [sum_smul, smul_sum, smul_smul]
          rw [sum_comm]
          simp only [mul_comm]
      _ = ∑ k, T i k • ∑ l, ξ l • W k l := by
          simp only [hT, smul_sum, smul_smul]
          rw [sum_comm]
          simp only [mul_comm]
      _ = _ := by
          rw [sum_smul]
          refine sum_congr rfl fun k _ => ?_
          rw [show ∑ l, ξ l • W k l = ξ k • 1 from hξ k, smul_smul]
  · intro ξ hξ i
    change ∑ j, (∑ l, star (T l j) * ξ l) • W i j = (∑ l, star (T l i) * ξ l) • (1 : A)
    calc _ = ∑ l, ξ l • ∑ j, star (T l j) • W i j := by
          simp only [sum_smul, smul_sum, smul_smul]
          rw [sum_comm]
          simp only [mul_comm]
      _ = ∑ k, star (T k i) • ∑ l, ξ l • W' k l := by
          simp only [star_intertwine hW hW' hT, smul_sum, smul_smul]
          rw [sum_comm]
          simp only [mul_comm]
      _ = _ := by
          rw [sum_smul]
          refine sum_congr rfl fun k _ => ?_
          rw [show ∑ l, ξ l • W' k l = ξ k • 1 from hξ k, smul_smul]

theorem inv_equiv {W : I → I → A} {W' : I' → I' → A} (hW : IsUnitary W) (hW' : IsUnitary W')
    (e : I ≃ I') (he : ∀ i j, W' (e i) (e j) = W i j) (i j : I) :
    inv W' (e i) (e j) = inv W i j := by
  have h := inv_intertwine hW hW' (T := fun k j => if k = e j then 1 else 0) (fun i j => by
    obtain ⟨i, rfl⟩ := e.surjective i
    simp [he]) (e i) j
  simpa using h

/-- On the trivial representation `inv` is the identity. -/
theorem inv_trivial (i j : I) :
    inv (fun i j : I => if i = j then (1 : A) else 0) i j = if i = j then 1 else 0 := by
  have hs : (WithLp.toLp 2 fun i => if i = j then (1 : ℂ) else 0) ∈
      fixed (fun i j : I => if i = j then (1 : A) else 0) := fun i => by simp
  have := CoordinateProjection.sum_proj_of_mem _ hs i
  simpa [inv] using this

/-! ### Products and sums of arrays -/

/-- The product of two arrays, on pairs of indices. -/
def tens (W : I → I → A) (V : I' → I' → A) (a b : I × I') : A := W a.1 b.1 * V a.2 b.2

theorem IsUnitary.tens {W : I → I → A} {V : I' → I' → A} (hW : IsUnitary W) (hV : IsUnitary V) :
    IsUnitary (tens W V) where
  uv a b := by
    obtain ⟨i, i'⟩ := a
    obtain ⟨j, j'⟩ := b
    calc _ = ∑ k, W i k * (∑ l, V i' l * star (V j' l)) * star (W j k) := by
          rw [Fintype.sum_prod_type]
          simp only [InvariantVectors.tens, star_mul, mul_sum, sum_mul, mul_assoc]
      _ = _ := by
          rw [hV.uv]
          by_cases h' : i' = j' <;> by_cases h : i = j <;> simp [h, h', hW.uv]
  vu a b := by
    obtain ⟨i, i'⟩ := a
    obtain ⟨j, j'⟩ := b
    calc _ = ∑ l, star (V l i') * (∑ k, star (W k i) * W k j) * V l j' := by
          rw [Fintype.sum_prod_type_right]
          simp only [InvariantVectors.tens, star_mul, mul_sum, sum_mul, mul_assoc]
      _ = _ := by
          rw [hW.vu]
          by_cases h' : i' = j' <;> by_cases h : i = j <;> simp [h, h', hV.vu]

end InvariantVectors
