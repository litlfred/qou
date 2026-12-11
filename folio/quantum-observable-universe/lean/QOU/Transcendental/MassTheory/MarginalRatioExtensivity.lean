import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.MarginalRatioExtensivity

/-!
# Marginal-ratio criteria for extensivity — and why "ratios rising to 1" proves nothing: the archimedean step

The algebraic part of this module lives in `QOU.Core.MarginalRatioExtensivity` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `logRatio_linear_in_bonds` (kept with it, because their statements or proofs are analytic or use it: `one_sub_cex`, `cex_strictMono`, `cex_prodUpTo`, `ratio_rising_to_one_insufficient`, `logRatio_independent_of_growth`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 logRatio_linear_in_bonds
-/

namespace QOU.MassTheory.MarginalRatio

open Finset

/-- `1 - cex k = 1/(k+2)`, so the gaps to 1 are the harmonic tail — **not
summable**, which is precisely why the product still dies. -/
lemma one_sub_cex (k : ℕ) : 1 - cex k = 1 / ((k : ℝ) + 2) := by
  unfold cex
  have h : ((k : ℝ) + 2) ≠ 0 := by positivity
  field_simp
  ring

/-- Strictly increasing, proved through the `1 - 1/(k+2)` form rather than by a
cross-multiplication lemma, whose name has moved between Mathlib versions. -/
lemma cex_strictMono : StrictMono cex := by
  intro a b hab
  have ha : (0:ℝ) < (a : ℝ) + 2 := by positivity
  have hab' : ((a : ℝ) + 2) < ((b : ℝ) + 2) := by
    have : (a : ℝ) < (b : ℝ) := by exact_mod_cast hab
    linarith
  have hrec : 1 / ((b : ℝ) + 2) < 1 / ((a : ℝ) + 2) :=
    one_div_lt_one_div_of_lt ha hab'
  have ea := one_sub_cex a
  have eb := one_sub_cex b
  linarith

/-- The partial products telescope exactly: `∏_{i<n} (i+1)/(i+2) = 1/(n+1)`. -/
theorem cex_prodUpTo (n : ℕ) : prodUpTo cex n = 1 / ((n : ℝ) + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [prodUpTo_succ, ih, cex]
      have h1 : ((n : ℝ) + 1) ≠ 0 := by positivity
      have h2 : ((n : ℝ) + 2) ≠ 0 := by positivity
      push_cast
      field_simp
      ring

/-- **The refutation.** There is a ratio sequence that is strictly increasing,
lies strictly in `(0,1)`, has `1 - r k → 0`, and whose partial products are
`1/(n+1)` — hence tend to `0`. So "the ratios rise monotonically toward 1"
does **not** license "the marginal converges to a nonzero limit".

This is stated as an explicit existential so it can be cited as the reason that
inference is unavailable, rather than re-derived each time. -/
theorem ratio_rising_to_one_insufficient :
    ∃ r : ℕ → ℝ,
      StrictMono r ∧
      (∀ k, 0 < r k) ∧
      (∀ k, r k < 1) ∧
      (∀ k, 1 - r k = 1 / ((k : ℝ) + 2)) ∧
      (∀ n, prodUpTo r n = 1 / ((n : ℝ) + 1)) := by
  refine ⟨cex, cex_strictMono, cex_pos, cex_lt_one, one_sub_cex, cex_prodUpTo⟩

/-- The log-ratio of free to bonded trace is **exactly linear in the bond
count**, with slope `-log f`. This is the derivation behind the corpus's
"the extensive invariant is the log-ratio". -/
theorem logRatio_linear_in_bonds {g f : ℝ} (hg : 0 < g) (hf : 0 < f) (b : ℕ) :
    Real.log (g ^ (b + 1) / (g ^ (b + 1) * f ^ b)) = -(b : ℝ) * Real.log f := by
  have hgb : (0:ℝ) < g ^ (b + 1) := pow_pos hg (b + 1)
  have hfb : (0:ℝ) < f ^ b := pow_pos hf b
  have hrw : g ^ (b + 1) / (g ^ (b + 1) * f ^ b) = (f ^ b)⁻¹ := by
    field_simp
  rw [hrw, Real.log_inv, Real.log_pow]
  ring

/-- **The mechanism.** The log-ratio is independent of the free-trace growth
`g`: it cancels between numerator and denominator. The difference channel of §6
cannot cancel it, which is exactly why that one is never extensive and this one
always is. -/
theorem logRatio_independent_of_growth {g₁ g₂ f : ℝ}
    (hg₁ : 0 < g₁) (hg₂ : 0 < g₂) (hf : 0 < f) (b : ℕ) :
    Real.log (g₁ ^ (b + 1) / (g₁ ^ (b + 1) * f ^ b))
      = Real.log (g₂ ^ (b + 1) / (g₂ ^ (b + 1) * f ^ b)) := by
  rw [logRatio_linear_in_bonds hg₁ hf b, logRatio_linear_in_bonds hg₂ hf b]

end QOU.MassTheory.MarginalRatio
