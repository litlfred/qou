import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.Positivity

/-!
# The pairing of `ℤ^ι` with `R^ι`, and the square length

`dot e k = ∑ e_i k_i` for a lattice vector `e` and `k` over a commutative ring `R`, and `sq k = ∑ k_i²`.
Over an ordered commutative ring: `dot_sq_le` is Cauchy–Schwarz, and `sq_linear_le` bounds the square length of
a linear image, with an explicit constant and no norm.

Used by `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.
-/

set_option autoImplicit false

namespace LatticeGreenDecay

variable {ι R : Type*}

/-- A sum over a symmetric set does not change under `e ↦ -e`. -/
theorem sum_symm {G M : Type*} [AddGroup G] [AddCommMonoid M] {S : Finset G}
    (hS : ∀ e ∈ S, -e ∈ S) (f : G → M) : ∑ e ∈ S, f (-e) = ∑ e ∈ S, f e :=
  Finset.sum_nbij' (fun e => -e) (fun e => -e) hS hS (by simp) (by simp) fun _ _ => rfl

variable [Fintype ι]

section Ring

variable [CommRing R]

/-- The pairing of a lattice vector with a vector over `R`. -/
def dot (e : ι → ℤ) (k : ι → R) : R := ∑ i, (e i : R) * k i

/-- The square length. -/
def sq (k : ι → R) : R := ∑ i, k i ^ 2

theorem dot_add (e f : ι → ℤ) (k : ι → R) : dot (e + f) k = dot e k + dot f k := by
  simp [dot, add_mul, Finset.sum_add_distrib]

@[simp] theorem dot_neg (e : ι → ℤ) (k : ι → R) : dot (-e) k = -dot e k := by simp [dot]

@[simp] theorem dot_zero_left (k : ι → R) : dot 0 k = 0 := by simp [dot]

@[simp] theorem dot_zero_right (e : ι → ℤ) : dot e (0 : ι → R) = 0 := by simp [dot]

end Ring

section Ordered

variable [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

theorem sq_nonneg' (k : ι → R) : 0 ≤ sq k := Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem sq_pos {k : ι → R} (hk : k ≠ 0) : 0 < sq k := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hk
  exact Finset.sum_pos' (fun _ _ => sq_nonneg _) ⟨i, Finset.mem_univ _, by
    have : k i ≠ 0 := hi
    positivity⟩

/-- Cauchy–Schwarz. -/
theorem dot_sq_le (e : ι → ℤ) (k : ι → R) : dot e k ^ 2 ≤ sq (fun i => (e i : R)) * sq k :=
  Finset.sum_mul_sq_le_sq_mul_sq _ _ _

/-- A linear map of `R^ι` is bounded for the square length. -/
theorem sq_linear_le [DecidableEq ι] (L : (ι → R) →ₗ[R] (ι → R)) :
    ∃ B, 0 < B ∧ ∀ k, sq (L k) ≤ B * sq k := by
  refine ⟨∑ i, ∑ j, (L (Pi.single j 1) i) ^ 2 + 1,
    add_pos_of_nonneg_of_pos (Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _)
      one_pos, fun k => ?_⟩
  have h : ∀ i, L k i = ∑ j, L (Pi.single j 1) i * k j := fun i => by
    conv_lhs => rw [L.pi_apply_eq_sum_univ k]
    simp [Finset.sum_apply, mul_comm, Pi.single_comm, ← Pi.single_apply]
  calc sq (L k) ≤ ∑ i, (∑ j, (L (Pi.single j 1) i) ^ 2) * sq k := Finset.sum_le_sum fun i _ => by
        rw [h]; exact Finset.sum_mul_sq_le_sq_mul_sq _ _ _
    _ = (∑ i, ∑ j, (L (Pi.single j 1) i) ^ 2) * sq k := by rw [Finset.sum_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) (sq_nonneg' k)

end Ordered

end LatticeGreenDecay
