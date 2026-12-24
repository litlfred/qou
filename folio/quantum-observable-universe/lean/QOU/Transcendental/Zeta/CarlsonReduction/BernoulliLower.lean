import QOU.Transcendental.Zeta.CarlsonReduction.ZetaNegEqOfInterpolation

/-!
# `CarlsonReduction`, step 9 of 11: `bernoulli_lower`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T3 bernoulli_lower
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction
open Complex Filter Topology

/-! ## The naive form fails: `ζ(−s)` itself is not of exponential type -/

theorem bernoulli_lower {k : ℕ} (hk : k ≠ 0) :
    ((2 * k).factorial : ℝ) ≤ 2 ^ (2 * k - 1) * Real.pi ^ (2 * k) * |(bernoulli (2 * k) : ℝ)| := by
  have hs := hasSum_zeta_nat hk
  have h1 : (1 : ℝ) ≤ (-1 : ℝ) ^ (k + 1) * (2 : ℝ) ^ (2 * k - 1) * Real.pi ^ (2 * k) *
      bernoulli (2 * k) / (2 * k).factorial := by
    have := le_hasSum hs 1 (fun j _ => by positivity)
    simpa using this
  have hf : (0 : ℝ) < (2 * k).factorial := by positivity
  rw [le_div_iff₀ hf, one_mul] at h1
  refine h1.trans ?_
  calc (-1 : ℝ) ^ (k + 1) * 2 ^ (2 * k - 1) * Real.pi ^ (2 * k) * bernoulli (2 * k)
      ≤ |(-1 : ℝ) ^ (k + 1) * 2 ^ (2 * k - 1) * Real.pi ^ (2 * k) * bernoulli (2 * k)| :=
        le_abs_self _
    _ = _ := by
        rw [abs_mul, abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
          abs_of_pos (by positivity : (0 : ℝ) < 2 ^ (2 * k - 1)),
          abs_of_pos (by positivity : (0 : ℝ) < Real.pi ^ (2 * k))]

end QOU.Transcendental.Zeta.CarlsonReduction
