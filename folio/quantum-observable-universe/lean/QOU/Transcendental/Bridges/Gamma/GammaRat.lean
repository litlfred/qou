import QOU.Core.GammaStep
import QOU.Transcendental.Realisation.AgreeRealisation
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta

/-!
# QOU.Transcendental.Bridges.Gamma.GammaRat — `Real.Gamma` names the Gauss-product cut

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout: one ℝ
realisation, named bridges, everything else on cuts"): a naming bridge, isolated in
`QOU/Transcendental/Bridges/`, one file per function. Γ at rationals is its own
family (`Bridges/Gamma/`). The governing conjecture of the family is
**Rohrlich–Lang** (all multiplicative relations among the `Γ(a/N)` come from the
standard ones); Chudnovsky's algebraic independence of `π, Γ(1/3)` and of
`π, Γ(1/4)` are proved cases. None of them is used or assumed here. Only another
bridge or the root imports this file.

Human statements:
* for every rational `x = p/q > 0`, Mathlib's `Real.Gamma x` is the real point of the
  located cut of the Gauss products `nˣ n!/(x(x+1)⋯(x+n))` at `n = (i+1)^q`, which are
  rational because `nˣ = (i+1)ᵖ` (`gamma_eq_value`);
* for `0 < x ≤ 1` the error after stage `i` is at most `1/(i+1)`
  (`abs_Gamma_sub_stage_le`);
* the functional equation `Γ(x+1) = xΓ(x)` at rational `x > 0` is the transport of the
  cut statement `gammaStep_add_one_agree` (`Gamma_add_one_of_cuts`); Mathlib's
  `Real.Gamma_add_one` is not used for it.

The stages, the rate (by AM–GM only) and the functional equation on cuts are algebraic
and live in `QOU.Core.GammaStep`. The proof here compares two limits of one rational
sequence: Euler's limit formula `Real.GammaSeq_tendsto_Gamma` along `n = (i+1)^q`, and
`tendsto_realise`.

Archimedean step: T2 gamma_eq_value

No `sorry`, no axiom, no empirical input.

Archimedean step: T3 `gamma_eq_value`. The remaining 2 statement(s) of this file are one per module in the `GammaRat/` chain; import `QOU.Transcendental.Bridges.Gamma.GammaRat.GammaAddOneOfCuts` for all of them.

-/

namespace QOU.Transcendental.Bridges.Gamma.GammaRat

open QOU.Core.GammaStep QOU.Core.ArchimedeanStep QOU.Core.Atlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.AgreeRealisation Filter Finset Nat

/-- **Bridge.** For rational `x = p/q > 0`, `Real.Gamma x` is the value of the
Gauss-product cut `gammaStep x p q`; its stages are `Real.GammaSeq x ((i+1)^q)`. -/
theorem gamma_eq_value (x : ℚ) (p q : ℕ) (hx : 0 < x) (hq : 0 < q)
    (hqx : (q : ℚ) * x = p) : Real.Gamma x = value (gammaStep x p q hx hq hqx) := by
  have hx' : (0 : ℝ) < x := by exact_mod_cast hx
  -- `gaussQ x n = n!/(x(x+1)⋯(x+n))`
  have hQ : ∀ n : ℕ, (gaussQ x n : ℝ) = n ! / ∏ j ∈ range (n + 1), ((x : ℝ) + j) := by
    intro n
    induction n with
    | zero => simp [gaussQ]
    | succ n ih =>
      rw [gaussQ, Rat.cast_mul, ih, Finset.prod_range_succ _ (n + 1), Nat.factorial_succ]
      push_cast
      have h1 : (0 : ℝ) < ∏ j ∈ range (n + 1), ((x : ℝ) + j) :=
        Finset.prod_pos fun j _ => by positivity
      have h2 : (0 : ℝ) < (x : ℝ) + (n + 1) := by positivity
      field_simp
  -- the stages are Euler's sequence along `n = (i+1)^q`
  have hS : (fun i => ((gammaStep x p q hx hq hqx).realStage i : ℝ)) =
      fun i => Real.GammaSeq x ((i + 1) ^ q) := by
    funext i
    rw [gammaStep_realStage, gaussStage, Rat.cast_mul, hQ, Real.GammaSeq]
    have hpow : (((i + 1) ^ q : ℕ) : ℝ) ^ (x : ℝ) = ((i + 1 : ℕ) : ℝ) ^ p := by
      rw [Nat.cast_pow, ← Real.rpow_natCast_mul (Nat.cast_nonneg _)]
      have : ((q : ℝ) * (x : ℝ)) = (p : ℝ) := by exact_mod_cast hqx
      rw [this, Real.rpow_natCast]
    rw [hpow]
    push_cast
    ring
  have hsub : Tendsto (fun i : ℕ => (i + 1) ^ q) atTop atTop :=
    (Filter.tendsto_pow_atTop hq.ne').comp (tendsto_add_atTop_nat 1)
  have h1 := (Real.GammaSeq_tendsto_Gamma x).comp hsub
  have h2 := tendsto_realise (gammaStep x p q hx hq hqx)
  rw [hS] at h2
  exact tendsto_nhds_unique h1 h2


end QOU.Transcendental.Bridges.Gamma.GammaRat
