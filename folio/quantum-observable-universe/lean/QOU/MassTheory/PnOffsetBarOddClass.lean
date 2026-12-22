/-
# Which bar-odd offsets are available to the p-n bond, and what does not pick one

Proved over a generic `[CommRing K]` with `[NoZeroDivisors K] [Invertible (2 : K)] [Invertible (3 : K)]`
and unit denominators `q u : Kˣ` (`(u : K) = q² + 1`) — executing the exact `[CommRing]` migration
recorded in the module design (§7c, zero `[Field]`, zero `ℝ`, zero `sorry`).

-- Ref: [leitner2026] mass-theory/interface-knot-markov-z-proof.md,
--      §"The three factors are one bar-orbit"
-/
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Core.QStep

namespace QOU.MassTheory.PnOffset

variable {K : Type*} [CommRing K]

/-- The Markov parameter in convention D, `z = q³ · u⁻¹` (`(u : K) = q² + 1`). -/
def markovZ (q u : Kˣ) : K := (q : K) ^ 3 * (↑u⁻¹ : K)

/-- The Hecke skein parameter, `h = q - q⁻¹`. -/
def heckeH (q : Kˣ) : K := QStep.stepTwo (q : K) (↑q⁻¹ : K)

/-- The proven leading flavour split, `δ = (q-1)²·(1 - q⁻⁴) · 3⁻¹`. -/
def flavorDelta [Invertible (3 : K)] (q : Kˣ) : K :=
  ((q : K) - 1) ^ 2 * (1 - (↑q⁻¹ : K) ^ 4) * ⅟(3 : K)

/-- The weighted p-n interface factor with offset `ε`: `f_pn = z - (2⁻¹ - ε)·h`. -/
def fPN [Invertible (2 : K)] (q u : Kˣ) (ε : K) : K :=
  markovZ q u - (⅟(2 : K) - ε) * heckeH q

/-- Helper: `z - h = q⁻¹ · u⁻¹` whenever `(u : K) = q² + 1`. -/
theorem markovZ_sub_heckeH (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) :
    markovZ q u - heckeH q = (↑q⁻¹ : K) * (↑u⁻¹ : K) := by
  unfold markovZ heckeH
  simp only [QStep.stepTwo]
  calc (q : K) ^ 3 * (↑u⁻¹ : K) - ((q : K) - (↑q⁻¹ : K))
      = (q : K) ^ 3 * (↑u⁻¹ : K) - ((q : K) - (↑q⁻¹ : K)) * ((u : K) * (↑u⁻¹ : K)) := by
          rw [u.mul_inv, mul_one]
    _ = ((↑q⁻¹ : K) + (q : K) * ((q : K) * (↑q⁻¹ : K) - 1)) * (↑u⁻¹ : K) := by
          rw [hu]; ring
    _ = (↑q⁻¹ : K) * (↑u⁻¹ : K) := by rw [q.mul_inv]; ring

/-! ## §1. The repair class `ε = q·δ·E/4` -/

/-- **Absorbing the weight makes the offset bar-odd, for every bar-even `E`.** -/
theorem weightForm_barOdd [Invertible (2 : K)] (q : Kˣ) (δ E : K) :
    (↑q⁻¹ : K) * (-((q : K) ^ 2) * δ) * E * (⅟(2 : K) ^ 2) =
      -((q : K) * δ * E * (⅟(2 : K) ^ 2)) := by
  calc (↑q⁻¹ : K) * (-((q : K) ^ 2) * δ) * E * (⅟(2 : K) ^ 2)
      = -((q : K) * δ * E * (⅟(2 : K) ^ 2)) * ((q : K) * (↑q⁻¹ : K)) := by ring
    _ = -((q : K) * δ * E * (⅟(2 : K) ^ 2)) := by rw [q.mul_inv, mul_one]

