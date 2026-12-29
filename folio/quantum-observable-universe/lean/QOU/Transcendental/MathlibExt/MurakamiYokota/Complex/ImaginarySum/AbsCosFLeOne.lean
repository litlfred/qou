import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.CosBGe

/-!
# The sum for imaginary parameters: `abs_cosF_le_one`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `abs_cosF_le_one`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

variable {b y : ℝ}

/-- `cosF b x` is at most `1` when `cos x ≥ cos y`. -/
theorem abs_cosF_le_one (h : TopAngle b y) {x : ℝ} (hx : Real.cos y ≤ Real.cos x) :
    |cosF b x| ≤ 1 := by
  have h1 := h.cos_eq
  rw [cosF, abs_le]
  constructor <;> linarith [Real.cos_le_one x, cos_b_ge h]

end MathlibExt.MurakamiYokota
