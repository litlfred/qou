import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Topology.Instances.RealVectorSpace

/-!
# Continuous log-uniqueness for the energy bridge (review-salvage P1)

Probe-side Lean for `docs/audits/2026-12-03-review-salvage.md` §P1. Not a content block.

The energy bridge (ACCURACY Row 9b) uses `E = c · ln τ(x†x)`. The 2026-12-03 vetting
(`energy-bridge-decay-phase/findings.md`) found that the logarithm is forced only under named
premises. This file proves the Cauchy step:

* `eq_mul_log_of_continuousOn`: a function `g` continuous on `(0, ∞)` with
  `g(xy) = g x + g y` for `x, y > 0` is `g x = g(e) · log x`;
* `energy_eq_c_log`: an energy that **factors through** a positive trace value
  (`E w = g (τ w)`) with such a `g` is `c · log τ`, `c = g(e)`;
* `energy_additive`: it is then additive on any pair where `τ` is multiplicative.

What it does **not** give: the value or sign of `c`, nor which trace (plain `|τ(x)|`, paired
`τ(x†x)`, or another Markov parameter) — each satisfies the same hypotheses. The premises
"factors through `τ`" and "continuous" are hypotheses here, not derived.

Base ring `ℝ`: continuity and `Real.log` are archimedean (§7c).
-/

namespace QOU.MassTheory.ReviewSalvage

open Real

/-- `g` turns products of positive reals into sums. -/
def MulToAddOnPos (g : ℝ → ℝ) : Prop :=
  ∀ x y : ℝ, 0 < x → 0 < y → g (x * y) = g x + g y

/-- **Continuous Cauchy on `(0,∞)`.** -/
theorem eq_mul_log_of_continuousOn {g : ℝ → ℝ} (hg : ContinuousOn g (Set.Ioi 0))
    (hadd : MulToAddOnPos g) : ∀ x : ℝ, 0 < x → g x = g (exp 1) * log x := by
  let h : ℝ →+ ℝ :=
    { toFun := fun t => g (exp t)
      map_zero' := by
        show g (exp 0) = 0
        rw [exp_zero]
        have := hadd 1 1 one_pos one_pos
        rw [one_mul] at this
        linarith
      map_add' := fun s t => by
        show g (exp (s + t)) = g (exp s) + g (exp t)
        rw [exp_add]
        exact hadd _ _ (exp_pos s) (exp_pos t) }
  have hc : Continuous h :=
    hg.comp_continuous continuous_exp (fun t => Set.mem_Ioi.mpr (exp_pos t))
  have key : ∀ t, h t = t * h 1 := by
    intro t
    have := (h.toRealLinearMap hc).map_smul t 1
    simpa only [AddMonoidHom.coe_toRealLinearMap, smul_eq_mul, mul_one] using this
  intro x hx
  have e1 : h (log x) = g x := by
    show g (exp (log x)) = g x
    rw [exp_log hx]
  have e2 : h 1 = g (exp 1) := rfl
  rw [← e1, key, e2, mul_comm]

/-- **Energy bridge, conditional form.** If the energy factors through a positive trace
value and the factor `g` is continuous and product-to-sum, then `E = c · log τ`. -/
theorem energy_eq_c_log {W : Type*} (τ E : W → ℝ) (g : ℝ → ℝ)
    (hfac : ∀ w, E w = g (τ w)) (hpos : ∀ w, 0 < τ w)
    (hg : ContinuousOn g (Set.Ioi 0)) (hadd : MulToAddOnPos g) :
    ∀ w, E w = g (exp 1) * log (τ w) := fun w => by
  rw [hfac]; exact eq_mul_log_of_continuousOn hg hadd _ (hpos w)

/-- The same energy is additive on any pair on which `τ` is multiplicative
(for example across a cut, #10484 `chain_paired_tr`). -/
theorem energy_additive {W : Type*} [Mul W] (τ E : W → ℝ) (g : ℝ → ℝ)
    (hfac : ∀ w, E w = g (τ w)) (hpos : ∀ w, 0 < τ w)
    (hadd : MulToAddOnPos g) (a b : W) (hmul : τ (a * b) = τ a * τ b) :
    E (a * b) = E a + E b := by
  rw [hfac, hfac, hfac, hmul]; exact hadd _ _ (hpos a) (hpos b)

end QOU.MassTheory.ReviewSalvage
