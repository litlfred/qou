import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Backing for `prop:markov-trace-ratio-exact`

Write `s = q^{1/2}`. The Jones value of a closure of `β ∈ B_n` is
`J = C(n, s) · f^{−w(β)} · tr_M(β)` with `C(n, s) = (−s − s⁻¹)^{n−1}` and the
framing base `f = −s⁻³ = −q^{−3/2}`.

Stated over a commutative ring `R` with `s : Rˣ` a unit (so `f^{−w}` makes sense for every
`w : ℤ`); quotients are written with `Ring.inverse`.

1. With no further hypothesis, `J₁ · tr₂ = f^{w₂ − w₁} · tr₁ · J₂` (the ratio identity with
   its denominators cleared). If `s² + 1` (so `C`) and `tr_M(β₂)` are units, then `J₂` is a
   unit and `J₁ / J₂ = f^{w₂ − w₁} · tr_M(β₁)/tr_M(β₂)`, and `J₁/J₂ = tr₁/tr₂` when the
   writhes agree. (Over a field, `q > 0` gives `s > 0`, hence both side conditions.)
2. Rescaling the trace by a unit `c`: Gram entries and costs are multiplied by `c`, so their
   ratios are unchanged; and over an ordered commutative ring with `c > 0`, a point minimises
   `t · x` over any feasible set iff it minimises `(c t) · x`, and `y` is dual-feasible
   (`Aᵀ y ≤ t`) iff `c y` is dual-feasible for `c t`.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/markov-trace-ratio-exact.md
-/

namespace QOU.MassTheory.Backing.MarkovTraceRatioExact

open Finset

section Jones

variable {R : Type*} [CommRing R]

/-- The framing base `f = −s⁻³`, a unit. -/
def frame (s : Rˣ) : Rˣ := -(s⁻¹ ^ 3)

/-- `J = (−s − s⁻¹)^{n−1} · f^{−w} · tr`, with `f = −s⁻³`. -/
def jonesValue (s : Rˣ) (n : ℕ) (w : ℤ) (tr : R) : R :=
  (-(s : R) - ↑s⁻¹) ^ (n - 1) * ↑(frame s ^ (-w)) * tr

theorem strandFactor_isUnit (s : Rˣ) (n : ℕ) (hs1 : IsUnit ((s : R) ^ 2 + 1)) :
    IsUnit ((-(s : R) - ↑s⁻¹) ^ (n - 1)) := by
  have e : -(s : R) - ↑s⁻¹ = -((s : R) ^ 2 + 1) * ↑s⁻¹ := by
    linear_combination (s : R) * s.mul_inv
  rw [e]
  exact (hs1.neg.mul s⁻¹.isUnit).pow _

/-- The ratio identity with denominators cleared: `J₁ · tr₂ = f^{w₂ − w₁} · tr₁ · J₂`. -/
theorem jones_ratio_cleared (s : Rˣ) (n : ℕ) (w₁ w₂ : ℤ) (t₁ t₂ : R) :
    jonesValue s n w₁ t₁ * t₂ = ↑(frame s ^ (w₂ - w₁)) * t₁ * jonesValue s n w₂ t₂ := by
  unfold jonesValue
  have e : (↑(frame s ^ (w₂ - w₁)) : R) * ↑(frame s ^ (-w₂)) = ↑(frame s ^ (-w₁)) := by
    rw [← Units.val_mul, ← zpow_add]; congr 2; ring
  linear_combination (-((-(s : R) - ↑s⁻¹) ^ (n - 1) * t₁ * t₂)) * e

/-- **`prop:markov-trace-ratio-exact`, Jones part.** -/
theorem jones_ratio (s : Rˣ) (n : ℕ) (w₁ w₂ : ℤ) (t₁ t₂ : R)
    (hs1 : IsUnit ((s : R) ^ 2 + 1)) (ht₂ : IsUnit t₂) :
    IsUnit (jonesValue s n w₂ t₂) ∧
    jonesValue s n w₁ t₁ * Ring.inverse (jonesValue s n w₂ t₂)
      = ↑(frame s ^ (w₂ - w₁)) * (t₁ * Ring.inverse t₂) ∧
    (w₁ = w₂ → jonesValue s n w₁ t₁ * Ring.inverse (jonesValue s n w₂ t₂)
      = t₁ * Ring.inverse t₂) := by
  have hJ2 : IsUnit (jonesValue s n w₂ t₂) :=
    ((strandFactor_isUnit s n hs1).mul (Units.isUnit _)).mul ht₂
  have a := Ring.mul_inverse_cancel _ ht₂
  have b := Ring.mul_inverse_cancel _ hJ2
  have clear := jones_ratio_cleared s n w₁ w₂ t₁ t₂
  have hratio : jonesValue s n w₁ t₁ * Ring.inverse (jonesValue s n w₂ t₂)
      = ↑(frame s ^ (w₂ - w₁)) * (t₁ * Ring.inverse t₂) := by
    linear_combination (-(jonesValue s n w₁ t₁ * Ring.inverse (jonesValue s n w₂ t₂))) * a
      + (Ring.inverse (jonesValue s n w₂ t₂) * Ring.inverse t₂) * clear
      + ((↑(frame s ^ (w₂ - w₁)) : R) * t₁ * Ring.inverse t₂) * b
  refine ⟨hJ2, hratio, fun h => ?_⟩
  rw [hratio, h, sub_self, zpow_zero, Units.val_one, one_mul]

