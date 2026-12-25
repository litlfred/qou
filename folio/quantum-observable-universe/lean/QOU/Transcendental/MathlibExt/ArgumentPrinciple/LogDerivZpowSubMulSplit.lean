import QOU.Transcendental.MathlibExt.ArgumentPrinciple

/-!
# `ArgumentPrinciple`, step 2 of 9: `logDeriv_zpow_sub_mul_split`

Split from `QOU.Transcendental.MathlibExt.ArgumentPrinciple` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logDeriv_zpow_sub_mul_split
-/

open Filter Topology Complex

namespace ArgumentPrinciple

/-- **Log-derivative split at a zero/pole (brick 1).** If `f = (·−w)^n · g` locally
with `g` differentiable and nonvanishing at `z` and `z ≠ w`, then the logarithmic
derivative splits into the simple-pole part `n·(z−w)⁻¹` and the analytic part
`logDeriv g`. Pure `logDeriv` algebra — sorry-free. -/
lemma logDeriv_zpow_sub_mul_split {g : ℂ → ℂ} {w z : ℂ} {n : ℤ}
    (hz : z ≠ w) (hg : DifferentiableAt ℂ g z) (hgz : g z ≠ 0) :
    logDeriv (fun ζ => (ζ - w) ^ n * g ζ) z = (n : ℂ) * (z - w)⁻¹ + logDeriv g z := by
  have hzw : z - w ≠ 0 := sub_ne_zero.2 hz
  have hdf : DifferentiableAt ℂ (fun ζ => ζ - w) z := (differentiableAt_id).sub_const w
  have hdpow : DifferentiableAt ℂ (fun ζ => (ζ - w) ^ n) z := hdf.zpow (Or.inl hzw)
  have hpne : ((z - w) ^ n) ≠ 0 := zpow_ne_zero n hzw
  rw [logDeriv_fun_mul z hpne hgz hdpow hg]
  congr 1
  rw [logDeriv_fun_zpow hdf n]
  have h2 : logDeriv (fun ζ => ζ - w) z = (z - w)⁻¹ := by
    rw [logDeriv_apply]
    have hd1 : deriv (fun ζ : ℂ => ζ - w) z = 1 :=
      ((hasDerivAt_id z).sub_const w).deriv
    rw [hd1, one_div]
  rw [h2]

end ArgumentPrinciple
