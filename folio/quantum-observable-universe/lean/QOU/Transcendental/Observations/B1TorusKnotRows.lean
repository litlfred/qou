import QOU.Transcendental.Observations.PeriodWeight
import QOU.Observations.B1TorusKnotRowsTheorem
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The torus-knot rows of the depth correspondence

Compiled formalisation of `prop:b1-torus-knot-rows-theorem`. Three cited theorems enter as named
hypotheses on the functions `vol`, `cs` and `kashaev`: the volume of a Seifert-fibred complement is
`0`, the Chern–Simons value on the component of `k` is `csCoeff p q k · π²` modulo `π²ℤ`, and the
Kashaev invariant of a torus knot has no exponential growth. The placement of the values in the weight filtration is proved.

Archimedean step: T1 b1_torus_knot_rows
-/

namespace QOU.AppendixSurreals.B1TorusKnotRowsTheorem

open QOU.AppendixSurreals.PeriodWeight QOU.WeightFiltration Complex

/-- **The torus-knot rows.** For coprime `p, q ≥ 2`: the volume lies in every step of the period
filtration; on every component of irreducible characters, every representative of the Chern–Simons
value is a product of two periods of weight `1`, so it lies in step `2`; on the component of `1` it
is non-zero; and the growth rate of the Kashaev invariant is the volume. -/
theorem b1_torus_knot_rows (vol : ℕ → ℕ → ℝ) (cs : ℕ → ℕ → ℕ → ℝ)
    (kashaev : ℕ → ℕ → ℕ → ℂ)
    (vol_eq_zero : ∀ p q, p.Coprime q → 2 ≤ p → 2 ≤ q → vol p q = 0)
    (cs_eq : ∀ p q k, p.Coprime q → 2 ≤ p → 2 ≤ q → k < p * q → ¬ p ∣ k → ¬ q ∣ k →
      ∃ l : ℤ, cs p q k = ((csCoeff p q k + l : ℚ) : ℝ) * Real.pi ^ 2)
    (kashaev_growth : ∀ p q, p.Coprime q → 2 ≤ p → 2 ≤ q →
      Filter.Tendsto (fun N : ℕ => 2 * Real.pi / N * Real.log ‖kashaev p q N‖) Filter.atTop (nhds 0))
    (p q : ℕ) (hpq : p.Coprime q) (hp : 2 ≤ p) (hq : 2 ≤ q) :
    (∀ n, (vol p q : ℂ) ∈ periodStep n) ∧
    (∀ k < p * q, ¬ p ∣ k → ¬ q ∣ k → ∀ m : ℤ,
      (∃ u ∈ periodStep 1, ∃ v ∈ periodStep 1, ((cs p q k + m * Real.pi ^ 2 : ℝ) : ℂ) = u * v) ∧
      ((cs p q k + m * Real.pi ^ 2 : ℝ) : ℂ) ∈ periodStep 2) ∧
    (∀ m : ℤ, cs p q 1 ≠ m * Real.pi ^ 2) ∧
    Filter.Tendsto (fun N : ℕ => 2 * Real.pi / N * Real.log ‖kashaev p q N‖) Filter.atTop
      (nhds (vol p q)) := by
  have hv := vol_eq_zero p q hpq hp hq
  refine ⟨fun n => ?_, fun k hk hpk hqk m => ?_, fun m h => ?_, ?_⟩
  · rw [hv, ofReal_zero]; exact (periodStep n).zero_mem
  · obtain ⟨l, hl⟩ := cs_eq p q k hpq hp hq hk hpk hqk
    have hu := (periodStep 1).smul_mem (-(csCoeff p q k + l + m)) pi_I_mem_periodStep_one
    have h : ((cs p q k + m * Real.pi ^ 2 : ℝ) : ℂ) =
        (-(csCoeff p q k + l + m)) • ((Real.pi : ℂ) * I) * ((Real.pi : ℂ) * I) := by
      rw [hl, Algebra.smul_def, eq_ratCast]
      push_cast
      linear_combination ((csCoeff p q k + l + m) * (Real.pi : ℂ) ^ 2) * I_sq
    exact ⟨⟨_, hu, _, pi_I_mem_periodStep_one, h⟩, h ▸ mul_mem_step hu pi_I_mem_periodStep_one⟩
  · obtain ⟨l, hl⟩ := cs_eq p q 1 hpq hp hq (by nlinarith) (by simp; omega) (by simp; omega)
    rw [hl] at h
    have h' := mul_right_cancel₀ (pow_ne_zero 2 Real.pi_ne_zero) h
    refine csCoeff_one_ne_int hp hq (m - l) ?_
    have : csCoeff p q 1 + l = m := by exact_mod_cast h'
    push_cast
    linear_combination this
  · rw [hv]; exact kashaev_growth p q hpq hp hq

end QOU.AppendixSurreals.B1TorusKnotRowsTheorem
