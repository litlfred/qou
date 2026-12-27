import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Dist
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Where a term linear in `|N - Z|` comes from, for any force between nucleons

Bean `qou-w1dk`, route 1. Protons fill the levels below `z`, neutrons those below `n`, two of each in a
level. The force has a strength `V S T` for each spin `S` and isospin `T` of the pair, and any shape in
space. For the levels `i`, `j` let `a i j` be the space-even part `(direct + exchange)/2` and `b i j` the
space-odd part `(direct - exchange)/2`. Then `b i i = 0`, and the energy to first order is `energy` below.

* `energy_uniform`: let `a` be `α` between different levels and `α + s` in one level, and `b` be `β`
  between different levels. On an isobar, `z = m - k`, `n = m + k`,

    `energy = const + k² (α (V01 - 3 V10) + β (3 V11 - V00)) - k (s (3 V10 + V01) - β (V00 + 3 V11))`.

  So **the linear term is made by pairs in one level only**: by their excess `s` in the even channels, and
  by their absence from the odd channels.
* `contact_waves`: a contact force between waves has `s = β = 0`, and no linear term, for every `V S T`.
* `standing_waves`: on a line, standing waves have `2 s = α`; equal even strengths give `k (k + 1)`.
* `equal_overlap`: a force of long range has `α = s = β`. `majorana_shape` is then Wigner's `T (T + 4)`.
  `shape_iff`: the shape `D (D + 4) ~ k (k + 1)` holds if and only if `V00 = V01`.
* `step_far`: if the exchange part reaches over `w` levels, then every isobar step with `z ≥ w` and
  `n - z ≥ w` has the same size: the energy is linear in `|N - Z|` once the excess is larger than `w`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.FilledLevelIsospinEnergy

open Finset

variable {R : Type*} [CommRing R]

/-- Sum of a pair strength over the levels below `x` and those below `y`. -/
def pairs (f : ℕ → ℕ → R) (x y : ℕ) : R := ∑ i ∈ range x, ∑ j ∈ range y, f i j

/-- First-order energy of filled levels, from the four channel strengths. -/
def energy (V00 V01 V10 V11 : R) (a b : ℕ → ℕ → R) (z n : ℕ) : R :=
  (3 * V10 + V01) * pairs a z n + (V00 + 3 * V11) * pairs b z n
    + V01 * (pairs a z z + pairs a n n) + 3 * V11 * (pairs b z z + pairs b n n)

/-- The value `c` between any two levels, and `c + s` in one level. -/
def uniform (c s : R) (i j : ℕ) : R := c + if i = j then s else 0

