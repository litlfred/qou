import HeckeTemperleyLieb.ChannelRangeGrowthClass
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Archimedean `ℝ` Specializations for `ChannelRangeGrowthClass`

Instantiates the ordered-field growth-class and rate-pinning theorems of
`HeckeTemperleyLieb.ChannelRangeGrowthClass` at `Real.exp` and `Real.log`.

Archimedean step: T2 tree_threshold_iff_real (`Real.exp`/`Real.log` instantiate the ordered-field threshold).
-/

namespace QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal

open QOU.Hecke.ChannelRangeGrowthClass

/-- Real Yukawa tree criterion: `(d - 1) * exp(-μ) < 1 ↔ log(d - 1) < μ` for `1 < d`. -/
theorem tree_threshold_iff_real {d μ : ℝ} (hd : 1 < d) :
    (d - 1) * Real.exp (-μ) < 1 ↔ Real.log (d - 1) < μ :=
  tree_threshold_iff Real.log (Real.exp (-μ)) hd (Real.exp_pos (-μ))
    (fun _ _ hx hy => Real.log_mul (ne_of_gt hx) (ne_of_gt hy))
    (fun _ hx => Real.log_neg_iff hx)
    (Real.log_exp (-μ))

/-- At zero real Yukawa decay `μ = 0`, all `n(n - 1)/2` pairs contribute with weight `exp(0) = 1`. -/
theorem massless_pair_sum_real (n : ℕ) :
    (n * (n - 1) : ℝ) / 2 * Real.exp (-0 : ℝ) = (n * (n - 1) : ℝ) / 2 := by
  simp

/-- Real logarithmic rate-sum pinning: `bpp * bnn = 1 / t²` implies `-log bpp + -log bnn = 2 log t`. -/
theorem rate_sum_pinned_real {bpp bnn t : ℝ} (hpp : 0 < bpp) (hnn : 0 < bnn)
    (ht : 0 < t) (h : bpp * bnn = 1 / t ^ 2) :
    -Real.log bpp + -Real.log bnn = 2 * Real.log t :=
  rate_sum_pinned Real.log Real.log_one
    (fun _ _ hx hy => Real.log_mul (ne_of_gt hx) (ne_of_gt hy))
    hpp hnn ht h

end QOU.Transcendental.HeckeTemperleyLieb.ChannelRangeGrowthClassReal
