import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Antidiag.Prod

/-!
# Truncated power series as operators

For an algebra `A` over a commutative ring `R`, `truncOp R N : A⟦X⟧ →+* End_R (A^N)` lets a series
act on `A^N ≅ A⟦X⟧/(X^N)` by left multiplication. It only sees the coefficients below `N`
(`truncOp_congr`), and the maps for all `N` together are injective (`eq_of_truncOp`). When `A` is a
normed algebra this puts `A[X]/(X^N)` inside an algebra of bounded operators.
-/

namespace PowerSeries

open Finset

variable (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The polynomial with coefficients `v`. -/
def ofVec {N : ℕ} (v : Fin N → A) : A⟦X⟧ := mk fun k => if h : k < N then v ⟨k, h⟩ else 0

lemma coeff_ofVec {N : ℕ} (v : Fin N → A) (k : ℕ) :
    coeff k (ofVec v) = if h : k < N then v ⟨k, h⟩ else 0 := coeff_mk _ _

/-- Left multiplication by a series on `A^N ≅ A⟦X⟧/(X^N)`. -/
noncomputable def truncOp (N : ℕ) : A⟦X⟧ →+* Module.End R (Fin N → A) where
  toFun f :=
    { toFun := fun v i => coeff i (f * ofVec v)
      map_add' := fun v w => by
        ext i
        rw [Pi.add_apply, ← map_add, ← mul_add]
        congr 2
        ext k
        simp only [map_add, coeff_ofVec]
        split_ifs <;> simp
      map_smul' := fun c v => by
        ext i
        simp only [RingHom.id_apply, Pi.smul_apply, coeff_mul, smul_sum, coeff_ofVec]
        refine sum_congr rfl fun p _ => ?_
        split_ifs <;> simp }
  map_one' := by
    refine LinearMap.ext fun v => funext fun i => ?_
    simp [coeff_ofVec]
  map_zero' := by
    refine LinearMap.ext fun v => funext fun i => ?_
    simp
  map_add' f g := by
    refine LinearMap.ext fun v => funext fun i => ?_
    simp [add_mul]
  map_mul' f g := by
    refine LinearMap.ext fun v => funext fun i => ?_
    show coeff i (f * g * ofVec v) = coeff i (f * ofVec fun l => coeff l (g * ofVec v))
    rw [mul_assoc, coeff_mul, coeff_mul]
    refine sum_congr rfl fun p hp => ?_
    have h : p.2 < N := lt_of_le_of_lt (Finset.HasAntidiagonal.antidiagonal.snd_le hp) i.isLt
    rw [coeff_ofVec, dif_pos h]

lemma truncOp_apply (N : ℕ) (f : A⟦X⟧) (v : Fin N → A) (i : Fin N) :
    truncOp R N f v i = coeff i (f * ofVec v) := rfl

/-- `truncOp R N` only sees the coefficients below `N`. -/
lemma truncOp_congr {N : ℕ} {f g : A⟦X⟧} (h : ∀ k < N, coeff k f = coeff k g) :
    truncOp R N f = truncOp R N g := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [truncOp_apply, truncOp_apply, coeff_mul, coeff_mul]
  refine sum_congr rfl fun p hp => ?_
  rw [h p.1 (lt_of_le_of_lt (Finset.HasAntidiagonal.antidiagonal.fst_le hp) i.isLt)]

/-- The truncations of all orders determine a power series. -/
theorem eq_of_truncOp {f g : A⟦X⟧} (h : ∀ N, truncOp R N f = truncOp R N g) : f = g := by
  ext k
  have e : ofVec (fun i : Fin (k + 1) => if (i : ℕ) = 0 then (1 : A) else 0) = 1 := by
    ext l
    rw [coeff_ofVec, coeff_one]
    split_ifs <;> first | rfl | omega
  have := congrFun (LinearMap.congr_fun (h (k + 1))
    (fun i => if (i : ℕ) = 0 then (1 : A) else 0)) (Fin.last k)
  simpa only [truncOp_apply, e, mul_one, Fin.val_last] using this

/-- A series is the sum of its terms below `N`, modulo `X^N`. -/
lemma truncOp_mk (N : ℕ) (a : ℕ → A) :
    truncOp R N (mk a) = ∑ k ∈ range N, truncOp R N (C (a k) * X ^ k) := by
  rw [← map_sum]
  refine truncOp_congr R fun k hk => ?_
  rw [map_sum, coeff_mk]
  simp only [coeff_C_mul_X_pow]
  rw [sum_ite_eq, if_pos (mem_range.2 hk)]

end PowerSeries
