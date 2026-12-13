import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The finite-classical-limit premise for the Weinberg period, reduced to `sin² ≥ 0`

Bean `qou-mr0u`, F5 of the N-table re-sweep. The candidate period list is
`t = 4 + c h²` (`c ∈ {0, 1, 5/2}`) plus the Sweedler candidate
`t_S = 2 log(1/(Q - 1))/π` with `Q = q²`. Excluding `t_S` was recorded as needing the premise
"the period has a finite classical limit".

This file replaces that premise by two statements, one proved and one named:

* proved (`sin2_neg_of_period_large`, generic ordered field): in the cleared one-loop form
  `24 · A · s = 9 A - 109 t` (`A = α_EM⁻¹ > 0`, `s = sin²θ_W(M_Z)`), a period
  `109 t > 9 A` forces `s < 0`, impossible for a squared sine;
* proved (`sweedler_unbounded`, archimedean side): `t_S` exceeds every bound on every
  interval `(1, Q₀)`;
* named premise, NOT proved: the one-loop formula holds on the whole family `1 < Q ≤ Q₀`
  with `A` bounded there (`A ≤ B`). Under it, `t_S` gives `s < 0` somewhere on the family
  (`sweedler_excluded_on_family`).

So the remaining premise is uniformity in `q` of the period formula, not a classical limit.
-/

namespace QOU.StandardModel.WeinbergPeriodFiniteLimit

/-- Cleared one-loop boundary form: a large period forces a negative `sin²`. -/
theorem sin2_neg_of_period_large {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (A s t : K) (hA : 0 < A) (hform : 24 * A * s = 9 * A - 109 * t)
    (hbig : 9 * A < 109 * t) : s < 0 := by
  have h24 : 0 < 24 * A := by positivity
  have : 24 * A * s < 0 := by linarith
  by_contra hs
  push_neg at hs
  have : 0 ≤ 24 * A * s := mul_nonneg h24.le hs
  linarith

/-- The Sweedler period as a function of `Q = q²`. -/
noncomputable def tS (Q : ℝ) : ℝ := 2 * Real.log (1 / (Q - 1)) / Real.pi

/-- `t_S` is unbounded on every interval `(1, Q₀)`. -/
theorem sweedler_unbounded (M Q0 : ℝ) (hQ0 : 1 < Q0) :
    ∃ Q, 1 < Q ∧ Q < Q0 ∧ M < tS Q := by
  set L : ℝ := |M| * Real.pi / 2 + 1 with hL
  set ε : ℝ := min ((Q0 - 1) / 2) (Real.exp (-L)) with hε
  have hε0 : 0 < ε := lt_min (by linarith) (Real.exp_pos _)
  have hεQ : ε < Q0 - 1 := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hεe : ε ≤ Real.exp (-L) := min_le_right _ _
  refine ⟨1 + ε, by linarith, by linarith, ?_⟩
  have hsub : (1 + ε) - 1 = ε := by ring
  have hlog : L ≤ Real.log (1 / ε) := by
    rw [one_div, Real.log_inv]
    have : Real.log ε ≤ -L := by
      calc Real.log ε ≤ Real.log (Real.exp (-L)) := Real.log_le_log hε0 hεe
        _ = -L := Real.log_exp _
    linarith
  have hpi : 0 < Real.pi := Real.pi_pos
  unfold tS
  rw [hsub, lt_div_iff₀ hpi]
  have hM : M * Real.pi ≤ |M| * Real.pi := mul_le_mul_of_nonneg_right (le_abs_self M) hpi.le
  nlinarith [hlog, hM]

/-- Under the named uniformity premise (`A ≤ B` and the one-loop form on all of `(1, Q₀)`),
the Sweedler period forces `sin² < 0` somewhere on the family. -/
theorem sweedler_excluded_on_family (Q0 B : ℝ) (hQ0 : 1 < Q0)
    (A s : ℝ → ℝ) (hA : ∀ Q, 1 < Q → Q < Q0 → 0 < A Q ∧ A Q ≤ B)
    (hform : ∀ Q, 1 < Q → Q < Q0 → 24 * A Q * s Q = 9 * A Q - 109 * tS Q) :
    ∃ Q, 1 < Q ∧ Q < Q0 ∧ s Q < 0 := by
  obtain ⟨Q, h1, h2, hbig⟩ := sweedler_unbounded (9 * B / 109) Q0 hQ0
  refine ⟨Q, h1, h2, ?_⟩
  obtain ⟨hApos, hAB⟩ := hA Q h1 h2
  exact sin2_neg_of_period_large (A Q) (s Q) (tS Q) hApos (hform Q h1 h2) (by linarith)

end QOU.StandardModel.WeinbergPeriodFiniteLimit
