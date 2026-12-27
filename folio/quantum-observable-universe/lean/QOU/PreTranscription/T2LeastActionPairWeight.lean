import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing

/-!
# The proton-neutron weight as a weight of least action

Two bodies with mass parameters `a` (proton) and `b` (neutron) exchange places by a half turn about
a point of the segment that joins them. The point divides the segment into the shares `x` (from the
proton) and `y` (from the neutron), `x + y = 1`. The kinetic action of the turn is proportional to
`a * x ^ 2 + b * y ^ 2`.

Everything holds over a commutative ring; minimality needs an order.

* `action_eq`: `(a + b) * (a x² + b y²) = a b + (a x - b y)²` when `x + y = 1`.
* `least_iff`: in an ordered ring with `a + b > 0`, the shares have least action exactly when
  `a x = b y`, that is, when the turn is about the centre of mass.
* `action_exchange`: exchanging proton and neutron exchanges the shares.
* `balanced_iff`: with `x + y = 1` this says `(a + b) x = b` and `(a + b) y = a`.
* `weight_eq_half_sub`: then `4 y = 2 - d` for the relative split `d` with `(a + b) d = 2 (b - a)`.
* `like_pair`: two equal letters give the same letter for all shares.
-/

namespace QOU.PreTranscription.LeastActionPairWeight

variable {R : Type*} [CommRing R]

/-- The kinetic action of a half turn that divides the segment into the shares `x` and `y`,
up to a common factor. -/
def action (a b x y : R) : R := a * x ^ 2 + b * y ^ 2

/-- Completing the square. -/
theorem action_eq {a b x y : R} (h : x + y = 1) :
    (a + b) * action a b x y = a * b + (a * x - b * y) ^ 2 := by
  unfold action
  linear_combination a * b * (x + y + 1) * h

/-- Exchanging the two bodies together with their shares does not change the action. -/
theorem action_exchange (a b x y : R) : action b a y x = action a b x y := by
  unfold action; ring

/-- Balance, solved for the shares. -/
theorem balanced_iff {a b x y : R} (h : x + y = 1) :
    a * x = b * y ↔ (a + b) * x = b ∧ (a + b) * y = a := by
  constructor
  · intro e
    exact ⟨by linear_combination e + b * h, by linear_combination -e + a * h⟩
  · rintro ⟨e, -⟩
    linear_combination e - b * h

/-- The proton share of the total mass is `1/2 - d/4`, where `d` is the mass difference over the
mean mass. -/
theorem weight_eq_half_sub {a b s y d : R} (hs : s * (a + b) = 1) (hy : (a + b) * y = a)
    (hd : (a + b) * d = 2 * (b - a)) : 4 * y = 2 - d := by
  linear_combination 4 * s * hy + s * hd + (2 - d - 4 * y) * hs

/-- The averaged crossing `x σ + y σ⁻¹`, with `σ - σ⁻¹ = h`, is `σ - y h`. -/
theorem averaged_letter {A : Type*} [Ring A] [Algebra R A] {g gi : A} {x y h : R}
    (hxy : x + y = 1) (hg : g - gi = algebraMap R A h) :
    x • g + y • gi = g - algebraMap R A (y * h) := by
  have hx : x = 1 - y := by linear_combination hxy
  have hgi : gi = g - algebraMap R A h := by rw [← hg]; abel
  rw [hx, hgi, map_mul, smul_sub, sub_smul, one_smul, Algebra.smul_def y (algebraMap R A h)]
  abel