end Jones

section Scaling

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {ι κ : Type*} [Fintype ι] [Fintype κ]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- Ratios of Gram entries / costs are unchanged by a global rescaling by a unit `c`. -/
theorem ratio_scale_invariant (c a b : R) (hc : IsUnit c) :
    (c * a) * Ring.inverse (c * b) = a * Ring.inverse b := by
  rw [Ring.mul_inverse_rev]
  linear_combination (a * Ring.inverse b) * Ring.mul_inverse_cancel _ hc

/-- A point minimises `t · x` over `F` iff it minimises `(c t) · x`, for `c > 0`. -/
theorem argmin_scale_invariant (c : R) (hc : 0 < c) (t : ι → R) (F : Set (ι → R))
    (xs : ι → R) :
    (∀ x ∈ F, ∑ i, t i * xs i ≤ ∑ i, t i * x i) ↔
      (∀ x ∈ F, ∑ i, (c * t i) * xs i ≤ ∑ i, (c * t i) * x i) := by
  simp only [mul_assoc, ← Finset.mul_sum]
  exact forall₂_congr fun x _ => (mul_le_mul_iff_of_pos_left hc).symm

omit [Fintype ι] in
/-- `y` is dual feasible for `(A, t)` iff `c y` is dual feasible for `(A, c t)`. -/
theorem dual_feasible_scale (c : R) (hc : 0 < c) (A : κ → ι → R) (t : ι → R)
    (y : κ → R) :
    (∀ j, ∑ i, A i j * y i ≤ t j) ↔ (∀ j, ∑ i, A i j * (c * y i) ≤ c * t j) := by
  refine forall_congr' fun j => ?_
  have : ∑ i, A i j * (c * y i) = c * ∑ i, A i j * y i := by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
  rw [this, mul_le_mul_iff_of_pos_left hc]

/-- **`prop:markov-trace-ratio-exact`, bundled.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/markov-trace-ratio-exact.md
theorem markov_trace_ratio_exact (s : Rˣ) (n : ℕ) (w₁ w₂ : ℤ) (t₁ t₂ : R)
    (hs1 : IsUnit ((s : R) ^ 2 + 1)) (ht₂ : IsUnit t₂) (c : R) (hc : 0 < c) (hcu : IsUnit c)
    (G : ι → ι → R) (t : ι → R) (A : κ → ι → R) (F : Set (ι → R)) (xs : ι → R)
    (y : κ → R) :
    jonesValue s n w₁ t₁ * t₂ = ↑(frame s ^ (w₂ - w₁)) * t₁ * jonesValue s n w₂ t₂ ∧
    jonesValue s n w₁ t₁ * Ring.inverse (jonesValue s n w₂ t₂)
      = ↑(frame s ^ (w₂ - w₁)) * (t₁ * Ring.inverse t₂) ∧
    (w₁ = w₂ → jonesValue s n w₁ t₁ * Ring.inverse (jonesValue s n w₂ t₂)
      = t₁ * Ring.inverse t₂) ∧
    (∀ i j k l, (c * G i j) * Ring.inverse (c * G k l) = G i j * Ring.inverse (G k l)) ∧
    (∀ i j, (c * t i) * Ring.inverse (c * t j) = t i * Ring.inverse (t j)) ∧
    ((∀ x ∈ F, ∑ i, t i * xs i ≤ ∑ i, t i * x i) ↔
      (∀ x ∈ F, ∑ i, (c * t i) * xs i ≤ ∑ i, (c * t i) * x i)) ∧
    ((∀ j, ∑ i, A i j * y i ≤ t j) ↔ (∀ j, ∑ i, A i j * (c * y i) ≤ c * t j)) := by
  obtain ⟨-, h1, h2⟩ := jones_ratio s n w₁ w₂ t₁ t₂ hs1 ht₂
  exact ⟨jones_ratio_cleared s n w₁ w₂ t₁ t₂, h1, h2,
    fun _ _ _ _ => ratio_scale_invariant c _ _ hcu,
    fun _ _ => ratio_scale_invariant c _ _ hcu,
    argmin_scale_invariant c hc t F xs, dual_feasible_scale c hc A t y⟩

end Scaling

end QOU.MassTheory.Backing.MarkovTraceRatioExact
