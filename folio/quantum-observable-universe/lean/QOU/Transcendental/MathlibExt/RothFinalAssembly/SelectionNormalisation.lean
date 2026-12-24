import QOU.Transcendental.MathlibExt.RothFinalAssembly.LogPowLeLog

/-!
# `RothFinalAssembly`, step 2 of 3: `selection_normalisation`

Split from `QOU.Transcendental.MathlibExt.RothFinalAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.RothFinalAssembly`. Names and namespaces are unchanged.

Archimedean step: `selection_normalisation`
-/

set_option autoImplicit false

open NumberField Finset
namespace MvPolynomial
section Logs

/-- **The normalisation slack is `1/k`.**  `rothDegrees_log_bounds` is two-sided to within
`log H_h`, and the selection's `(H h)^k ≤ N` bounds that by `(1/k)·log N`.  So the degrees satisfy
`(1 − η)·log N ≤ r_h·log H_h ≤ (1 + η)·log N` with `η = 1/k`, uniformly in `h` — which is what
`hT` and `hL'` need, and neither can get from a one-sided estimate. -/
theorem selection_normalisation {m : ℕ} (H : Fin m → ℕ) (N k : ℕ) (hN : N ≠ 0)
    (hH : ∀ h, 2 ≤ H h) (hk : 0 < k) (hpow : ∀ h, (H h) ^ k ≤ N) (h : Fin m) :
    (rothDegrees H N h : ℝ) * Real.log (H h) ≤ (1 + 1 / (k : ℝ)) * Real.log N
      ∧ (1 - 1 / (k : ℝ)) * Real.log N ≤ (rothDegrees H N h : ℝ) * Real.log (H h) := by
  have hkR : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk
  have hstep : Real.log (H h) ≤ (1 / (k : ℝ)) * Real.log N := by
    have hle := log_pow_le_log (hH h) (hpow h)
    rw [one_div, inv_mul_eq_div, le_div_iff₀ hkR]
    linarith
  obtain ⟨hlow, hhigh⟩ := rothDegrees_log_bounds H N hN hH h
  constructor
  · calc (rothDegrees H N h : ℝ) * Real.log (H h) ≤ Real.log N + Real.log (H h) := hhigh
      _ ≤ Real.log N + (1 / (k : ℝ)) * Real.log N := by linarith
      _ = (1 + 1 / (k : ℝ)) * Real.log N := by ring
  · calc (1 - 1 / (k : ℝ)) * Real.log N = Real.log N - (1 / (k : ℝ)) * Real.log N := by ring
      _ ≤ Real.log N - Real.log (H h) := by linarith
      _ ≤ (rothDegrees H N h : ℝ) * Real.log (H h) := hlow

end Logs
end MvPolynomial