/-- Two equal letters give the same letter, whatever the shares are. -/
theorem like_pair {A : Type*} [Ring A] [Algebra R A] (g : A) {x y : R} (hxy : x + y = 1) :
    x • g + y • g = g := by rw [← add_smul, hxy, one_smul]

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Least action is balance.** -/
theorem least_iff {a b x y : R} (hab : 0 < a + b) (hc : ∃ s, s * (a + b) = 1)
    (h : x + y = 1) :
    (∀ x' y' : R, x' + y' = 1 → action a b x y ≤ action a b x' y') ↔ a * x = b * y := by
  constructor
  · intro hmin
    obtain ⟨s, hs⟩ := hc
    have h0 : s * b + s * a = 1 := by linear_combination hs
    have hle := mul_le_mul_of_nonneg_left (hmin _ _ h0) hab.le
    rw [action_eq h, action_eq h0] at hle
    have hz : (a * (s * b) - b * (s * a)) ^ 2 = 0 := by ring
    rw [hz, add_zero] at hle
    have hsq : (a * x - b * y) ^ 2 ≤ 0 := by
      have := sub_nonneg.mpr hle
      have e : a * b - (a * b + (a * x - b * y) ^ 2) = -((a * x - b * y) ^ 2) := by ring
      rw [e] at this
      exact neg_nonneg.mp this
    exact sub_eq_zero.mp (pow_eq_zero_iff (two_ne_zero)|>.mp (le_antisymm hsq (sq_nonneg _)))
  · intro e x' y' h'
    refine le_of_mul_le_mul_left ?_ hab
    rw [action_eq h, action_eq h', e, sub_self]
    have := sq_nonneg (a * x' - b * y')
    calc a * b + 0 ^ 2 = a * b + 0 := by ring
      _ ≤ a * b + (a * x' - b * y') ^ 2 := by gcongr

/-- **The proton-neutron weight.** Let `a + b` be positive and invertible, let `d` be the mass
difference over the mean mass, and let the shares `x + y = 1` have least action. Then the averaged
crossing is `σ - y h` with `4 y = 2 - d`, that is `y = 1/2 - d/4`. -/
theorem least_action_pair_weight {A : Type*} [Ring A] [Algebra R A] {g gi : A}
    {a b s d x y h : R} (hab : 0 < a + b) (hs : s * (a + b) = 1)
    (hd : (a + b) * d = 2 * (b - a)) (hxy : x + y = 1) (hg : g - gi = algebraMap R A h)
    (hmin : ∀ x' y' : R, x' + y' = 1 → action a b x y ≤ action a b x' y') :
    x • g + y • gi = g - algebraMap R A (y * h) ∧ 4 * y = 2 - d ∧ 4 * x = 2 + d := by
  have hy := ((balanced_iff hxy).mp ((least_iff hab ⟨s, hs⟩ hxy).mp hmin)).2
  have h4 := weight_eq_half_sub hs hy hd
  exact ⟨averaged_letter hxy hg, h4, by linear_combination 4 * hxy - h4⟩

/-- The proposition, collected: the square, least action as balance, and the averaged crossing. -/
theorem pair_weight_statement {A : Type*} [Ring A] [Algebra R A] {g gi : A} {a b s d h : R}
    (hab : 0 < a + b) (hs : s * (a + b) = 1) (hd : (a + b) * d = 2 * (b - a))
    (hg : g - gi = algebraMap R A h) (x y : R) (hxy : x + y = 1) :
    (a + b) * action a b x y = a * b + (a * x - b * y) ^ 2 ∧
    ((∀ x' y' : R, x' + y' = 1 → action a b x y ≤ action a b x' y') ↔ a * x = b * y) ∧
    (a * x = b * y → 4 * x = 2 + d ∧ 4 * y = 2 - d ∧
      x • g + y • gi = g - algebraMap R A (y * h)) := by
  refine ⟨action_eq hxy, least_iff hab ⟨s, hs⟩ hxy, fun e => ?_⟩
  have h3 := least_action_pair_weight hab hs hd hxy hg ((least_iff hab ⟨s, hs⟩ hxy).mpr e)
  exact ⟨h3.2.2, h3.2.1, h3.1⟩

end Ordered

end QOU.PreTranscription.LeastActionPairWeight
