import QOU.Core.BracketCut
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup

/-!
# The archimedean half of `ζ`, primitive T1: `log Γ` at a non-integer index as a located cut

Archimedean step: T1 logGamma_mem_gammaCut

Primitive T1 of the transcendental strangulation strategy is **index continuation**: the
divided power `γ_a(ℓ) = ℓ^a / Γ(a + 1)` continued from `a ∈ ℕ` to non-integer `a`. Its only
analytic content is `Γ` at a non-integer argument. Bohr–Mollerup pins `Γ` as the unique
log-convex interpolation of the factorials; the uniqueness proof (Mathlib's `BohrMollerup`)
runs through two-sided bounds at every level `n`, by Gauss's product

`G_n(x) = x log n + log n! − Σ_{m ≤ n} log (x + m)`  (`BohrMollerup.logGammaSeq`),

`G_n(x) ≤ log Γ(x) ≤ G_n(x) + x (log (n+1) − log n)`  for `0 < x ≤ 1`, `n ≥ 1`.

This file reads those bounds as a **located cut** (`gammaCut`, built with
`QOU.Core.BracketCut.bracketCut`) with the explicit modulus `x/(n+1) ≤ ε`
(`located_gammaCut`), and states the one archimedean fact: `log Γ(x)` lies in it
(`logGamma_mem_gammaCut`).

Scope. Bohr–Mollerup's *uniqueness* and Carlson's theorem use completeness of `ℝ`; the cut
form keeps the value with its modulus and needs no uniqueness theorem, because a located cut
contains at most one point (`Cut.Located.eq_of_contains`). The probes `G_n(x)` are themselves
finite sums of logarithms of rationals, i.e. T2 evaluations; this file does not re-cut them.

Part of the transcendental strangulation strategy (T1 index continuation, T2 archimedean
evaluation of a divided-power series, T3 geometric/measure step); speculations remark
`rem:rh-adelic-split`.

Sorry-free, axiom-free.
-/

namespace QOU.Transcendental.Zeta.ArchimedeanGammaCut

open QOU.Core.LawvereCut QOU.Core.BracketCut
open Real

/-- Lower bracket at level `n + 1`: Gauss's product in log form. -/
noncomputable def gammaLo (x : ℝ) (n : ℕ) : ℝ := BohrMollerup.logGammaSeq x (n + 1)

/-- Upper bracket at level `n + 1`. -/
noncomputable def gammaHi (x : ℝ) (n : ℕ) : ℝ :=
  BohrMollerup.logGammaSeq x (n + 1) + x * (log ((n + 1 : ℕ) + 1) - log ((n + 1 : ℕ) : ℝ))

/-- `log Γ` satisfies `f (y + 1) = f y + log y` on `y > 0`. -/
lemma logGamma_feq {y : ℝ} (hy : 0 < y) :
    (log ∘ Gamma) (y + 1) = (log ∘ Gamma) y + log y := by
  simp only [Function.comp_apply, Gamma_add_one hy.ne']
  rw [log_mul hy.ne' (Gamma_pos_of_pos hy).ne', add_comm]

/-- **T1: `log Γ(x)` lies in every Gauss bracket** (`0 < x ≤ 1`). -/
theorem logGamma_mem_brackets {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) (n : ℕ) :
    gammaLo x n ≤ log (Gamma x) ∧ log (Gamma x) ≤ gammaHi x n := by
  have hf1 : (log ∘ Gamma) 1 = 0 := by simp
  have hlo := BohrMollerup.ge_logGammaSeq convexOn_log_Gamma (@logGamma_feq) hx
    (Nat.succ_ne_zero n)
  have hhi := BohrMollerup.le_logGammaSeq convexOn_log_Gamma (@logGamma_feq) hx hx1 (n + 1)
  rw [hf1] at hlo hhi
  simp only [Function.comp_apply] at hlo hhi
  refine ⟨by unfold gammaLo; linarith, ?_⟩
  unfold gammaHi
  push_cast at hhi ⊢
  linarith

/-- The Gauss/Bohr–Mollerup cut of `log Γ(x)`. -/
noncomputable def gammaCut {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) : Cut ℝ :=
  bracketCut (gammaLo x) (gammaHi x) (bracket_ev_of_mem (logGamma_mem_brackets hx hx1))

/-- **T1, the archimedean step**: `log Γ(x)` is contained in the cut. -/
theorem logGamma_mem_gammaCut {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) :
    (gammaCut hx hx1).Contains (log (Gamma x)) :=
  (contains_bracketCut_iff _ _ _ _).2 (logGamma_mem_brackets hx hx1)

/-- **The cut is located**, with modulus: the bracket at level `n + 1` has width at most
`x / (n + 1)`. -/
theorem located_gammaCut {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) : (gammaCut hx hx1).Located := by
  refine located_bracketCut _ _ _ ?_
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n, ?_⟩
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hlog : log (((n + 1 : ℕ) : ℝ) + 1) - log ((n + 1 : ℕ) : ℝ) ≤ 1 / ((n : ℝ) + 1) := by
    push_cast
    rw [← log_div (by positivity) hn1.ne']
    refine (log_le_sub_one_of_pos (by positivity)).trans (le_of_eq ?_)
    field_simp
    ring
  have hlog0 : 0 ≤ log (((n + 1 : ℕ) : ℝ) + 1) - log ((n + 1 : ℕ) : ℝ) := by
    push_cast
    rw [sub_nonneg]
    exact log_le_log hn1 (by linarith)
  show gammaHi x n - gammaLo x n ≤ ε
  unfold gammaHi gammaLo
  have : x * (log (((n + 1 : ℕ) : ℝ) + 1) - log ((n + 1 : ℕ) : ℝ)) ≤ 1 / ((n : ℝ) + 1) :=
    calc _ ≤ 1 * (log (((n + 1 : ℕ) : ℝ) + 1) - log ((n + 1 : ℕ) : ℝ)) :=
          mul_le_mul_of_nonneg_right hx1 hlog0
      _ ≤ 1 / ((n : ℝ) + 1) := by rw [one_mul]; exact hlog
  linarith

end QOU.Transcendental.Zeta.ArchimedeanGammaCut
