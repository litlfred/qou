/-
# The flavour split's `1/3` is the `q = 1` value of the corpus's own channel weight

Bean `qou-qqm4`. Proved over a generic `[CommRing R]` (with `[Invertible (2 : R)]
[Invertible (3 : R)]` where `1/3` and `1/6` appear, and unit denominators `q u w : Rˣ`
witnessing `(u : R) = q² + 1` and `(w : R) = q⁴ + 4q² + 1`), per §7c.

Probe: `computations/qbeta/flavour_split_three_channel_weight_probe.py`
-/
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic
import QOU.Core.QStep

namespace QOU.Hecke.FlavourSplitThreeChannelWeight

variable {R : Type*} [CommRing R]

/-- `h = q - q⁻¹`. -/
def hOf (q : Rˣ) : R := QStep.stepTwo (q : R) (↑q⁻¹ : R)

/-- The convention-D Markov parameter `z_D = q³ · u⁻¹` (`(u : R) = q² + 1`). -/
def zD (q u : Rˣ) : R := (q : R) ^ 3 * (↑u⁻¹ : R)

/-- The `k = 2` reversal value on the symmetric channel, `R = q² - q⁻²`. -/
def symValue (q : Rˣ) : R := (q : R) ^ 2 - (↑q⁻¹ : R) ^ 2

/-- `α = (q⁴+1) · u⁻²`, the augmentation-to-`z_D` ratio. -/
def alphaOf (q u : Rˣ) : R := ((q : R) ^ 4 + 1) * (↑u⁻¹ : R) ^ 2

/-- Common denominator of the three substrate weights. -/
def weightDen (q : R) : R := q ^ 4 + 4 * q ^ 2 + 1

/-- `w_sym = w_alt = q² · w⁻¹` — the `(3)` and `(1³)` weights. -/
def wSym (q w : Rˣ) : R := (q : R) ^ 2 * (↑w⁻¹ : R)

/-- `w_std = (q²+1)² · w⁻¹` — the `(2,1)` weight. -/
def wStd (q w : Rˣ) : R := ((q : R) ^ 2 + 1) ^ 2 * (↑w⁻¹ : R)

/-- **The three weights are a probability measure**: they sum to 1 whenever `(w : R) = weightDen q`. -/
theorem weights_sum_one (q w : Rˣ) (hw : (w : R) = weightDen (q : R)) :
    wSym q w + wStd q w + wSym q w = 1 := by
  unfold wSym wStd
  calc (q : R) ^ 2 * (↑w⁻¹ : R) + ((q : R) ^ 2 + 1) ^ 2 * (↑w⁻¹ : R) + (q : R) ^ 2 * (↑w⁻¹ : R)
      = weightDen (q : R) * (↑w⁻¹ : R) := by unfold weightDen; ring
    _ = 1 := by rw [← hw, w.mul_inv]

/-- Unit `6` in `Rˣ` when `2` and `3` are invertible (`weightDen 1 = 6`). -/
def uSix [Invertible (2 : R)] [Invertible (3 : R)] : Rˣ :=
  unitOfInvertible (2 : R) * unitOfInvertible (3 : R)

/-- **At `q = 1` (`w = 6`) the weights are `1/6, 2/3, 1/6`.** -/
theorem weights_at_one [Invertible (2 : R)] [Invertible (3 : R)] :
    wSym (1 : Rˣ) uSix = ⅟(2 : R) * ⅟(3 : R) ∧
      wStd (1 : Rˣ) uSix = 2 * ⅟(3 : R) := by
  have hu6 : (↑(uSix : Rˣ)⁻¹ : R) = ⅟(3 : R) * ⅟(2 : R) := by
    simp [uSix]
  refine ⟨?_, ?_⟩
  · simp only [wSym, hu6]; simp; ring
  · simp only [wStd, hu6]; simp
    linear_combination (2 * ⅟(3 : R)) * mul_invOf_self (2 : R)

