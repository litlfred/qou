import QOU.Transcendental.MathlibExt.Polylog.Sign.RePolylogNegOfReNonpos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The sign of the single-valued polylogarithm

For a weight `m ≥ 2` put `L_m(z) = ∑_{r<m} (-log|z|)^r / r! · Li_{m-r}(z)` on the closed unit
disc. For even `m` the Bloch–Wigner–Ramakrishnan function `D_m` is `Im L_m`, continued to the
whole plane by `D_m(1/z) = -D_m(z)` (Zagier 1990, §1). For odd `m` it is `Re L_m`, up to a power
of `log|z|`, so on the unit circle it is `Re Li_m`.

* **Even weight.** `D_m(z) > 0` on the upper half plane, so `D_m(z) ≠ 0` exactly when `z` is not
  real (`blochRamakrishnan_pos`, `blochRamakrishnan_ne_zero_iff`). `Im Li_0(z) = Im z / |1 - z|²`
  is positive, and `u · d/du Im Li_{s+1}(uz) = Im Li_s(uz)` carries positivity from each weight to
  the next along the radius. In `L_m` every coefficient `(-log|z|)^r / r!` is non-negative.
* **Odd weight.** `θ ↦ Re Li_m(e^{iθ})` is strictly decreasing on `[0, π]`, because its derivative
  is `-Im Li_{m-1}(e^{iθ})`. It is positive while `cos θ > 1/4`, since `|Li_m(z) - z| ≤ 1/4`, and
  negative at `i`, since `2 Re Li_m(i) = 2^{1-m} Li_m(-1)`. So it has exactly one zero, in
  `[arccos (1/4), π/2)` (`exists_re_polylog_circle_zero`).

The proof is one step per module in the `Sign/` chain. This file collects the statement.

Archimedean step: T2 polylog_sign

-- Ref: [zagier1990] DOI 10.1007/BF01453591
-/

namespace Polylog
open Complex

/-- **Sign of the single-valued polylogarithm.** In weight `m ≥ 2` the function `D_m` is positive
on the upper half plane, negative on the lower one, and vanishes exactly on the real line. In weight `m ≥ 3` the function
`θ ↦ Re Li_m(e^{iθ})` on `[0, π]` is positive before one angle `θ₀ ∈ [arccos (1/4), π/2)`, zero
there, and negative after it; in particular it is positive at the primitive sixth root of unity
and at `e^{2πi/5}`, and negative at `e^{4πi/5}` and at `i`. -/
theorem polylog_sign {m : ℕ} :
    (2 ≤ m → ∀ z : ℂ, (0 < z.im → 0 < blochRamakrishnan m z) ∧
      (z.im < 0 → blochRamakrishnan m z < 0) ∧ (blochRamakrishnan m z ≠ 0 ↔ z.im ≠ 0)) ∧
    (3 ≤ m →
      (∃ θ ∈ Set.Ico (Real.arccos (1 / 4)) (Real.pi / 2), ∀ t ∈ Set.Icc 0 Real.pi,
        ((0 < (polylog m (exp (t * I))).re ↔ t < θ) ∧
          ((polylog m (exp (t * I))).re = 0 ↔ t = θ))) ∧
      0 < (polylog m (exp ((Real.pi / 3 : ℝ) * I))).re ∧
      0 < (polylog m (exp ((2 * (Real.pi / 5) : ℝ) * I))).re ∧
      (polylog m (exp ((2 * (2 * (Real.pi / 5)) : ℝ) * I))).re < 0 ∧
      (polylog m I).re < 0) := by
  have h5 : Real.cos (2 * (Real.pi / 5)) = (Real.sqrt 5 - 1) / 4 := by
    have h : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
    rw [Real.cos_two_mul, Real.cos_pi_div_five]
    linear_combination h / 8
  have h2 : (2 : ℝ) < Real.sqrt 5 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h3 : Real.sqrt 5 < 3 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨fun hm z => ⟨blochRamakrishnan_pos hm, fun h => ?_, blochRamakrishnan_ne_zero_iff hm z⟩,
    fun hm => ⟨exists_re_polylog_circle_zero hm, ?_, ?_, ?_, re_polylog_I_neg hm⟩⟩
  · have := blochRamakrishnan_pos hm (z := starRingEnd ℂ z) (by simpa using h)
    rw [blochRamakrishnan_conj] at this
    linarith
  · refine re_polylog_pos_of_quarter_lt hm (norm_exp_ofReal_mul_I _).le ?_
    rw [exp_ofReal_mul_I_re, Real.cos_pi_div_three]; norm_num
  · refine re_polylog_pos_of_quarter_lt hm (norm_exp_ofReal_mul_I _).le ?_
    rw [exp_ofReal_mul_I_re, h5]; linarith
  · refine re_polylog_neg_of_re_nonpos hm (norm_exp_ofReal_mul_I _) ?_
    rw [exp_ofReal_mul_I_re, Real.cos_two_mul, h5]
    nlinarith

end Polylog
