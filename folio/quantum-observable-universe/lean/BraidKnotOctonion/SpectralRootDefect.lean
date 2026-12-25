import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Module
import Mathlib.Algebra.BigOperators.GroupWithZero.Action

/-!
# Root defects: `∏ᵢ (x − rᵢ)` in a noncommutative algebra

For `r : Fin d → K` and `x` in a `K`-algebra `R`, `rootDefect r x = (x − r₀)(x − r₁)⋯(x − r_{d−1})`.
It is invariant under conjugation by units (`rootDefect_conj`), and on a spectral element
`Σ_j c_j e_j` (orthogonal idempotents with sum `1`) it is `Σ_j (∏ᵢ (c_j − rᵢ)) e_j`
(`rootDefect_spectral`), so it vanishes when every `c_j` is one of the `rᵢ`. The Hecke quadratic
(`d = 2`) and the Birman–Murakami–Wenzl cubic (`d = 3`) are the cases used. Over any
commutative ring; no field, no analysis.
-/

set_option autoImplicit false

open Finset

namespace QOU.KohnoBCD.RootDefect

variable {K R : Type*} [CommRing K] [Ring R] [Algebra K R]

/-- `rootDefect r x = (x − r₀)(x − r₁)⋯(x − r_{d−1})`. -/
def rootDefect {d : ℕ} (r : Fin d → K) (x : R) : R :=
  (List.ofFn fun i => x - algebraMap K R (r i)).prod

theorem rootDefect_zero (r : Fin 0 → K) (x : R) : rootDefect r x = 1 := by
  simp [rootDefect]

theorem rootDefect_succ {d : ℕ} (r : Fin (d + 1) → K) (x : R) :
    rootDefect r x = (x - algebraMap K R (r 0)) * rootDefect (Fin.tail r) x := by
  simp only [rootDefect, List.ofFn_succ, List.prod_cons, Fin.tail]

/-- The cubic case written out. -/
theorem rootDefect_three (r : Fin 3 → K) (x : R) :
    rootDefect r x = (x - algebraMap K R (r 0)) * (x - algebraMap K R (r 1)) *
      (x - algebraMap K R (r 2)) := by
  simp only [rootDefect, List.ofFn_succ, List.ofFn_zero, List.prod_cons, List.prod_nil, mul_one,
    mul_assoc]
  rfl

/-- **Conjugation invariance.** -/
theorem rootDefect_conj {d : ℕ} (u : Rˣ) (r : Fin d → K) (x : R) :
    rootDefect r ((u : R) * x * (u⁻¹ : Rˣ)) = (u : R) * rootDefect r x * (u⁻¹ : Rˣ) := by
  induction d with
  | zero => simp [rootDefect_zero]
  | succ d ih =>
    rw [rootDefect_succ, rootDefect_succ, ih]
    have hc : (u : R) * x * (u⁻¹ : Rˣ) - algebraMap K R (r 0) =
        (u : R) * (x - algebraMap K R (r 0)) * (u⁻¹ : Rˣ) := by
      rw [mul_sub, sub_mul, ← Algebra.commutes, mul_assoc (algebraMap K R (r 0)), Units.mul_inv,
        mul_one]
    rw [hc]
    simp only [mul_assoc, Units.inv_mul_cancel_left]

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {e : ι → R}

/-- **On a spectral element** `Σ_j c_j e_j`, `rootDefect r = Σ_j (∏ᵢ (c_j − rᵢ)) e_j`. -/
theorem rootDefect_spectral (he1 : ∑ j, e j = 1)
    (hee : ∀ i j, e i * e j = if i = j then e j else 0) (c : ι → K) {d : ℕ} (r : Fin d → K) :
    rootDefect r (∑ j, c j • e j) = ∑ j, (∏ i, (c j - r i)) • e j := by
  induction d with
  | zero => simp [rootDefect_zero, he1]
  | succ d ih =>
    rw [rootDefect_succ, ih]
    have hx : (∑ j, c j • e j) - algebraMap K R (r 0) = ∑ j, (c j - r 0) • e j := by
      rw [Algebra.algebraMap_eq_smul_one, ← he1, Finset.smul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => (sub_smul _ _ _).symm
    rw [hx, Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum, Finset.sum_eq_single j]
    · rw [smul_mul_smul_comm, hee, if_pos rfl, Fin.prod_univ_succ]
      rfl
    · intro b _ hb
      rw [smul_mul_smul_comm, hee, if_neg (Ne.symm hb), smul_zero]
    · intro h; exact absurd (Finset.mem_univ j) h

/-- A spectral element is a root of `rootDefect r` when each of its eigenvalues is some `rᵢ`. -/
theorem rootDefect_spectral_eq_zero (he1 : ∑ j, e j = 1)
    (hee : ∀ i j, e i * e j = if i = j then e j else 0) (c : ι → K) {d : ℕ} (r : Fin d → K)
    (hc : ∀ j, ∃ i, r i = c j) : rootDefect r (∑ j, c j • e j) = 0 := by
  rw [rootDefect_spectral he1 hee]
  refine Finset.sum_eq_zero fun j _ => ?_
  obtain ⟨i, hi⟩ := hc j
  rw [Finset.prod_eq_zero (Finset.mem_univ i) (by rw [hi, sub_self]), zero_smul]

end QOU.KohnoBCD.RootDefect
