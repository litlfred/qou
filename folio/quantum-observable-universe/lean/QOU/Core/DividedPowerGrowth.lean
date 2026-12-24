import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# QOU.Core.DividedPowerGrowth — growth classes of divided-power coefficients

Owner, 2026-12-04 (Carl, thread "Build transcendental naming bridges", 21:04Z:
"what does it say about the coefs?"; 21:31Z: "state coeff growth bounds on the
divided power formulation ... keep it all categorical").

A function in divided-power form is `f = Σ aₙ x^[n]` (Hurwitz series): the product
is the binomial convolution `(a ⋆ b)ₙ = Σ C(n,i) aᵢ bₙ₋ᵢ`, with no factorial
inverted. Its analytic type is read off the coefficients alone:

* **exponential type `≤ τ`** (`ExpTypeLE τ a`): `|aₙ| ≤ C τⁿ`. Classically, the
  entire functions of exponential type `≤ τ` (the class of Carlson's theorem).
* **Gevrey order `≤ 1` with radius `≥ 1/τ`** (`GevreyLE τ a`): `|aₙ| ≤ C τⁿ n!`
  (the factorial written as a product, not inverted). Holomorphic on a disc only.
* **q-Gevrey** (`QGevreyLE q τ a`): `|aₙ| ≤ C τⁿ q^{−n(n−1)/2}`, the q-scale.

The bound `τ` is a grading by the additive quantale `([0,∞), +)`: the Hurwitz
product adds exponential types (`ExpTypeLE.mul`, the binomial theorem), sums keep
the larger one (`ExpTypeLE.add`). So the growth classes are graded subobjects of
the divided-power ring, and "classical vs q" is a choice of scale for the
grading.

Human statement of `ExpTypeLE.mul`: *if `|aₙ| ≤ C τⁿ` and `|bₙ| ≤ D σⁿ`, then the
binomial convolution satisfies `|(a ⋆ b)ₙ| ≤ C D (τ + σ)ⁿ`.*

All over `ℚ`; no `ℝ`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.DividedPowerGrowth

open Finset

/-- The divided-power (Hurwitz) product: binomial convolution. -/
def hurwitzMul (a b : ℕ → ℚ) (n : ℕ) : ℚ :=
  ∑ i ∈ range (n + 1), (n.choose i : ℚ) * a i * b (n - i)

/-- Exponential type `≤ τ`: `|aₙ| ≤ C τⁿ`. -/
def ExpTypeLE (τ : ℚ) (a : ℕ → ℚ) : Prop := ∃ C : ℚ, 0 ≤ C ∧ ∀ n, |a n| ≤ C * τ ^ n

/-- Gevrey-1 with radius `≥ 1/τ`: `|aₙ| ≤ C τⁿ n!`. -/
def GevreyLE (τ : ℚ) (a : ℕ → ℚ) : Prop :=
  ∃ C : ℚ, 0 ≤ C ∧ ∀ n, |a n| ≤ C * τ ^ n * n.factorial

/-- q-Gevrey: `|aₙ| q^{n(n−1)/2} ≤ C τⁿ`. -/
def QGevreyLE (q τ : ℚ) (a : ℕ → ℚ) : Prop :=
  ∃ C : ℚ, 0 ≤ C ∧ ∀ n, |a n| * q ^ (n * (n - 1) / 2) ≤ C * τ ^ n

/-- Exponential type implies Gevrey-1 (entire functions are holomorphic on every disc). -/
theorem ExpTypeLE.gevreyLE {τ : ℚ} {a : ℕ → ℚ} (h : ExpTypeLE τ a) (hτ : 0 ≤ τ) :
    GevreyLE τ a := by
  obtain ⟨C, hC, hb⟩ := h
  refine ⟨C, hC, fun n => (hb n).trans ?_⟩
  have h1 : (1 : ℚ) ≤ n.factorial := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr (Nat.factorial_ne_zero n)
  have h2 : 0 ≤ C * τ ^ n := mul_nonneg hC (pow_nonneg hτ n)
  nlinarith

/-- Sums keep the larger exponential type. -/
theorem ExpTypeLE.add {τ : ℚ} {a b : ℕ → ℚ} (ha : ExpTypeLE τ a) (hb : ExpTypeLE τ b) :
    ExpTypeLE τ (fun n => a n + b n) := by
  obtain ⟨C, hC, h1⟩ := ha
  obtain ⟨D, hD, h2⟩ := hb
  exact ⟨C + D, by positivity, fun n => (abs_add_le _ _).trans (by
    have := h1 n; have := h2 n; nlinarith)⟩

/-- Exponential type is monotone in `τ`. -/
theorem ExpTypeLE.mono {τ σ : ℚ} {a : ℕ → ℚ} (h : ExpTypeLE τ a) (h0 : 0 ≤ τ) (hle : τ ≤ σ) :
    ExpTypeLE σ a := by
  obtain ⟨C, hC, hb⟩ := h
  exact ⟨C, hC, fun n => (hb n).trans
    (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h0 hle n) hC)⟩

/-- **The Hurwitz product adds exponential types** (binomial theorem). -/
theorem ExpTypeLE.mul {τ σ : ℚ} {a b : ℕ → ℚ} (hτ : 0 ≤ τ)
    (ha : ExpTypeLE τ a) (hb : ExpTypeLE σ b) : ExpTypeLE (τ + σ) (hurwitzMul a b) := by
  obtain ⟨C, hC, h1⟩ := ha
  obtain ⟨D, hD, h2⟩ := hb
  refine ⟨C * D, mul_nonneg hC hD, fun n => ?_⟩
  unfold hurwitzMul
  calc |∑ i ∈ range (n + 1), (n.choose i : ℚ) * a i * b (n - i)|
      ≤ ∑ i ∈ range (n + 1), |(n.choose i : ℚ) * a i * b (n - i)| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ range (n + 1), (n.choose i : ℚ) * (C * τ ^ i) * (D * σ ^ (n - i)) := by
        refine Finset.sum_le_sum fun i _ => ?_
        rw [abs_mul, abs_mul, Nat.abs_cast]
        have hc : (0 : ℚ) ≤ n.choose i := Nat.cast_nonneg _
        have := h1 i
        have := h2 (n - i)
        gcongr
    _ = C * D * ∑ i ∈ range (n + 1), τ ^ i * σ ^ (n - i) * (n.choose i : ℚ) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ => ?_
        ring
    _ = C * D * (τ + σ) ^ n := by rw [add_pow]

end QOU.Core.DividedPowerGrowth
