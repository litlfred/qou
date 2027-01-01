import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring

/-!
# Pole order of a positive word: a lattice bound

Generic statement behind the pole-order bound for positive braid words in the Hecke algebra.

Let `R` be a subring of a commutative ring `K` (for the Hecke application: `R = ℚ[q]_(q)`, the
rational functions without a pole at `q = 0`, inside `K = ℚ(q)`), and let `q ∈ K`. Suppose each of
the endomorphisms `f_1, …, f_ℓ` of a free `K`-module of rank `d` has, in some basis, an array `A_i`
with `q · A_i` having all entries in `R`. Then `q^ℓ · (A_1 ⋯ A_ℓ)` has all entries in `R`, so the
trace of the product times `q^ℓ` lies in `R` (`trace_scaled_prod_mem`).

The one-dimensional array `s` with `s · q = -1` (the sign character of a generator, `-q⁻¹`) shows
the bound is attained: `q^ℓ s^ℓ = (-1)^ℓ ∈ R` while `q^(ℓ-1) s^ℓ ∉ R` whenever the inverse of `q` is
not in `R` (`sign_scaled_pow_mem`, `sign_scaled_pow_not_mem`).

The Hecke instance (the lattice `L ∩ S_λ` in a Specht submodule of the regular representation,
preserved by `q · T_i`) is argued on paper in the block that cites this file; here arrays are plain
functions `Fin d → Fin d → K`, so the file needs only a commutative ring.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.PositiveWordPoleOrder

variable {K : Type*} [CommRing K]

/-- Product of two `d × d` arrays. -/
def amul {d : ℕ} (A B : Fin d → Fin d → K) : Fin d → Fin d → K :=
  fun i j => ∑ k, A i k * B k j

/-- The identity array. -/
def aone {d : ℕ} : Fin d → Fin d → K := fun i j => if i = j then 1 else 0

/-- Product of a list of arrays, left to right. -/
def aprod {d : ℕ} : List (Fin d → Fin d → K) → Fin d → Fin d → K
  | [] => aone
  | A :: l => amul A (aprod l)

/-- Trace of an array. -/
def atrace {d : ℕ} (A : Fin d → Fin d → K) : K := ∑ i, A i i

/-- All entries of `A` lie in `R`. -/
def Integral (R : Subring K) {d : ℕ} (A : Fin d → Fin d → K) : Prop := ∀ i j, A i j ∈ R

/-- **Lattice bound.** If `q · A` has entries in `R` for every array `A` of the word, then
`q^ℓ` times the product has entries in `R`, where `ℓ` is the length of the word. -/
theorem integral_scaled_prod (R : Subring K) (q : K) {d : ℕ} :
    ∀ l : List (Fin d → Fin d → K), (∀ A ∈ l, Integral R (fun i j => q * A i j)) →
      Integral R (fun i j => q ^ l.length * aprod l i j)
  | [], _ => by
      intro i j
      simp only [List.length_nil, pow_zero, one_mul, aprod, aone]
      split_ifs
      · exact R.one_mem
      · exact R.zero_mem
  | A :: l, h => by
      intro i j
      have hA : Integral R (fun i j => q * A i j) := h A List.mem_cons_self
      have hl := integral_scaled_prod R q l (fun B hB => h B (List.mem_cons_of_mem A hB))
      have heq : q ^ (A :: l).length * aprod (A :: l) i j
          = ∑ k, (q * A i k) * (q ^ l.length * aprod l k j) := by
        simp only [List.length_cons, aprod, amul, Finset.mul_sum, pow_succ]
        refine Finset.sum_congr rfl fun k _ => ?_
        ring
      show q ^ (A :: l).length * aprod (A :: l) i j ∈ R
      rw [heq]
      exact R.sum_mem fun k _ => R.mul_mem (hA i k) (hl k j)

/-- **Trace bound.** Under the same hypothesis, `q^ℓ` times the trace of the product lies in `R`:
the trace has at most the pole of `q^(-ℓ)`. -/
theorem trace_scaled_prod_mem (R : Subring K) (q : K) {d : ℕ} (l : List (Fin d → Fin d → K))
    (h : ∀ A ∈ l, Integral R (fun i j => q * A i j)) :
    q ^ l.length * atrace (aprod l) ∈ R := by
  have hint := integral_scaled_prod R q l h
  unfold atrace
  rw [Finset.mul_sum]
  exact R.sum_mem fun i _ => hint i i

/-- The sign value `s` (with `s · q = -1`) meets the hypothesis: `q · s = -1 ∈ R`, and
`q^ℓ s^ℓ = (-1)^ℓ ∈ R`. -/
theorem sign_scaled_pow_mem (R : Subring K) (q s : K) (hs : s * q = -1) (ℓ : ℕ) :
    q ^ ℓ * s ^ ℓ ∈ R := by
  have : q ^ ℓ * s ^ ℓ = (-1) ^ ℓ := by rw [← mul_pow, mul_comm, hs]
  rw [this]
  exact R.pow_mem (R.neg_mem R.one_mem) ℓ

/-- **The bound is attained.** If `u · q = 1` with `u ∉ R`, then `q^(ℓ-1) s^ℓ ∉ R` for `ℓ ≥ 1`:
the sign value has pole order exactly `ℓ`. -/
theorem sign_scaled_pow_not_mem (R : Subring K) (q s u : K) (hs : s * q = -1) (hu : u * q = 1)
    (hR : u ∉ R) (ℓ : ℕ) : q ^ ℓ * s ^ (ℓ + 1) ∉ R := by
  have hsu : s = -u := by
    calc s = s * (u * q) := by rw [hu, mul_one]
      _ = (s * q) * u := by ring
      _ = -u := by rw [hs]; ring
  have heq : q ^ ℓ * s ^ (ℓ + 1) = (-1) ^ (ℓ + 1) * u := by
    rw [pow_succ, ← mul_assoc, ← mul_pow, mul_comm q s, hs, hsu]
    ring
  rw [heq]
  intro hmem
  apply hR
  have h1 : ((-1 : K) ^ (ℓ + 1)) * ((-1) ^ (ℓ + 1) * u) = u := by
    rw [← mul_assoc, ← mul_pow]; norm_num
  rw [← h1]
  exact R.mul_mem (R.pow_mem (R.neg_mem R.one_mem) _) hmem

end QOU.BraidsAndKnots.PositiveWordPoleOrder
