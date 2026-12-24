/-
# The colour curve is bar-INVARIANT; its 7.878 % defect is a BRANCH defect

Beans `qou-ndt5` and `qou-fi93`; probe
`computations/barparity/colour_curve_bar_vs_branch_probe.py`.

**Two different involutions are in play** on units `s : Kˣ` (`s² = q`):
* the BAR      `q ↦ 1/q`, lifted as `s ↦ −s⁻¹`   — FIXES `z = s − s⁻¹`
* the BRANCH   `s ↦ −s`   (same `q`, other root) — NEGATES `z`

Generic over `[CommRing K]` (`[Invertible (3 : K)]` for `r(z)`'s `27⁻¹ = ⅟3³`), per §7c.

-- Ref: [leitner2026] beans `qou-ndt5` / `qou-fi93`, `prop:antiparticle-crossing-reversal`
-/
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Tactic

namespace QOU.BringsSurface.ColourCurveBarVsBranch

variable {K : Type*} [CommRing K]

/-- The colour-curve modulus `z = s − s⁻¹`, with `s² = q`. -/
def zOf (s : Kˣ) : K := (s : K) - (↑s⁻¹ : K)

/-- The substrate bar `q ↦ 1/q`, lifted to `s : Kˣ` as `-s⁻¹`. -/
def barLift (s : Kˣ) : Kˣ := -s⁻¹

/-- The branch swap: the *other* square root `-s` of the same `q`. -/
def branchSwap (s : Kˣ) : Kˣ := -s

private theorem neg_unit_inv (s : Kˣ) : (↑((-s)⁻¹ : Kˣ) : K) = -(↑s⁻¹ : K) := by
  symm
  apply Units.eq_inv_of_mul_eq_one_left
  simp [s.mul_inv]

/-- `barLift` really does invert `q = s²`. -/
theorem barLift_sq (s : Kˣ) : ((barLift s : Kˣ) : K) ^ 2 = (↑(s ^ 2)⁻¹ : K) := by
  have hs2 : (↑(s ^ 2)⁻¹ : K) = (↑s⁻¹ : K) ^ 2 := by
    symm
    apply Units.eq_inv_of_mul_eq_one_right
    calc (↑s⁻¹ : K) ^ 2 * ((s ^ 2 : Kˣ) : K)
        = ((↑s⁻¹ : K) * (s : K)) ^ 2 := by push_cast; ring
      _ = 1 := by rw [s.inv_mul, one_pow]
  rw [hs2]
  simp [barLift]

/-- `branchSwap` fixes `q = s²` — it is the other root of the SAME `q`. -/
theorem branchSwap_sq (s : Kˣ) : ((branchSwap s : Kˣ) : K) ^ 2 = (s : K) ^ 2 := by
  simp [branchSwap]

/-- **The bar FIXES `z`.** -/
theorem zOf_barLift (s : Kˣ) : zOf (barLift s) = zOf s := by
  unfold zOf barLift
  have hinv : (↑((-s⁻¹)⁻¹ : Kˣ) : K) = -(s : K) := by
    rw [neg_unit_inv (s⁻¹), inv_inv]
  rw [hinv]
  simp
  ring

/-- **The branch NEGATES `z`.** -/
theorem zOf_branchSwap (s : Kˣ) : zOf (branchSwap s) = -zOf s := by
  unfold zOf branchSwap
  rw [neg_unit_inv s]
  simp
  ring

/-- Any function of `z` is therefore bar-invariant. -/
theorem bar_invariant_of_zOf (f : K → K) (s : Kˣ) :
    f (zOf (barLift s)) = f (zOf s) := by
  rw [zOf_barLift s]

/-- The colour curve `r(z) = 5 · 27⁻¹ · (4z³ + 3z² + 3z + 4)` (`qou-ndt5`). -/
def colourCurve [Invertible (3 : K)] (z : K) : K :=
  (5 * ⅟(3 : K) ^ 3) * (4 * z ^ 3 + 3 * z ^ 2 + 3 * z + 4)

/-- **`r` is bar-invariant.** -/
theorem colourCurve_bar_invariant [Invertible (3 : K)] (s : Kˣ) :
    colourCurve (zOf (barLift s)) = colourCurve (zOf s) :=
  bar_invariant_of_zOf colourCurve s

/-- **The branch defect is `10 · 27⁻¹ · z · (4z² + 3)`.** -/
theorem colourCurve_branch_defect [Invertible (3 : K)] (z : K) :
    colourCurve z - colourCurve (-z) = (10 * ⅟(3 : K) ^ 3) * z * (4 * z ^ 2 + 3) := by
  unfold colourCurve
  ring

/-- **Branch-even sum of the colour curve (`qou-ndt5`).** -/
theorem colourCurve_branch_sum [Invertible (3 : K)] (z : K) :
    colourCurve z + colourCurve (-z) = (10 * ⅟(3 : K) ^ 3) * (3 * z ^ 2 + 4) := by
  unfold colourCurve
  ring

/-- **Square-root bar-odd × bar-even identity (`qou-ndt5`).** -/
theorem zOf_mul_barEven_eq_q_barOdd (s : Kˣ) :
    zOf s * ((s : K) + (↑s⁻¹ : K)) = (s : K) ^ 2 - (↑s⁻¹ : K) ^ 2 := by
  unfold zOf
  ring

/-- **Action of `barLift` on the golden-ratio degeneration polynomial (`qou-ndt5`).** -/
theorem degeneration_poly_barLift (s : Kˣ) :
    ((barLift s : Kˣ) : K) ^ 2 + ((barLift s : Kˣ) : K) - 1 =
      -((s : K) ^ 2 + (s : K) - 1) * (↑s⁻¹ : K) ^ 2 := by
  simp only [barLift, Units.val_neg]
  linear_combination ((s : K) * (↑s⁻¹ : K) + 1 + (↑s⁻¹ : K)) * s.mul_inv

/-- **`barLift` preserves the golden-ratio degeneration locus `s² + s − 1 = 0` (`qou-ndt5`).** -/
theorem degeneration_locus_barLift_iff (s : Kˣ) :
    ((barLift s : Kˣ) : K) ^ 2 + ((barLift s : Kˣ) : K) - 1 = 0 ↔
      (s : K) ^ 2 + (s : K) - 1 = 0 := by
  rw [degeneration_poly_barLift s]
  constructor
  · intro h
    have hs2 : (s : K) ^ 2 * (↑s⁻¹ : K) ^ 2 = 1 := by
      calc (s : K) ^ 2 * (↑s⁻¹ : K) ^ 2 = ((s : K) * (↑s⁻¹ : K)) ^ 2 := by ring
        _ = 1 := by rw [s.mul_inv, one_pow]
    calc (s : K) ^ 2 + (s : K) - 1
        = ((s : K) ^ 2 + (s : K) - 1) * ((s : K) ^ 2 * (↑s⁻¹ : K) ^ 2) := by
            rw [hs2, mul_one]
      _ = -(s : K) ^ 2 * (-((s : K) ^ 2 + (s : K) - 1) * (↑s⁻¹ : K) ^ 2) := by ring
      _ = 0 := by rw [h, mul_zero]
  · intro h
    rw [h, neg_zero, zero_mul]

end QOU.BringsSurface.ColourCurveBarVsBranch
