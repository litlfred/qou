import QOU.Core.AlgebraicRootCut
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# QOU.Transcendental.Realisation.AlgebraicRootRealisation — the isolated root is a root

Bean `qou-tnz2`; owner 2026-12-04 21:56Z (algebraic numbers as solutions of
algebraic equations, reached by root isolation). The real point of
`rootCut P a b` is a root of `P` (`eval_realise_rootCut`). This is the
intermediate-value step: both ends of the isolating intervals converge to the
real point, `P(aₙ)·P(bₙ) ≤ 0` at every stage, so `P(x)² ≤ 0` in the limit.

Archimedean step: T2 eval_realise_rootCut

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Realisation.AlgebraicRootRealisation

open QOU.Core.LawvereCut QOU.Core.AlgebraicRootCut
open QOU.Transcendental.Realisation.CutRealisation Filter Topology Polynomial

variable (P : ℚ[X]) {a b : ℚ}

/-- Both ends of the isolating intervals converge to the real point. -/
theorem tendsto_ends (hab : a ≤ b) :
    Tendsto (fun n => ((interval P a b n).1 : ℝ)) atTop (𝓝 (realise (rootCut P hab) (rootCut_located P hab))) ∧
    Tendsto (fun n => ((interval P a b n).2 : ℝ)) atTop (𝓝 (realise (rootCut P hab) (rootCut_located P hab))) := by
  set x := realise (rootCut P hab) (rootCut_located P hab)
  have hs := realise_spec (rootCut P hab) (rootCut_located P hab)
  have hl : ∀ n, ((interval P a b n).1 : ℝ) ≤ x := fun n => hs.1 _ ⟨n, le_rfl⟩
  have hu : ∀ n, x ≤ ((interval P a b n).2 : ℝ) := fun n => hs.2 _ ⟨n, le_rfl⟩
  have hw : ∀ n, ((interval P a b n).2 : ℝ) - (interval P a b n).1 = ((b - a : ℚ) : ℝ) * (1 / 2) ^ n := by
    intro n
    have := (interval_props P hab n).2
    rw [← Rat.cast_sub, this]
    push_cast
    rw [one_div, inv_pow, div_eq_mul_inv]
  have hw0 : Tendsto (fun n : ℕ => ((b - a : ℚ) : ℝ) * (1 / 2 : ℝ) ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num)).const_mul ((b - a : ℚ) : ℝ)
  constructor
  · have h1 : Tendsto (fun n => x - ((b - a : ℚ) : ℝ) * (1 / 2) ^ n) atTop (𝓝 x) := by
      simpa using hw0.const_sub x
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le h1 tendsto_const_nhds (fun n => ?_) hl
    have := hu n; have := hw n; simp only; linarith
  · have h1 : Tendsto (fun n => x + ((b - a : ℚ) : ℝ) * (1 / 2) ^ n) atTop (𝓝 x) := by
      simpa using hw0.const_add x
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h1 hu (fun n => ?_)
    have := hl n; have := hw n; simp only; linarith

/-- **The isolated root is a root.** -/
theorem eval_realise_rootCut (hab : a ≤ b) (hs : P.eval a * P.eval b ≤ 0) :
    (P.map (algebraMap ℚ ℝ)).eval (realise (rootCut P hab) (rootCut_located P hab)) = 0 := by
  set Q := P.map (algebraMap ℚ ℝ)
  set x := realise (rootCut P hab) (rootCut_located P hab)
  obtain ⟨h1, h2⟩ := tendsto_ends P hab
  have hc := Q.continuous.tendsto x
  have hprod : Tendsto (fun n => Q.eval ((interval P a b n).1 : ℝ) * Q.eval ((interval P a b n).2 : ℝ))
      atTop (𝓝 (Q.eval x * Q.eval x)) := (hc.comp h1).mul (hc.comp h2)
  have hle : ∀ n, Q.eval ((interval P a b n).1 : ℝ) * Q.eval ((interval P a b n).2 : ℝ) ≤ 0 := by
    intro n
    have key : ∀ q : ℚ, Q.eval (q : ℝ) = ((P.eval q : ℚ) : ℝ) := fun q => by
      simp only [Q, eval_map]
      exact Polynomial.eval₂_at_apply (algebraMap ℚ ℝ) q
    rw [key, key]
    exact_mod_cast interval_sign P hs n
  have := le_of_tendsto' hprod hle
  nlinarith [mul_self_nonneg (Q.eval x)]

end QOU.Transcendental.Realisation.AlgebraicRootRealisation
