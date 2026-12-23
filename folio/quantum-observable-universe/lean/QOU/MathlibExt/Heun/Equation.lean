import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Tactic.LinearCombination

/-!
# Heun's equation for power series over a commutative ring

Heun's equation with singular points `0, 1, a, ∞`, cleared of denominators, is

`X(X−1)(X−a) F'' + (γ(X−1)(X−a) + δX(X−a) + εX(X−1)) F' + (αβX − q) F = 0`, with
`ε = α + β + 1 − γ − δ`.

`IsHeun a q α β γ δ F` says that the power series `F` satisfies it, over any commutative ring.

* `isHeun_iff`: the equation is a three-term recurrence for the coefficients.
* `existsUnique_isHeun`: if `a` and all `(n+1)(n+γ)` are units, there is exactly one solution with a
  given constant term; `heunSeries` is the one with constant term `1`, the Heun function
  `F(a, q; α, β, γ, δ; X)`.
* `map_heunSeries`: it is compatible with ring homomorphisms.
-/

namespace Heun

open PowerSeries

variable {R : Type*} [CommRing R]

/-- Heun's equation `F(a, q; α, β, γ, δ)` for a power series. -/
def IsHeun (a q α β γ δ : R) (F : R⟦X⟧) : Prop :=
  X * (X - 1) * (X - C a) * d⁄dX R (d⁄dX R F)
    + (C γ * (X - 1) * (X - C a) + C δ * X * (X - C a) + C (α + β + 1 - γ - δ) * X * (X - 1)) * d⁄dX R F
    + (C (α * β) * X - C q) * F = 0

/-- The middle coefficient of Heun's recurrence. -/
def mid (a q α β γ δ x : R) : R := ((1 + a) * (x - 1) + γ * (1 + a) + δ * a + (α + β + 1 - γ - δ)) * x + q

/-- Coefficients of the expanded equation. -/
theorem coeff_expanded (r₁ r₂ r₃ r₄ r₅ r₆ r₇ : R) (F : R⟦X⟧) (n : ℕ) :
    coeff n (X * (X * (X * d⁄dX R (d⁄dX R F))) - C r₁ * (X * (X * d⁄dX R (d⁄dX R F))) + C r₂ * (X * d⁄dX R (d⁄dX R F))
        + C r₃ * (X * (X * d⁄dX R F)) - C r₄ * (X * d⁄dX R F) + C r₅ * d⁄dX R F + C r₆ * (X * F) - C r₇ * F)
      = match n with
        | 0 => r₅ * coeff 1 F - r₇ * coeff 0 F
        | n + 1 => (n * (n - 1) + r₃ * n + r₆) * coeff n F - (r₁ * n + r₄) * (n + 1) * coeff (n + 1) F
          + (r₂ * (n + 1) + r₅) * (n + 2) * coeff (n + 2) F - r₇ * coeff (n + 1) F := by
  rcases n with _ | _ | _ | n <;>
  · simp only [map_add, map_sub, coeff_C_mul, coeff_succ_X_mul, coeff_zero_X_mul, coeff_derivative]
    push_cast; ring

theorem isHeun_iff {a q α β γ δ : R} {F : R⟦X⟧} : IsHeun a q α β γ δ F ↔
    a * γ * coeff 1 F = q * coeff 0 F ∧ ∀ n : ℕ, a * ((n + 2) * (n + 1 + γ)) * coeff (n + 2) F
      = mid a q α β γ δ (n + 1) * coeff (n + 1) F - (n + α) * (n + β) * coeff n F := by
  have key : X * (X - 1) * (X - C a) * d⁄dX R (d⁄dX R F)
      + (C γ * (X - 1) * (X - C a) + C δ * X * (X - C a) + C (α + β + 1 - γ - δ) * X * (X - 1)) * d⁄dX R F
      + (C (α * β) * X - C q) * F
      = X * (X * (X * d⁄dX R (d⁄dX R F))) - C (1 + a) * (X * (X * d⁄dX R (d⁄dX R F))) + C a * (X * d⁄dX R (d⁄dX R F))
        + C (α + β + 1) * (X * (X * d⁄dX R F)) - C (γ * (1 + a) + δ * a + (α + β + 1 - γ - δ)) * (X * d⁄dX R F)
        + C (a * γ) * d⁄dX R F + C (α * β) * (X * F) - C q * F := by
    simp only [map_add, map_sub, map_mul, map_one]; ring
  rw [IsHeun, key, PowerSeries.ext_iff]
  simp only [coeff_expanded, map_zero]
  constructor
  · intro h
    refine ⟨by linear_combination h 0, fun n => ?_⟩
    have := h (n + 1); dsimp only at this
    rw [mid]; linear_combination this
  · rintro ⟨h0, h⟩ (_ | n)
    · linear_combination h0
    · have := h n; rw [mid] at this
      dsimp only; linear_combination this

/-- The coefficients of the Heun function with constant term `1`. -/
noncomputable def heunCoeff (a q α β γ δ : R) : ℕ → R
  | 0 => 1
  | 1 => Ring.inverse (a * γ) * q
  | n + 2 => Ring.inverse (a * ((n + 2) * (n + 1 + γ)))
      * (mid a q α β γ δ (n + 1) * heunCoeff a q α β γ δ (n + 1) - (n + α) * (n + β) * heunCoeff a q α β γ δ n)

