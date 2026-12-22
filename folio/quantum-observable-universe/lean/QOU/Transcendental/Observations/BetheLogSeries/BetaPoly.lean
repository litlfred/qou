import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `betaPoly`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 betaPoly
-/

namespace QOU.Observations.BetheLogSeries

open intervalIntegral

theorem betaPoly (k : ℕ) : ∀ m : ℕ,
    ∫ u in (0:ℝ)..1, u ^ m * (1 - u) ^ k
      = (m.factorial * k.factorial : ℝ) / (m + k + 1).factorial := by
  induction k with
  | zero =>
    intro m
    simp only [pow_zero, mul_one, integral_pow, one_pow, zero_pow (Nat.succ_ne_zero m), Nat.factorial_zero, Nat.cast_one, add_zero]
    rw [Nat.factorial_succ]; push_cast
    have : (m.factorial : ℝ) ≠ 0 := by positivity
    field_simp
    norm_num
  | succ k ih =>
    intro m
    have hsplit : (fun u : ℝ => u ^ m * (1 - u) ^ (k + 1))
        = fun u => u ^ m * (1 - u) ^ k - u ^ (m + 1) * (1 - u) ^ k := by
      funext u; ring
    rw [hsplit, integral_sub (by apply Continuous.intervalIntegrable; fun_prop)
      (by apply Continuous.intervalIntegrable; fun_prop), ih m, ih (m + 1)]
    have e1 : m + 1 + k + 1 = (m + k + 1) + 1 := by ring
    have e2 : m + (k + 1) + 1 = (m + k + 1) + 1 := by ring
    rw [e1, e2, Nat.factorial_succ (m + k + 1), Nat.factorial_succ m, Nat.factorial_succ k]
    push_cast
    have h1 : ((m + k + 1).factorial : ℝ) ≠ 0 := by positivity
    have h2 : ((m + k + 1 : ℕ) : ℝ) + 1 ≠ 0 := by positivity
    field_simp
    push_cast
    ring

end QOU.Observations.BetheLogSeries
