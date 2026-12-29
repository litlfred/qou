import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.OnAxis.RateCImag

/-!
# The limit on the imaginary axis: `rateC_imag_eq`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `rateC_imag_eq`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo cLiTwoExt)
open BlochWignerLobachevsky (Cl_2_neg)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- The growth rate in terms of the function `S` of the source. -/
theorem rateC_imag_eq {b : ℝ} (h : TopAngle b (saddle (b * I)).im)
    (hre : (saddle (b * I)).re = 0) : rateC (b * I) (saddle (b * I)) =
      (chernSimonsS (b * I) / (b * I + 2 * Real.pi * I)).re := by
  obtain ⟨a1, a2, a5, a6, a7, a3, a4⟩ := h.bounds
  norm_num at a1 a2 a3 a4
  set y := (saddle (b * I)).im with hy
  have e : saddle (b * I) = (y : ℂ) * I := by apply Complex.ext <;> simp [hre, hy]
  have hp : phiC (b * I) = ((y - 2 * Real.pi : ℝ) : ℂ) * I := by
    have : phiC (b * I) = saddle (b * I) - 2 * Real.pi * I := by rw [saddle]; ring
    rw [this, e]; push_cast; ring
  have hext : ∀ t : ℝ, Real.cos t ≠ 1 → cLiTwoExt (exp (t * I)) = cLiTwo (exp (t * I)) :=
    fun t ht => (QOU.MathlibExt.cLiTwo_eq_cLiTwoExt_of_norm_le_one
      (by rw [Complex.norm_exp_ofReal_mul_I])
      fun h1 => ht (by rw [← Complex.exp_ofReal_mul_I_re, h1, Complex.one_re])).symm
  have hc : ∀ t : ℝ, 0 < t → t < 2 * Real.pi → Real.cos t ≠ 1 := fun t t0 t1 h1 => by
    have := (Real.cos_eq_one_iff_of_lt_of_lt (by linarith) t1).1 h1
    linarith
  have s1 : chernSimonsS (b * I) = cLiTwo (exp ((-(y - b) : ℝ) * I)) -
      cLiTwo (exp ((y + b : ℝ) * I)) + ((b * (y - 2 * Real.pi) : ℝ) : ℂ) := by
    have f1 : exp (b * I - phiC (b * I)) = exp ((-(y - b) : ℝ) * I) := by
      rw [hp, ← Complex.exp_periodic (((-(y - b) : ℝ) : ℂ) * I)]; congr 1; push_cast; ring
    have f2 : exp (b * I + phiC (b * I)) = exp ((y + b : ℝ) * I) := by
      rw [hp, ← Complex.exp_periodic (b * I + _)]; congr 1; push_cast; ring
    rw [chernSimonsS, f1, f2, hext _ (by
      rw [Real.cos_neg]; exact hc _ (by linarith) (by linarith)),
      hext _ (hc _ (by linarith) (by linarith)), hp]
    push_cast; linear_combination -(b * (y - 2 * Real.pi) : ℂ) * I_sq
  have e2 : (chernSimonsS (b * I) / (b * I + 2 * Real.pi * I)).re =
      (chernSimonsS (b * I)).im / (2 * Real.pi + b) := by
    rw [show chernSimonsS (b * I) / (b * I + 2 * Real.pi * I) =
      (-(chernSimonsS (b * I) * I)) / ((2 * Real.pi + b : ℝ) : ℂ) by
        rw [show (b * I + 2 * Real.pi * I : ℂ) = ((2 * Real.pi + b : ℝ) : ℂ) * I by
          push_cast; ring, div_mul_eq_div_div, div_I]; ring, Complex.div_ofReal_re]
    simp
  rw [e2, e, rateC_imag, s1, Complex.add_im, Complex.sub_im, im_cLiTwo_exp, im_cLiTwo_exp,
    Cl_2_neg, Complex.ofReal_im]
  congr 1; ring

end MathlibExt.MurakamiYokota