/-- **The Heun function** `F(a, q; α, β, γ, δ; X)` as a power series. -/
noncomputable def heunSeries (a q α β γ δ : R) : R⟦X⟧ := mk (heunCoeff a q α β γ δ)

section Units

variable {a q α β γ δ : R} (ha : IsUnit a) (hγ : ∀ n : ℕ, IsUnit ((n + 1) * (n + γ) : R))
include ha hγ

theorem isUnit_one : IsUnit (a * γ) := by
  have := hγ 0; simp only [Nat.cast_zero, zero_add, one_mul] at this; exact ha.mul this

theorem isUnit_two (n : ℕ) : IsUnit (a * ((n + 2) * (n + 1 + γ))) := by
  have := hγ (n + 1); push_cast at this
  rw [show (n + 2 : R) = n + 1 + 1 by ring]; exact ha.mul this

theorem isHeun_heunSeries : IsHeun a q α β γ δ (heunSeries a q α β γ δ) := by
  refine isHeun_iff.2 ⟨?_, fun n => ?_⟩ <;> simp only [heunSeries, coeff_mk]
  · rw [heunCoeff, heunCoeff, ← mul_assoc, Ring.mul_inverse_cancel _ (isUnit_one ha hγ), one_mul, mul_one]
  · rw [heunCoeff, ← mul_assoc, Ring.mul_inverse_cancel _ (isUnit_two ha hγ n), one_mul]

/-- A solution is its constant term times the Heun function. -/
theorem IsHeun.eq_smul {F : R⟦X⟧} (h : IsHeun a q α β γ δ F) : F = C (coeff 0 F) * heunSeries a q α β γ δ := by
  obtain ⟨h0, h1⟩ := isHeun_iff.1 h
  obtain ⟨g0, g1⟩ := isHeun_iff.1 (isHeun_heunSeries (q := q) (α := α) (β := β) (δ := δ) ha hγ)
  have hc : coeff 0 (heunSeries a q α β γ δ) = 1 := by simp [heunSeries, heunCoeff]
  have key (n : ℕ) : coeff n F = coeff 0 F * coeff n (heunSeries a q α β γ δ)
      ∧ coeff (n + 1) F = coeff 0 F * coeff (n + 1) (heunSeries a q α β γ δ) := by
    induction n with
    | zero =>
      refine ⟨by rw [hc, mul_one], (isUnit_one ha hγ).mul_left_cancel ?_⟩
      rw [hc] at g0; linear_combination h0 - coeff 0 F * g0
    | succ n ih =>
      refine ⟨ih.2, (isUnit_two ha hγ n).mul_left_cancel ?_⟩
      have e1 := h1 n; have e2 := g1 n
      rw [ih.1, ih.2] at e1
      linear_combination e1 - coeff 0 F * e2
  ext n; rw [coeff_C_mul]; exact (key n).1

/-- **Heun's equation has exactly one power series solution with a given constant term**, if `a` and
all `(n+1)(n+γ)` are units. -/
theorem existsUnique_isHeun (c : R) : ∃! F : R⟦X⟧, IsHeun a q α β γ δ F ∧ coeff 0 F = c := by
  have hc : coeff 0 (heunSeries a q α β γ δ) = 1 := by simp [heunSeries, heunCoeff]
  refine ⟨C c * heunSeries a q α β γ δ, ⟨?_, by rw [coeff_C_mul, hc, mul_one]⟩, fun F hF => ?_⟩
  · obtain ⟨g0, g1⟩ := isHeun_iff.1 (isHeun_heunSeries (q := q) (α := α) (β := β) (δ := δ) ha hγ)
    refine isHeun_iff.2 ⟨?_, fun n => ?_⟩ <;> simp only [coeff_C_mul]
    · linear_combination c * g0
    · linear_combination c * g1 n
  · rw [hF.1.eq_smul ha hγ, hF.2]

theorem map_heunSeries {S : Type*} [CommRing S] (φ : R →+* S) :
    PowerSeries.map φ (heunSeries a q α β γ δ) = heunSeries (φ a) (φ q) (φ α) (φ β) (φ γ) (φ δ) := by
  have ha' : IsUnit (φ a) := ha.map φ
  have hγ' (n : ℕ) : IsUnit (((n : S) + 1) * (n + φ γ)) := by simpa using (hγ n).map φ
  have h : IsHeun (φ a) (φ q) (φ α) (φ β) (φ γ) (φ δ) (PowerSeries.map φ (heunSeries a q α β γ δ)) := by
    obtain ⟨g0, g1⟩ := isHeun_iff.1 (isHeun_heunSeries (q := q) (α := α) (β := β) (δ := δ) ha hγ)
    refine isHeun_iff.2 ⟨?_, fun n => ?_⟩
    · simpa [coeff_map] using congrArg φ g0
    · simpa [coeff_map, mid, map_ofNat] using congrArg φ (g1 n)
  rw [h.eq_smul ha' hγ']
  simp [heunSeries, heunCoeff]

end Units

end Heun