theorem pairs_uniform (c s : R) {x y : ℕ} (h : x ≤ y) :
    pairs (uniform c s) x y = x * y * c + x * s := by
  have e : ∀ i ∈ range x, ∑ j ∈ range y, uniform c s i j = y * c + s := fun i hi => by
    have hi' : i ∈ range y := mem_range.mpr ((mem_range.mp hi).trans_le h)
    simp only [uniform, sum_add_distrib, sum_ite_eq, if_pos hi', sum_const, card_range, nsmul_eq_mul]
  rw [pairs, sum_congr rfl e, sum_const, card_range, nsmul_eq_mul]
  ring

/-- **The energy of an isobar.** The linear term in `k` comes from pairs in one level. -/
theorem energy_uniform (V00 V01 V10 V11 α s β : R) (m k : ℕ) (h : k ≤ m) :
    energy V00 V01 V10 V11 (uniform α s) (uniform β (-β)) (m - k) (m + k)
      = energy V00 V01 V10 V11 (uniform α s) (uniform β (-β)) m m
        + (k : R) ^ 2 * (α * (V01 - 3 * V10) + β * (3 * V11 - V00))
        - k * (s * (3 * V10 + V01) - β * (V00 + 3 * V11)) := by
  unfold energy
  rw [pairs_uniform _ _ (by omega : m - k ≤ m + k), pairs_uniform _ _ (by omega : m - k ≤ m + k)]
  simp only [pairs_uniform _ _ le_rfl]
  push_cast [Nat.cast_sub h]
  ring

/-- **A contact force between waves gives no linear term,** whatever its strengths. -/
theorem contact_waves (V00 V01 V10 V11 α : R) (m k : ℕ) (h : k ≤ m) :
    energy V00 V01 V10 V11 (uniform α 0) (uniform 0 0) (m - k) (m + k)
      = energy V00 V01 V10 V11 (uniform α 0) (uniform 0 0) m m
        + (k : R) ^ 2 * (α * (V01 - 3 * V10)) := by
  have := energy_uniform V00 V01 V10 V11 α 0 0 m k h
  rw [neg_zero] at this
  rw [this]
  ring

/-- Standing waves on a line. There `∫ (√2 sin i x)² (√2 sin j x)²` is `1` for `i ≠ j` and `3/2` for
`i = j`, so with `c` for a half the excess is `s = c` and `α = 2 c`. For equal strengths in the two
even channels the shape is `k (k + 1)`, that is `D (D + 4)`. -/
theorem standing_waves (V c : R) (m k : ℕ) (h : k ≤ m) :
    energy 0 V V 0 (uniform (2 * c) c) (uniform 0 0) (m - k) (m + k)
      = energy 0 V V 0 (uniform (2 * c) c) (uniform 0 0) m m - 4 * c * V * (k * (k + 1)) := by
  have := energy_uniform 0 V V 0 (2 * c) c 0 m k h
  rw [neg_zero] at this
  rw [this]
  ring

/-- A force of long range: direct part `2 c` for all pairs, exchange part `2 c` in one level only. -/
theorem equal_overlap (V00 V01 V10 V11 c : R) (m k : ℕ) (h : k ≤ m) :
    energy V00 V01 V10 V11 (uniform c c) (uniform c (-c)) (m - k) (m + k)
      = energy V00 V01 V10 V11 (uniform c c) (uniform c (-c)) m m
        + c * ((k : R) ^ 2 * (V01 - 3 * V10 + 3 * V11 - V00)
          - k * (3 * V10 + V01 - V00 - 3 * V11)) := by
  rw [energy_uniform _ _ _ _ _ _ _ _ _ h]
  ring

/-- A pure space-exchange force, `V` in the even and `-V` in the odd channels, gives `k (k + 2)`. With
`T = 2 k` this is Wigner's `T (T + 4) / 4`. -/
theorem majorana_shape (V c : R) (m k : ℕ) (h : k ≤ m) :
    energy (-V) V V (-V) (uniform c c) (uniform c (-c)) (m - k) (m + k)
      = energy (-V) V V (-V) (uniform c c) (uniform c (-c)) m m - 4 * c * V * (k * (k + 2)) := by
  rw [equal_overlap _ _ _ _ _ _ _ h]
  ring

/-- With `D = 4 k`, `D (D + 4) = 16 k (k + 1)`: the linear and the quadratic coefficient are equal. For a
force of long range this says that the two spin-0 strengths are equal. -/
theorem shape_iff [IsDomain R] (h2 : (2 : R) ≠ 0) (V00 V01 V10 V11 : R) :
    -(3 * V10 + V01 - V00 - 3 * V11) = V01 - 3 * V10 + 3 * V11 - V00 ↔ V00 = V01 := by
  constructor
  · intro h
    refine sub_eq_zero.mp ((mul_eq_zero.mp ?_).resolve_left h2)
    linear_combination h
  · rintro rfl
    ring

/-! ### An exchange part of finite reach -/

/-- An isobar step away from `N = Z`, for a strength that depends on the distance of the levels. -/
theorem step (e : ℕ → R) (z n : ℕ) :
    pairs (fun i j => e (Nat.dist i j)) z (n + 1) - pairs (fun i j => e (Nat.dist i j)) (z + 1) n
      = ∑ i ∈ range z, e (Nat.dist i n) - ∑ j ∈ range n, e (Nat.dist z j) := by
  unfold pairs
  rw [sum_range_succ (n := z)]
  simp only [sum_range_succ (n := n), sum_add_distrib]
  ring

/-- **The step is constant once the excess is larger than the reach `w`.** Its size is the total
strength of one level to all levels, on both sides. -/
theorem step_far {e : ℕ → R} {w z n : ℕ} (he : ∀ r, w < r → e r = 0) (hz : w ≤ z) (h : z + w < n) :
    pairs (fun i j => e (Nat.dist i j)) z (n + 1) - pairs (fun i j => e (Nat.dist i j)) (z + 1) n
      = -(e 0 + 2 * ∑ r ∈ range w, e (r + 1)) := by
  have h0 : ∑ i ∈ range z, e (Nat.dist i n) = 0 := sum_eq_zero fun i hi => he _ (by
    have := mem_range.mp hi
    unfold Nat.dist
    omega)
  have hs : ∑ j ∈ range n, e (Nat.dist z j)
      = ∑ j ∈ range z, e (Nat.dist z j) + ∑ j ∈ range (n - z), e j := by
    conv_lhs => rw [show n = z + (n - z) by omega, sum_range_add]
    exact congrArg₂ (· + ·) rfl (sum_congr rfl fun j _ => by
      congr 1
      unfold Nat.dist
      omega)
  have hl : ∑ j ∈ range z, e (Nat.dist z j) = ∑ r ∈ range z, e (r + 1) := by
    rw [← sum_range_reflect]
    refine sum_congr rfl fun j hj => ?_
    have := mem_range.mp hj
    congr 1
    unfold Nat.dist
    omega
  have cut : ∀ M, w ≤ M → ∑ r ∈ range M, e (r + 1) = ∑ r ∈ range w, e (r + 1) := fun M hM => by
    rw [show M = w + (M - w) by omega, sum_range_add]
    rw [sum_eq_zero (s := range (M - w)) fun r _ => he _ (by omega), add_zero]
  have hr : ∑ j ∈ range (n - z), e j = e 0 + ∑ r ∈ range w, e (r + 1) := by
    rw [show n - z = (n - z - 1) + 1 by omega, sum_range_succ', cut _ (by omega), add_comm]
  rw [step, h0, hs, hl, cut z hz, hr]
  ring

#print axioms energy_uniform
#print axioms shape_iff
#print axioms step_far
end QOU.Nuclear.FilledLevelIsospinEnergy