/-- **Every member of the class with `E` regular at `q = 1` vanishes to third order there.** -/
theorem weightForm_cubic_factor [Invertible (2 : K)] [Invertible (3 : K)] (q : Kˣ) (E : K) :
    (q : K) * flavorDelta q * E * (⅟(2 : K) ^ 2)
      = ((q : K) - 1) ^ 3 *
          ((q : K) * ((q : K) + 1) * ((q : K) ^ 2 + 1) * E *
            (⅟(2 : K) ^ 2 * ⅟(3 : K) * (↑q⁻¹ : K) ^ 4)) := by
  have hq4 : (q : K) ^ 4 * (↑q⁻¹ : K) ^ 4 = 1 := by
    calc (q : K) ^ 4 * (↑q⁻¹ : K) ^ 4 = ((q : K) * (↑q⁻¹ : K)) ^ 4 := by ring
      _ = 1 := by rw [q.mul_inv, one_pow]
  unfold flavorDelta
  calc (q : K) * (((q : K) - 1) ^ 2 * (1 - (↑q⁻¹ : K) ^ 4) * ⅟(3 : K)) * E * (⅟(2 : K) ^ 2)
      = (q : K) * (((q : K) - 1) ^ 2 *
          ((q : K) ^ 4 * (↑q⁻¹ : K) ^ 4 - (↑q⁻¹ : K) ^ 4) * ⅟(3 : K)) * E * (⅟(2 : K) ^ 2) := by
          rw [hq4]
    _ = ((q : K) - 1) ^ 3 *
          ((q : K) * ((q : K) + 1) * ((q : K) ^ 2 + 1) * E *
            (⅟(2 : K) ^ 2 * ⅟(3 : K) * (↑q⁻¹ : K) ^ 4)) := by ring

/-! ## §2. The criterion is a Kazhdan–Lusztig bar-invariance of the bond -/

/-- Constant term of the p-n bond element `σ + d·1` whose Markov trace is `f_pn`. -/
def bondConst [Invertible (2 : K)] (h ε : K) : K := -(⅟(2 : K) - ε) * h

theorem fPN_eq_markovZ_add_bondConst [Invertible (2 : K)] (q u : Kˣ) (ε : K) :
    fPN q u ε = markovZ q u + bondConst (heckeH q) ε := by
  unfold fPN bondConst
  ring

