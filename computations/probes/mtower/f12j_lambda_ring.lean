/-
F12j: finite forms of the λ-ring / formal-group statements (owner, #10604: "formalize first").

* `oplus_additive`   If E(s) = E(a)·E(c) with E > 0 (the formal-group sum s = a ⊕_f c, F13), then
                     f(s) = f(a) + f(c) for f = h·log ∘ E. So ⊕_f-assembly carries no interaction.
* `adams_trunc`      (q^k − q^{−k}) · Σ_{m<n} (q^{−k})^{2m+1} = 1 − (q^{−k})^{2n}: the truncated
                     Adams image ψ^k(ch M(−1)), whose n → ∞ limit (|q| > 1) is 1/(q^k − q^{−k}) = 1/(h[k]).
* `colour_pe_trunc`  With [0] = 0, [1] = 1, [n+2] = δ[n+1] − [n] (δ = q + q⁻¹):
                     (1 − δt + t²)·Σ_{k<n} [k+1] t^k = 1 − [n+1] t^n + [n] t^{n+1}. This is the finite
                     form of Σ_k [k+1] t^k = PE[(q + q⁻¹)t] = 1/(1 − δt + t²).
All sorry-free.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace F12jLambda

open Finset

theorem oplus_additive (E : ℝ → ℝ) (h a c s : ℝ) (hEa : 0 < E a) (hEc : 0 < E c)
    (hs : E s = E a * E c) :
    h * Real.log (E s) = h * Real.log (E a) + h * Real.log (E c) := by
  rw [hs, Real.log_mul hEa.ne' hEc.ne']; ring

theorem adams_trunc {R : Type*} [Field R] (q : R) (hq : q ≠ 0) (k n : ℕ) :
    (q ^ k - (q ^ k)⁻¹) * ∑ m ∈ range n, ((q ^ k)⁻¹) ^ (2 * m + 1) = 1 - ((q ^ k)⁻¹) ^ (2 * n) := by
  have hk : q ^ k ≠ 0 := pow_ne_zero _ hq
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    have hQa : q ^ k * (q ^ k)⁻¹ = 1 := mul_inv_cancel₀ hk
    have : (q ^ k - (q ^ k)⁻¹) * ((q ^ k)⁻¹) ^ (2 * n + 1)
        = ((q ^ k)⁻¹) ^ (2 * n) - ((q ^ k)⁻¹) ^ (2 * (n + 1)) := by
      rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, pow_succ, pow_succ, pow_succ]
      linear_combination ((q ^ k)⁻¹) ^ (2 * n) * hQa
    rw [this]; ring

/-- Chebyshev q-integers `[n]` with `[n+2] = δ[n+1] − [n]`. -/
def qi {R : Type*} [CommRing R] (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qi δ (n + 1) - qi δ n

theorem colour_pe_trunc {R : Type*} [CommRing R] (δ t : R) (n : ℕ) :
    (1 - δ * t + t ^ 2) * ∑ k ∈ range n, qi δ (k + 1) * t ^ k
      = 1 - qi δ (n + 1) * t ^ n + qi δ n * t ^ (n + 1) := by
  induction n with
  | zero => simp [qi]
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    have h2 : qi δ (n + 2) = δ * qi δ (n + 1) - qi δ n := rfl
    rw [show n + 1 + 1 = n + 2 by ring, h2]
    ring

end F12jLambda