/-- **Those are `(f^λ)² · 6⁻¹`** for `λ ⊢ 3` with `f^λ = 1, 2, 1`, `n! = 6`. -/
theorem classical_weights_eq_plancherel [Invertible (2 : R)] [Invertible (3 : R)] :
    ((1 : R) ^ 2 * (⅟(2 : R) * ⅟(3 : R)) = ⅟(2 : R) * ⅟(3 : R)) ∧
    ((2 : R) ^ 2 * (⅟(2 : R) * ⅟(3 : R)) = 2 * ⅟(3 : R)) ∧
    ((1 : R) ^ 2 * (⅟(2 : R) * ⅟(3 : R)) = ⅟(2 : R) * ⅟(3 : R)) := by
  refine ⟨by ring, ?_, by ring⟩
  linear_combination (2 * ⅟(3 : R)) * mul_invOf_self (2 : R)

/-- **Symmetric channel** `c·q + d` at `(c,d) = (2h, -h²)` is `R`. -/
theorem channel_sym (q : Rˣ) :
    2 * hOf q * (q : R) - hOf q ^ 2 = symValue q := by
  unfold hOf symValue
  simp only [QStep.stepTwo]
  ring

/-- **Standard channel** `c·z_D + d` is `α·R`. -/
theorem channel_std (q u : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    2 * hOf q * zD q u - hOf q ^ 2 = alphaOf q u * symValue q := by
  unfold hOf zD alphaOf symValue
  simp only [QStep.stepTwo]
  have hqi : (q : R) * (↑q⁻¹ : R) = 1 := q.mul_inv
  have hq3 : ((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 3 = (q : R) ^ 4 - (q : R) ^ 2 := by
    linear_combination (-(q : R) ^ 2) * hqi
  have hu2 : (u : R) ^ 2 * (↑u⁻¹ : R) ^ 2 = 1 := by
    calc (u : R) ^ 2 * (↑u⁻¹ : R) ^ 2 = ((u : R) * (↑u⁻¹ : R)) ^ 2 := by ring
      _ = 1 := by rw [u.mul_inv, one_pow]
  have h1 : ((q : R) - (↑q⁻¹ : R)) * ((q : R) ^ 2 + 1) = (q : R) ^ 3 - (↑q⁻¹ : R) := by
    linear_combination (-(q : R)) * hqi
  have h2 : ((q : R) ^ 3 - (↑q⁻¹ : R)) ^ 2 = (q : R) ^ 6 - 2 * (q : R) ^ 2 + (↑q⁻¹ : R) ^ 2 := by
    linear_combination (-2 * (q : R) ^ 2) * hqi
  have h3 : ((q : R) ^ 4 + 1) * ((q : R) ^ 2 - (↑q⁻¹ : R) ^ 2) = (q : R) ^ 6 - (↑q⁻¹ : R) ^ 2 := by
    linear_combination (-(q : R) ^ 2 * ((q : R) * (↑q⁻¹ : R) + 1)) * hqi
  calc 2 * ((q : R) - (↑q⁻¹ : R)) * ((q : R) ^ 3 * (↑u⁻¹ : R)) - ((q : R) - (↑q⁻¹ : R)) ^ 2
      = 2 * (((q : R) - (↑q⁻¹ : R)) * (q : R) ^ 3) * (↑u⁻¹ : R) * ((u : R) * (↑u⁻¹ : R)) -
          ((q : R) - (↑q⁻¹ : R)) ^ 2 * ((u : R) ^ 2 * (↑u⁻¹ : R) ^ 2) := by
          rw [u.mul_inv, hu2]; ring
    _ = (2 * ((q : R) ^ 4 - (q : R) ^ 2) * ((q : R) ^ 2 + 1) -
          (((q : R) - (↑q⁻¹ : R)) * ((q : R) ^ 2 + 1)) ^ 2) * (↑u⁻¹ : R) ^ 2 := by
          rw [hq3, hu]; ring
    _ = ((q : R) ^ 6 - (↑q⁻¹ : R) ^ 2) * (↑u⁻¹ : R) ^ 2 := by rw [h1, h2]; ring
    _ = (((q : R) ^ 4 + 1) * (↑u⁻¹ : R) ^ 2) * ((q : R) ^ 2 - (↑q⁻¹ : R) ^ 2) := by
          rw [← h3]; ring

/-- **Alternating channel** `-c·q⁻¹ + d` is `-R`. -/
theorem channel_alt (q : Rˣ) :
    2 * hOf q * (-(↑q⁻¹ : R)) - hOf q ^ 2 = -symValue q := by
  unfold hOf symValue
  simp only [QStep.stepTwo]
  ring

/-- The weight the three-channel combination reduces to, `(q⁴+1) · w⁻¹`. -/
def weightRatio (q w : Rˣ) : R := ((q : R) ^ 4 + 1) * (↑w⁻¹ : R)

/-- **The full three-channel weighted value collapses to `weightRatio · R`.** -/
theorem weighted_channel_value (q u w : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    wSym q w * symValue q + wStd q w * (alphaOf q u * symValue q) + wSym q w * (-symValue q)
      = weightRatio q w * symValue q := by
  unfold wSym wStd weightRatio alphaOf
  rw [← hu]
  have hu2 : (u : R) ^ 2 * (↑u⁻¹ : R) ^ 2 = 1 := by
    calc (u : R) ^ 2 * (↑u⁻¹ : R) ^ 2 = ((u : R) * (↑u⁻¹ : R)) ^ 2 := by ring
      _ = 1 := by rw [u.mul_inv, one_pow]
  calc (q : R) ^ 2 * (↑w⁻¹ : R) * symValue q +
        (u : R) ^ 2 * (↑w⁻¹ : R) * (((q : R) ^ 4 + 1) * (↑u⁻¹ : R) ^ 2 * symValue q) +
        (q : R) ^ 2 * (↑w⁻¹ : R) * (-symValue q)
      = ((u : R) ^ 2 * (↑u⁻¹ : R) ^ 2) * (((q : R) ^ 4 + 1) * (↑w⁻¹ : R) * symValue q) := by ring
    _ = ((q : R) ^ 4 + 1) * (↑w⁻¹ : R) * symValue q := by rw [hu2, one_mul]

/-- **The corpus's `1/3` is this weight at `q = 1`.** -/
theorem weightRatio_at_one [Invertible (2 : R)] [Invertible (3 : R)] :
    weightRatio (1 : Rˣ) uSix = ⅟(3 : R) := by
  have hu6 : (↑(uSix : Rˣ)⁻¹ : R) = ⅟(3 : R) * ⅟(2 : R) := by simp [uSix]
  simp only [weightRatio, hu6]
  simp
  linear_combination ⅟(3 : R) * mul_invOf_self (2 : R)

/-- **The deformed weight equals `1/3` iff `q⁴ + 1 = 2q²`.** -/
theorem weightRatio_eq_third_iff [Invertible (2 : R)] [Invertible (3 : R)]
    (q w : Rˣ) (hw : (w : R) = weightDen (q : R)) :
    weightRatio q w = ⅟(3 : R) ↔ (q : R) ^ 4 + 1 = 2 * (q : R) ^ 2 := by
  unfold weightRatio
  constructor
  · intro h
    have hmul : (3 : R) * (((q : R) ^ 4 + 1) * (↑w⁻¹ : R)) * (w : R) =
        (3 : R) * ⅟(3 : R) * (w : R) := by rw [h]
    have hlhs : (3 : R) * (((q : R) ^ 4 + 1) * (↑w⁻¹ : R)) * (w : R) = 3 * ((q : R) ^ 4 + 1) := by
      calc (3 : R) * (((q : R) ^ 4 + 1) * (↑w⁻¹ : R)) * (w : R)
          = 3 * ((q : R) ^ 4 + 1) * ((↑w⁻¹ : R) * (w : R)) := by ring
        _ = 3 * ((q : R) ^ 4 + 1) := by rw [w.inv_mul, mul_one]
    have hrhs : (3 : R) * ⅟(3 : R) * (w : R) = (q : R) ^ 4 + 4 * (q : R) ^ 2 + 1 := by
      rw [mul_invOf_self, one_mul, hw, weightDen]
    rw [hlhs, hrhs] at hmul
    have h2eq : (2 : R) * ((q : R) ^ 4 + 1 - 2 * (q : R) ^ 2) = 0 := by linear_combination hmul
    have h0 : (q : R) ^ 4 + 1 - 2 * (q : R) ^ 2 = 0 := by
      calc (q : R) ^ 4 + 1 - 2 * (q : R) ^ 2
          = (⅟(2 : R) * 2) * ((q : R) ^ 4 + 1 - 2 * (q : R) ^ 2) := by
              rw [invOf_mul_self, one_mul]
        _ = ⅟(2 : R) * ((2 : R) * ((q : R) ^ 4 + 1 - 2 * (q : R) ^ 2)) := by ring
        _ = 0 := by rw [h2eq, mul_zero]
    exact sub_eq_zero.mp h0
  · intro h
    have hw_eq : (w : R) = 3 * ((q : R) ^ 4 + 1) := by
      rw [hw, weightDen]; linear_combination -2 * h
    have h1 : ((q : R) ^ 4 + 1) * (↑w⁻¹ : R) * 3 = 1 := by
      calc ((q : R) ^ 4 + 1) * (↑w⁻¹ : R) * 3
          = (3 * ((q : R) ^ 4 + 1)) * (↑w⁻¹ : R) := by ring
        _ = 1 := by rw [← hw_eq, w.mul_inv]
    calc ((q : R) ^ 4 + 1) * (↑w⁻¹ : R)
        = (((q : R) ^ 4 + 1) * (↑w⁻¹ : R) * 3) * ⅟(3 : R) := by
            rw [mul_assoc, mul_invOf_self, mul_one]
      _ = ⅟(3 : R) := by rw [h1, one_mul]

/-- The same condition in factored form: `q⁴ + 1 = 2q²` is `(q² - 1)² = 0`. -/
theorem classical_point_iff (q : R) :
    q ^ 4 + 1 = 2 * q ^ 2 ↔ (q ^ 2 - 1) ^ 2 = 0 := by
  constructor
  · intro h; linear_combination h
  · intro h; linear_combination h

/-- **A central value passes through the channel average untouched.** -/
theorem central_value_unweighted (q w : Rˣ) (hw : (w : R) = weightDen (q : R)) (s : R) :
    wSym q w * s + wStd q w * s + wSym q w * s = s := by
  have h : wSym q w + wStd q w + wSym q w = 1 := weights_sum_one q w hw
  calc wSym q w * s + wStd q w * s + wSym q w * s
      = (wSym q w + wStd q w + wSym q w) * s := by ring
    _ = 1 * s := by rw [h]
    _ = s := one_mul s

/-- The block's narrative object, `σ³ - σ⁻³ = 3h + h³`, as a value. -/
def k3Value (q : Rˣ) : R := 3 * hOf q + hOf q ^ 3

/-- It is the central scalar `q³ - q⁻³`, over any commutative ring. -/
theorem k3Value_eq (q : Rˣ) :
    k3Value q = (q : R) ^ 3 - (↑q⁻¹ : R) ^ 3 := by
  unfold k3Value hOf
  simp only [QStep.stepTwo]
  linear_combination (-3 * ((q : R) - (↑q⁻¹ : R))) * q.mul_inv

end QOU.Hecke.FlavourSplitThreeChannelWeight