/-- **Bar defect of the bond.** -/
theorem bondConst_bar_sub [Invertible (2 : K)] (h ε ε' : K) :
    bondConst (-h) ε' - bondConst h ε = (1 - ε - ε') * h := by
  unfold bondConst
  calc -(⅟(2 : K) - ε') * -h - -(⅟(2 : K) - ε) * h
      = ((2 : K) * ⅟(2 : K) - ε - ε') * h := by ring
    _ = (1 - ε - ε') * h := by rw [mul_invOf_self]

/-- **The p-n bond is KL-bar-invariant exactly when the offset is bar-odd.** -/
theorem bond_barInvariant_iff_barOdd [NoZeroDivisors K] [Invertible (2 : K)]
    (h ε ε' : K) (hh : h ≠ 0) :
    bondConst (-h) ε' - bondConst h ε = h ↔ ε' = -ε := by
  rw [bondConst_bar_sub]
  constructor
  · intro hEq
    have hz : -(ε + ε') * h = 0 := by linear_combination hEq
    rcases mul_eq_zero.mp hz with hs | hz'
    · have hsum : ε + ε' = 0 := by linear_combination -hs
      linear_combination hsum
    · exact absurd hz' hh
  · intro hEq
    rw [hEq]
    ring

/-- **The like-flavour bonds are a bar orbit, not two fixed points.** -/
theorem likeFlavour_bond_not_barInvariant [Invertible (2 : K)] (h : K) (hh : h ≠ 0) :
    bondConst (-h) (⅟(2 : K)) - bondConst h (⅟(2 : K)) ≠ h := by
  rw [bondConst_bar_sub]
  have hhalf : (1 : K) - ⅟(2 : K) - ⅟(2 : K) = 0 := by
    calc (1 : K) - ⅟(2 : K) - ⅟(2 : K) = 1 - (2 : K) * ⅟(2 : K) := by ring
      _ = 0 := by rw [mul_invOf_self, sub_self]
  rw [hhalf, zero_mul]
  exact hh.symm

/-! ## §3. The second derived candidate, and why the class misses it -/

/-- **The geometric mean of the bar orbit is `z · q⁻²`**: `(z · q⁻²)² = z·(z - h)`. -/
theorem geomMean_sq (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) :
    (markovZ q u * (↑q⁻¹ : K) ^ 2) ^ 2 = markovZ q u * (markovZ q u - heckeH q) := by
  rw [markovZ_sub_heckeH q u hu]
  unfold markovZ
  calc ((q : K) ^ 3 * (↑u⁻¹ : K) * (↑q⁻¹ : K) ^ 2) ^ 2
      = (q : K) ^ 2 * (↑u⁻¹ : K) ^ 2 * ((q : K) * (↑q⁻¹ : K)) ^ 4 := by ring
    _ = (q : K) ^ 2 * (↑u⁻¹ : K) ^ 2 * ((q : K) * (↑q⁻¹ : K)) := by rw [q.mul_inv]; ring
    _ = (q : K) ^ 3 * (↑u⁻¹ : K) * ((↑q⁻¹ : K) * (↑u⁻¹ : K)) := by ring

/-- **The offset realising the geometric mean** is `ε = -(q²-1) · (2(q²+1))⁻¹`. -/
theorem geomMean_offset [Invertible (2 : K)] (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) :
    fPN q u (-(((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K)))) =
      markovZ q u * (↑q⁻¹ : K) ^ 2 := by
  unfold fPN markovZ heckeH
  simp only [QStep.stepTwo]
  calc (q : K) ^ 3 * (↑u⁻¹ : K) -
        (⅟(2 : K) - -(((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K)))) * ((q : K) - (↑q⁻¹ : K))
      = (q : K) ^ 3 * (↑u⁻¹ : K) -
          (⅟(2 : K) * ((u : K) * (↑u⁻¹ : K)) +
            ((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K))) * ((q : K) - (↑q⁻¹ : K)) := by
          rw [u.mul_inv, mul_one]; ring
    _ = (q : K) ^ 3 * (↑u⁻¹ : K) -
          ((2 : K) * ⅟(2 : K)) * (q : K) ^ 2 * ((q : K) - (↑q⁻¹ : K)) * (↑u⁻¹ : K) := by
          rw [hu]; ring
    _ = (q : K) * (↑u⁻¹ : K) * ((q : K) * (↑q⁻¹ : K)) := by
          rw [mul_invOf_self]; ring
    _ = (q : K) * (↑u⁻¹ : K) * ((q : K) * (↑q⁻¹ : K)) ^ 2 := by
          rw [q.mul_inv]; ring
    _ = (q : K) ^ 3 * (↑u⁻¹ : K) * (↑q⁻¹ : K) ^ 2 := by ring

/-- That offset is bar-odd: substituting `(q, u) ↦ (q⁻¹, ubar)` returns its negative. -/
theorem geomMean_offset_barOdd [Invertible (2 : K)] (q u ubar : Kˣ)
    (hu : (u : K) = (q : K) ^ 2 + 1) (hubar : (ubar : K) = (↑q⁻¹ : K) ^ 2 + 1) :
    -(((↑q⁻¹ : K) ^ 2 - 1) * (⅟(2 : K) * (↑ubar⁻¹ : K)))
      = -(-(((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K)))) := by
  have hqu : (q : K) ^ 2 * (ubar : K) = (u : K) := by
    rw [hubar, hu]
    calc (q : K) ^ 2 * ((↑q⁻¹ : K) ^ 2 + 1) = ((q : K) * (↑q⁻¹ : K)) ^ 2 + (q : K) ^ 2 := by ring
      _ = (q : K) ^ 2 + 1 := by rw [q.mul_inv]; ring
  have hubar_inv : (↑ubar⁻¹ : K) = (q : K) ^ 2 * (↑u⁻¹ : K) := by
    calc (↑ubar⁻¹ : K) = (↑ubar⁻¹ : K) * ((u : K) * (↑u⁻¹ : K)) := by rw [u.mul_inv, mul_one]
      _ = ((ubar : K) * (↑ubar⁻¹ : K)) * ((q : K) ^ 2 * (↑u⁻¹ : K)) := by rw [← hqu]; ring
      _ = (q : K) ^ 2 * (↑u⁻¹ : K) := by rw [ubar.mul_inv, one_mul]
  rw [hubar_inv]
  calc -(((↑q⁻¹ : K) ^ 2 - 1) * (⅟(2 : K) * ((q : K) ^ 2 * (↑u⁻¹ : K))))
      = (((q : K) ^ 2 - ((q : K) * (↑q⁻¹ : K)) ^ 2) * (⅟(2 : K) * (↑u⁻¹ : K))) := by ring
    _ = -(-(((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K)))) := by rw [q.mul_inv]; ring

/-- **The `E` that would reach the geometric mean** (`v : Kˣ` witnessing `q - 1`). -/
theorem geomMean_via_weightForm [Invertible (2 : K)] [Invertible (3 : K)]
    (q u v : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) (hv : (v : K) = (q : K) - 1) :
    (q : K) * flavorDelta q * (-(6 * (q : K) ^ 3) * ((↑v⁻¹ : K) ^ 2 * (↑u⁻¹ : K) ^ 2)) *
        (⅟(2 : K) ^ 2)
      = -(((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K))) := by
  unfold flavorDelta
  rw [← hv]
  have hv2 : (v : K) ^ 2 * (↑v⁻¹ : K) ^ 2 = 1 := by
    calc (v : K) ^ 2 * (↑v⁻¹ : K) ^ 2 = ((v : K) * (↑v⁻¹ : K)) ^ 2 := by ring
      _ = 1 := by rw [v.mul_inv, one_pow]
  have hq4 : (q : K) ^ 4 * (1 - (↑q⁻¹ : K) ^ 4) = ((q : K) ^ 2 - 1) * (u : K) := by
    rw [hu]
    calc (q : K) ^ 4 * (1 - (↑q⁻¹ : K) ^ 4) = (q : K) ^ 4 - ((q : K) * (↑q⁻¹ : K)) ^ 4 := by ring
      _ = ((q : K) ^ 2 - 1) * ((q : K) ^ 2 + 1) := by rw [q.mul_inv]; ring
  calc (q : K) * ((v : K) ^ 2 * (1 - (↑q⁻¹ : K) ^ 4) * ⅟(3 : K)) *
        (-(6 * (q : K) ^ 3) * ((↑v⁻¹ : K) ^ 2 * (↑u⁻¹ : K) ^ 2)) * (⅟(2 : K) ^ 2)
      = -(((2 : K) * ⅟(2 : K)) * ((3 : K) * ⅟(3 : K)) * ((v : K) ^ 2 * (↑v⁻¹ : K) ^ 2) *
          ((q : K) ^ 4 * (1 - (↑q⁻¹ : K) ^ 4)) * (↑u⁻¹ : K) ^ 2 * ⅟(2 : K)) := by ring
    _ = -(((q : K) ^ 2 - 1) * ((u : K) * (↑u⁻¹ : K)) * (⅟(2 : K) * (↑u⁻¹ : K))) := by
          rw [mul_invOf_self, mul_invOf_self, hv2, hq4]; ring
    _ = -(((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K))) := by rw [u.mul_inv]; ring

/-- **…and it has a double pole at `q = 1`.** -/
theorem geomMean_pole_residue (q u v : Kˣ) (hv : (v : K) = (q : K) - 1) :
    ((q : K) - 1) ^ 2 * (-(6 * (q : K) ^ 3) * ((↑v⁻¹ : K) ^ 2 * (↑u⁻¹ : K) ^ 2))
      = -(6 * (q : K) ^ 3) * (↑u⁻¹ : K) ^ 2 := by
  rw [← hv]
  calc (v : K) ^ 2 * (-(6 * (q : K) ^ 3) * ((↑v⁻¹ : K) ^ 2 * (↑u⁻¹ : K) ^ 2))
      = -(6 * (q : K) ^ 3) * (↑u⁻¹ : K) ^ 2 * ((v : K) * (↑v⁻¹ : K)) ^ 2 := by ring
    _ = -(6 * (q : K) ^ 3) * (↑u⁻¹ : K) ^ 2 := by rw [v.mul_inv]; ring

/-- The residue at the classical point `q = 1` (`u = 2`) is `-3/2`. -/
theorem geomMean_pole_residue_at_one [Invertible (2 : K)] :
    -(6 * (1 : K) ^ 3) * (⅟(2 : K)) ^ 2 = -(3 * ⅟(2 : K)) := by
  calc -(6 * (1 : K) ^ 3) * (⅟(2 : K)) ^ 2
      = -(3 * ((2 : K) * ⅟(2 : K)) * ⅟(2 : K)) := by ring
    _ = -(3 * ⅟(2 : K)) := by rw [mul_invOf_self, mul_one]

/-! ## §4. Arithmetic or geometric? The product-over-bonds argument is unsound -/

/-- **The product of the two like-flavour factors, in closed form.** -/
theorem fPP_mul_fNN_eq (q u : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1) :
    markovZ q u * (markovZ q u - heckeH q) = ((q : K) * (↑u⁻¹ : K)) ^ 2 := by
  rw [markovZ_sub_heckeH q u hu]
  unfold markovZ
  calc (q : K) ^ 3 * (↑u⁻¹ : K) * ((↑q⁻¹ : K) * (↑u⁻¹ : K))
      = ((q : K) * (↑u⁻¹ : K)) ^ 2 * ((q : K) * (↑q⁻¹ : K)) := by ring
    _ = ((q : K) * (↑u⁻¹ : K)) ^ 2 := by rw [q.mul_inv, mul_one]

/-- `1/4 - f_pp·f_nn` is a square. -/
theorem quarter_sub_fPP_mul_fNN [Invertible (2 : K)] (q u : Kˣ)
    (hu : (u : K) = (q : K) ^ 2 + 1) :
    (⅟(2 : K)) ^ 2 - markovZ q u * (markovZ q u - heckeH q)
      = (((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K))) ^ 2 := by
  rw [fPP_mul_fNN_eq q u hu]
  have h1 : (1 : K) = ((q : K) ^ 2 + 1) * (↑u⁻¹ : K) := by rw [← hu, u.mul_inv]
  have h4 : (4 : K) * (⅟(2 : K)) ^ 2 = 1 := by
    calc (4 : K) * (⅟(2 : K)) ^ 2 = ((2 : K) * ⅟(2 : K)) ^ 2 := by ring
      _ = 1 := by rw [mul_invOf_self, one_pow]
  calc (⅟(2 : K)) ^ 2 - ((q : K) * (↑u⁻¹ : K)) ^ 2
      = (⅟(2 : K) * 1) ^ 2 - ((4 : K) * (⅟(2 : K)) ^ 2) * ((q : K) * (↑u⁻¹ : K)) ^ 2 := by
          rw [h4]; ring
    _ = (((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K))) ^ 2 := by
          conv_lhs => rw [h1]
          ring

/-- **The product of the FACTORS misses `1` by at least `3/4` at every `q`.** -/
theorem one_sub_fPP_mul_fNN [Invertible (2 : K)] (q u : Kˣ)
    (hu : (u : K) = (q : K) ^ 2 + 1) :
    1 - markovZ q u * (markovZ q u - heckeH q)
      = (((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K))) ^ 2 + 3 * (⅟(2 : K)) ^ 2 := by
  have h4 : (1 : K) = (⅟(2 : K)) ^ 2 + 3 * (⅟(2 : K)) ^ 2 := by
    calc (1 : K) = ((2 : K) * ⅟(2 : K)) ^ 2 := by rw [mul_invOf_self, one_pow]
      _ = (⅟(2 : K)) ^ 2 + 3 * (⅟(2 : K)) ^ 2 := by ring
  calc 1 - markovZ q u * (markovZ q u - heckeH q)
      = ((⅟(2 : K)) ^ 2 - markovZ q u * (markovZ q u - heckeH q)) + 3 * (⅟(2 : K)) ^ 2 := by
          conv_lhs => rw [h4]
          ring
    _ = (((q : K) ^ 2 - 1) * (⅟(2 : K) * (↑u⁻¹ : K))) ^ 2 + 3 * (⅟(2 : K)) ^ 2 := by
          rw [quarter_sub_fPP_mul_fNN q u hu]

/-- **The arithmetic mean's bond constant is the midpoint of the other two.** -/
theorem arithMean_bondConst_eq_midpoint [Invertible (2 : K)] (h : K) :
    bondConst h 0 = (0 + -h) * ⅟(2 : K) := by
  unfold bondConst
  ring

end QOU.MassTheory.PnOffset
