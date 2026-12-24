import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.GroupWithZero.Commute
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Backing for `prop:markov-trace-ratio-exact`

Write `s = q^{1/2}`. The value attached to a braid `β ∈ B_n` is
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
3. In the operator-selection program the constraint matrix is the Gram matrix itself, so it is
   rescaled together with the cost: `(y₀, y, w)` is dual-optimal for `(G, t)` iff
   `(c y₀, y, c w)` is dual-optimal for `(c G, c t)`.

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

/-- Dual feasibility in the operator-selection program with data `(G, t)`:
`y, w ≥ 0` and `y₀ + ∑ᵢ Gᵢⱼ yᵢ + wⱼ = tⱼ` for every `j`. -/
def DualFeasible (G : ι → ι → R) (t : ι → R) (y₀ : R) (y w : ι → R) : Prop :=
  (∀ i, 0 ≤ y i) ∧ (∀ i, 0 ≤ w i) ∧ ∀ j, y₀ + ∑ i, G i j * y i + w j = t j

/-- A dual-feasible point whose value `n y₀ - M ∑ w` is at least that of every other. -/
def DualOptimal (n M : R) (G : ι → ι → R) (t : ι → R) (y₀ : R) (y w : ι → R) : Prop :=
  DualFeasible G t y₀ y w ∧ ∀ y₀' y' w', DualFeasible G t y₀' y' w' →
    n * y₀' - M * ∑ i, w' i ≤ n * y₀ - M * ∑ i, w i

/-- The positivity constraints `G x ≥ 0` do not see a positive factor. -/
theorem positivity_scale_invariant (c : R) (hc : 0 < c) (G : ι → ι → R) (x : ι → R) :
    (∀ i, 0 ≤ ∑ j, G i j * x j) ↔ (∀ i, 0 ≤ ∑ j, (c * G i j) * x j) := by
  simp only [mul_assoc, ← Finset.mul_sum]
  exact forall_congr' fun i => (mul_nonneg_iff_of_pos_left hc).symm

theorem dualFeasible_scale (c : R) (hc : 0 < c) (G : ι → ι → R) (t : ι → R)
    (y₀ : R) (y w : ι → R) :
    DualFeasible G t y₀ y w ↔
      DualFeasible (fun i j => c * G i j) (fun j => c * t j) (c * y₀) y (fun i => c * w i) := by
  unfold DualFeasible
  refine and_congr_right fun _ => and_congr
    (forall_congr' fun i => (mul_nonneg_iff_of_pos_left hc).symm)
    (forall_congr' fun j => ?_)
  have e : c * y₀ + ∑ i, c * G i j * y i + c * w j = c * (y₀ + ∑ i, G i j * y i + w j) := by
    simp only [mul_assoc, ← Finset.mul_sum]; ring
  rw [e]
  exact ⟨fun h => by rw [h], fun h => mul_left_cancel₀ hc.ne' h⟩

/-- Dual optima correspond under `(y₀, y, w) ↦ (c y₀, y, c w)`, for a unit `c > 0`. -/
theorem dualOptimal_scale (c : R) (hc : 0 < c) (hcu : IsUnit c) (n M : R) (G : ι → ι → R)
    (t : ι → R) (y₀ : R) (y w : ι → R) :
    DualOptimal n M G t y₀ y w ↔
      DualOptimal n M (fun i j => c * G i j) (fun j => c * t j) (c * y₀) y
        (fun i => c * w i) := by
  have val : ∀ (a : R) (v : ι → R), n * (c * a) - M * ∑ i, c * v i
      = c * (n * a - M * ∑ i, v i) := fun a v => by rw [← Finset.mul_sum]; ring
  unfold DualOptimal
  refine and_congr (dualFeasible_scale c hc G t y₀ y w) ⟨fun h a b v hf => ?_, fun h a b v hf => ?_⟩
  · obtain ⟨u, rfl⟩ := hcu
    have ha : a = u * (↑u⁻¹ * a) := by rw [Units.mul_inv_cancel_left]
    have hv : v = fun i => (u : R) * (↑u⁻¹ * v i) := by
      funext i; rw [Units.mul_inv_cancel_left]
    rw [ha, hv] at hf ⊢
    rw [val, val]
    exact mul_le_mul_of_nonneg_left
      (h _ _ _ ((dualFeasible_scale (u : R) hc G t _ b _).2 hf)) hc.le
  · have := h _ _ _ ((dualFeasible_scale c hc G t a b v).1 hf)
    rw [val, val] at this
    exact le_of_mul_le_mul_left this hc

/-- **`prop:markov-trace-ratio-exact`, bundled.** -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/markov-trace-ratio-exact.md
theorem markov_trace_ratio_exact (s : Rˣ) (n : ℕ) (w₁ w₂ : ℤ) (t₁ t₂ : R)
    (hs1 : IsUnit ((s : R) ^ 2 + 1)) (ht₂ : IsUnit t₂) (c : R) (hc : 0 < c) (hcu : IsUnit c)
    (G : ι → ι → R) (t : ι → R) (F : Set (ι → R)) (xs : ι → R)
    (nt M y₀ : R) (y w : ι → R) :
    jonesValue s n w₁ t₁ * t₂ = ↑(frame s ^ (w₂ - w₁)) * t₁ * jonesValue s n w₂ t₂ ∧
    jonesValue s n w₁ t₁ * Ring.inverse (jonesValue s n w₂ t₂)
      = ↑(frame s ^ (w₂ - w₁)) * (t₁ * Ring.inverse t₂) ∧
    (w₁ = w₂ → jonesValue s n w₁ t₁ * Ring.inverse (jonesValue s n w₂ t₂)
      = t₁ * Ring.inverse t₂) ∧
    (∀ i j k l, (c * G i j) * Ring.inverse (c * G k l) = G i j * Ring.inverse (G k l)) ∧
    (∀ i j, (c * t i) * Ring.inverse (c * t j) = t i * Ring.inverse (t j)) ∧
    ((∀ x ∈ F, ∑ i, t i * xs i ≤ ∑ i, t i * x i) ↔
      (∀ x ∈ F, ∑ i, (c * t i) * xs i ≤ ∑ i, (c * t i) * x i)) ∧
    (∀ x : ι → R, (∀ i, 0 ≤ ∑ j, G i j * x j) ↔ (∀ i, 0 ≤ ∑ j, (c * G i j) * x j)) ∧
    (DualOptimal nt M G t y₀ y w ↔
      DualOptimal nt M (fun i j => c * G i j) (fun j => c * t j) (c * y₀) y
        (fun i => c * w i)) := by
  obtain ⟨-, h1, h2⟩ := jones_ratio s n w₁ w₂ t₁ t₂ hs1 ht₂
  exact ⟨jones_ratio_cleared s n w₁ w₂ t₁ t₂, h1, h2,
    fun _ _ _ _ => ratio_scale_invariant c _ _ hcu,
    fun _ _ => ratio_scale_invariant c _ _ hcu,
    argmin_scale_invariant c hc t F xs, positivity_scale_invariant c hc G,
    dualOptimal_scale c hc hcu nt M G t y₀ y w⟩

end Scaling

end QOU.MassTheory.Backing.MarkovTraceRatioExact
