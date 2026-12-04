import Mathlib.Tactic

/-!
# The 5₂ saddle-offset zero as a rational cut (bean qou-sdx1, milestone qou-sdx0)

The ι-odd offset `o(q) = c⁺(q) − c⁻(q)` of the 5₂ Stokes data is an integer
`q`-series, `o = 1 − 9q − 28q² + 25q³ + 126q⁴ + …` (exact coefficients from the
certified sandwich, `computations/probes/saddle_offset_zero_location_probe.py`). Its
first positive zero had only one closed form in the corpus: the root
`(−9 + √193)/56` of the quadratic truncation `1 − 9q − 28q²`
(`PlancherelNormalisationAndScaleBounds.saddleQuadPoly`). That root is **not** the
zero: it sits below the bracket proved here.

No algebraic closed form is expected (the entries of the Stokes matrices are
Nahm-type `q`-hypergeometric sums, and `o` shows no product or rational
structure through order 55). The exact object is therefore a **cut**: two rationals
`lo = 893108/10⁷ < hi = 893109/10⁷` at which the order-18 polynomial `o₁₈` has
opposite signs, by margins (`> 2·10⁻⁷`, `< −10⁻⁶`) far larger than any tail the
observed coefficient growth (`|oₖ| ≤ 50·(3/2)ᵏ` through `k = 55`) allows
(`< 10⁻¹⁴` on the bracket). The step from the polynomial to the series is the named
hypothesis in `QOU.Transcendental.MassTheory.SaddleOffsetZeroCut`.
-/

namespace QOU.Mass.SaddleOffsetZeroCut

/-- The order-18 truncation of the 5₂ saddle offset, over any commutative ring. -/
def offsetPoly18 {R : Type*} [CommRing R] (q : R) : R :=
  (1) * q ^ 0 + (-9) * q ^ 1 + (-28) * q ^ 2 + (25) * q ^ 3 + (126) * q ^ 4 + (224) * q ^ 5 + (107) * q ^ 6 + (-255) * q ^ 7 + (-926) * q ^ 8 + (-1778) * q ^ 9 + (-2247) * q ^ 10 + (-1888) * q ^ 11 + (150) * q ^ 12 + (4365) * q ^ 13 + (11238) * q ^ 14 + (19435) * q ^ 15 + (27648) * q ^ 16 + (31929) * q ^ 17 + (27844) * q ^ 18

/-- Lower end of the cut. -/
def cutLo : ℚ := 893108 / 10 ^ 7

/-- Upper end of the cut. -/
def cutHi : ℚ := 893109 / 10 ^ 7

theorem offsetPoly18_cutLo : 2 / 10 ^ 7 < offsetPoly18 cutLo := by
  unfold offsetPoly18 cutLo; norm_num

theorem offsetPoly18_cutHi : offsetPoly18 cutHi < -(1 / 10 ^ 6) := by
  unfold offsetPoly18 cutHi; norm_num

/-- The quadratic-truncation root `(−9 + √193)/56` lies below the cut: `193 < (9 + 56·lo)²`. -/
theorem quadRoot_below_cut : (193 : ℚ) < (9 + 56 * cutLo) ^ 2 := by
  unfold cutLo; norm_num

end QOU.Mass.SaddleOffsetZeroCut
