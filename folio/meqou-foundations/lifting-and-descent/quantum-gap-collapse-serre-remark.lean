import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# QOU.AlgebraicSubstrate.bring_canonical_ring_hilbert_function

Numerical shadow of the classical target of the quantum gap collapse:
the canonical ring `R = ⊕_{k ≥ 0} H⁰(B_cl, ω^{⊗k})` of Bring's curve.

Bring's curve is a smooth non-hyperelliptic curve of genus 4, so its
canonical model is the complete intersection of a quadric and a cubic
in `P³` (Edge 1978; Hartshorne IV.5.2.2), and `R = S / (Q, F)` with
`S = k[x₀, x₁, x₂, x₃]`, `deg Q = 2`, `deg F = 3`. The Koszul resolution

  `0 → S(-5) → S(-2) ⊕ S(-3) → S → R → 0`

(exact because `Q, F` is a regular sequence; cited) gives the Hilbert
function of `R` as an alternating sum of four shifted Hilbert functions
of `S`. This file checks that count, ring-first over `ℤ`:

* `bring_canonical_ring_hilbert_function`: `dim R_k = 6k − 3` for `k ≥ 2`,
  which is `(2k − 1)(g − 1)` at `g = 4`, the Riemann–Roch value of
  `h⁰(ω^{⊗k})` (`bring_canonical_ring_riemann_roch`);
* `dim R_0 = 1`, `dim R_1 = 4 = g`;
* the `h`-vector identity `(1 − t²)(1 − t³) = (1 − t)² (1 + 2t + 2t² + t³)`:
  the numerator `1 + 2t + 2t² + t³` is palindromic of degree 3, and the
  `a`-invariant `2 + 3 − 4 = 1` is the shift in `ω_R ≅ R(1)`.

Not checked here: the exactness of the Koszul complex and the
identification of the canonical model (cited), and the descent of the
dualising complex `ω^•_{A_q}` at `q = 1` (pending).

LaTeX label: `rem:quantum-gap-collapse-serre-duality`
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate

/-- `6 · C(n+3, 3) = (n+1)(n+2)(n+3)`: the number of degree-`n` monomials
    in four variables, without division. -/
theorem six_mul_choose_add_three (n : ℕ) :
    6 * (n + 3).choose 3 = (n + 1) * (n + 2) * (n + 3) := by
  have h := Nat.choose_mul_factorial_mul_factorial (show 3 ≤ n + 3 by omega)
  simp only [Nat.add_sub_cancel] at h
  have hf : (n + 3).factorial = (n + 3) * (n + 2) * (n + 1) * n.factorial := by
    simp [Nat.factorial_succ]; ring
  rw [hf] at h
  have h6 : (3 : ℕ).factorial = 6 := rfl
  rw [h6] at h
  have hpos : 0 < n.factorial := Nat.factorial_pos n
  have : (n + 3).choose 3 * 6 = (n + 3) * (n + 2) * (n + 1) := by
    apply Nat.eq_of_mul_eq_mul_right hpos
    linarith [h]
  linarith [this]

/-- Hilbert function of `S = k[x₀, x₁, x₂, x₃]`: `dim S_m = C(m+3, 3)` for
    `m ≥ 0`, and `0` for `m < 0`. -/
def hilbP3 (m : ℤ) : ℤ := if m < 0 then 0 else ((m.toNat + 3).choose 3 : ℤ)

/-- For `m ≥ -3`, `6 · dim S_m = (m+1)(m+2)(m+3)`; the cubic vanishes at
    `m = -1, -2, -3`, where `S_m = 0`. -/
theorem six_mul_hilbP3 (m : ℤ) (hm : -3 ≤ m) :
    6 * hilbP3 m = (m + 1) * (m + 2) * (m + 3) := by
  unfold hilbP3
  split_ifs with h
  · have : m = -1 ∨ m = -2 ∨ m = -3 := by omega
    rcases this with rfl | rfl | rfl <;> norm_num
  · have hm0 : (m.toNat : ℤ) = m := Int.toNat_of_nonneg (by omega)
    have h' : ((6 * (m.toNat + 3).choose 3 : ℕ) : ℤ) =
        (((m.toNat + 1) * (m.toNat + 2) * (m.toNat + 3) : ℕ) : ℤ) := by
      rw [six_mul_choose_add_three]
    push_cast at h'
    rw [hm0] at h'
    exact h'

/-- Hilbert function of a `(2,3)` complete intersection `R = S/(Q, F)` in `P³`,
    read off the Koszul resolution `0 → S(-5) → S(-2) ⊕ S(-3) → S → R → 0`. -/
def hilbCI23 (k : ℤ) : ℤ := hilbP3 k - hilbP3 (k - 2) - hilbP3 (k - 3) + hilbP3 (k - 5)

/-- **Hilbert function of the canonical ring of Bring's curve.** For `k ≥ 2`,
    `dim R_k = 6k − 3`. -/
theorem bring_canonical_ring_hilbert_function (k : ℤ) (hk : 2 ≤ k) :
    hilbCI23 k = 6 * k - 3 := by
  have h0 := six_mul_hilbP3 k (by omega)
  have h2 := six_mul_hilbP3 (k - 2) (by omega)
  have h3 := six_mul_hilbP3 (k - 3) (by omega)
  have h5 := six_mul_hilbP3 (k - 5) (by omega)
  unfold hilbCI23
  nlinarith [h0, h2, h3, h5]

/-- `dim R_0 = 1`. -/
theorem bring_canonical_ring_dim_zero : hilbCI23 0 = 1 := by decide

/-- `dim R_1 = 4`, the genus: `R_1 = H⁰(B_cl, ω)`. -/
theorem bring_canonical_ring_dim_one : hilbCI23 1 = 4 := by decide

/-- The count agrees with Riemann–Roch, `h⁰(ω^{⊗k}) = (2k − 1)(g − 1)` for
    `k ≥ 2`, at genus `g = 4`. -/
theorem bring_canonical_ring_riemann_roch (k : ℤ) (hk : 2 ≤ k) :
    hilbCI23 k = (2 * k - 1) * ((4 : ℤ) - 1) := by
  rw [bring_canonical_ring_hilbert_function k hk]; ring

open Polynomial in
/-- `h`-vector of the `(2,3)` complete intersection: the Hilbert series
    `(1 − t²)(1 − t³)/(1 − t)⁴` has numerator `1 + 2t + 2t² + t³` over
    `(1 − t)²`, palindromic of degree 3 (Gorenstein symmetry). -/
theorem bring_canonical_ring_h_vector :
    ((1 : ℤ[X]) - X ^ 2) * (1 - X ^ 3) = (1 - X) ^ 2 * (1 + 2 * X + 2 * X ^ 2 + X ^ 3) := by
  ring

end QOU.AlgebraicSubstrate
