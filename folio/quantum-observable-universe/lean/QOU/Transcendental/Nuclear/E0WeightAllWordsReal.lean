/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.E0WeightAllWords
import Mathlib.Topology.Instances.Matrix
import Mathlib.Topology.Algebra.Order.Field
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# `q → 1⁺` Continuity & Vanishing-Order Obstructions for `E0WeightAllWords` (`ℝ` Companion)

Proves continuity of `traceD` at `q = 1` and the `q → 1⁺` vanishing-order obstructions
`traceD_ne_of_tendsto_zero`, `traceD_ne_weight`, `ne_weight_of_tendsto_ne_zero`,
`hbar_sq_mul_ne_weight`, and `skein_first_order` (`epic qou-dk7p`).
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.E0WeightAllWords

open Equiv Filter Topology Matrix
open QOU.Braiding.ClassicalTrace

variable {α : Type*} [Fintype α] [DecidableEq α]

theorem letter_continuousAt (l : Letter α) : ContinuousAt (fun q : ℝ => letter q l) 1 := by
  unfold letter
  have hinv : ContinuousAt (fun q : ℝ => q⁻¹) 1 := continuousAt_inv₀ one_ne_zero
  exact (continuousAt_const.add (continuousAt_id.smul continuousAt_const)).add
    (hinv.smul continuousAt_const)

theorem wordMat_continuousAt (w : List (Letter α)) :
    ContinuousAt (fun q : ℝ => wordMat q w) 1 := by
  induction w with
  | nil => simp only [wordMat, List.map_nil, List.prod_nil]; exact continuousAt_const
  | cons l w ih =>
    simp only [wordMat, List.map_cons, List.prod_cons] at ih ⊢
    exact (letter_continuousAt l).mul ih

omit [DecidableEq α] in
theorem kw_continuousAt (x : Col α) : ContinuousAt (fun q : ℝ => kw q x) 1 := by
  unfold kw
  exact (continuousAt_id.pow _).mul ((continuousAt_inv₀ one_ne_zero).pow _)

/-- **`T_β` is continuous at `q = 1`.** -/
theorem traceD_continuousAt_one (w : List (Letter α)) :
    ContinuousAt (fun q : ℝ => traceD q w) 1 := by
  unfold traceD
  have hM := wordMat_continuousAt w
  have hnum : ContinuousAt (fun q : ℝ => ∑ x, kw q x * wordMat q w x x) 1 := by
    exact tendsto_finset_sum _ fun x _ =>
      (kw_continuousAt x).mul (continuousAt_pi.1 (continuousAt_pi.1 hM x) x)
  have hden : ContinuousAt (fun q : ℝ => (q + q⁻¹) ^ Fintype.card α) 1 :=
    (continuousAt_id.add (continuousAt_inv₀ one_ne_zero)).pow _
  exact hnum.div hden (by norm_num)

/-- **No function vanishing as `q → 1⁺` is the trace of a braid word on `q > 1`.** -/
theorem traceD_ne_of_tendsto_zero (w : List (Letter α)) (f : ℝ → ℝ)
    (hf : Tendsto f (𝓝[>] 1) (𝓝 0)) : ¬ ∀ q : ℝ, 1 < q → traceD q w = f q := by
  intro h
  have hT : Tendsto (fun q => traceD q w) (𝓝[>] 1) (𝓝 (traceD 1 w)) :=
    (traceD_continuousAt_one w).tendsto.mono_left nhdsWithin_le_nhds
  have heq : (fun q => traceD q w) =ᶠ[𝓝[>] 1] f :=
    eventually_nhdsWithin_of_forall fun q hq => h q hq
  have h0 : traceD 1 w = 0 := tendsto_nhds_unique (hT.congr' heq) hf
  rw [traceD_one] at h0
  have := trClassical_pos (wordPerm w)
  exact absurd h0 (by exact_mod_cast this.ne')

theorem weight_tendsto : Tendsto weight (𝓝[>] 1) (𝓝 0) := by
  have : ContinuousAt weight 1 := by
    unfold weight
    exact (continuousAt_id.sub continuousAt_const).div (continuousAt_id.pow 3) (by norm_num)
  have h := this.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (1 : ℝ)))
  simpa [weight] using h

/-- **No braid word, on any number of strands, has `ℏ_q/q²` as its convention-D trace.** -/
theorem traceD_ne_weight (w : List (Letter α)) :
    ¬ ∀ q : ℝ, 1 < q → traceD q w = weight q :=
  traceD_ne_of_tendsto_zero w weight weight_tendsto

/-- **Order 0.** No function with a non-zero limit at `q → 1⁺` is `w` on `q > 1`. -/
theorem ne_weight_of_tendsto_ne_zero (f : ℝ → ℝ) (c : ℝ) (hc : c ≠ 0)
    (hf : Tendsto f (𝓝[>] 1) (𝓝 c)) : ¬ ∀ q : ℝ, 1 < q → f q = weight q := by
  intro h
  have heq : f =ᶠ[𝓝[>] 1] weight := eventually_nhdsWithin_of_forall fun q hq => h q hq
  exact hc (tendsto_nhds_unique (hf.congr' heq) weight_tendsto)

/-- **Order ≥ 2.** `ℏ_q² · g` is never `w` on `q > 1` when `g` is continuous at `1`. -/
theorem hbar_sq_mul_ne_weight (g : ℝ → ℝ) (hg : ContinuousAt g 1) :
    ¬ ∀ q : ℝ, 1 < q → hbarQ q ^ 2 * g q = weight q := by
  intro h
  have h1 : Tendsto (fun q : ℝ => 1 / q ^ 3) (𝓝[>] 1) (𝓝 1) := by
    have : ContinuousAt (fun q : ℝ => 1 / q ^ 3) 1 :=
      continuousAt_const.div (continuousAt_id.pow 3) (by norm_num)
    simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (1 : ℝ)))
  have h2 : Tendsto (fun q : ℝ => (q - 1) * g q / q ^ 2) (𝓝[>] 1) (𝓝 0) := by
    have : ContinuousAt (fun q : ℝ => (q - 1) * g q / q ^ 2) 1 :=
      ((continuousAt_id.sub continuousAt_const).mul hg).div (continuousAt_id.pow 2)
        (by norm_num)
    simpa using this.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (1 : ℝ)))
  have heq : (fun q : ℝ => (q - 1) * g q / q ^ 2) =ᶠ[𝓝[>] 1] (fun q : ℝ => 1 / q ^ 3) := by
    refine eventually_nhdsWithin_of_forall fun q (hq : 1 < q) => ?_
    have e := h q hq
    have hq0 : q ≠ 0 := by positivity
    have hq1 : q - 1 ≠ 0 := sub_ne_zero.2 (ne_of_gt hq)
    unfold hbarQ QOU.Core.QStep.stepBwd weight at e
    field_simp at e ⊢
    linear_combination e
  exact one_ne_zero (tendsto_nhds_unique (h2.congr' heq) h1).symm

/-- **Order 1, the skein difference.** -/
theorem skein_first_order (w : List (Letter α)) :
    Tendsto (fun q : ℝ => (q - q⁻¹) * traceD q w / (q - 1)) (𝓝[>] 1)
      (𝓝 (2 * (trClassical (wordPerm w) : ℝ))) := by
  have hc : ContinuousAt (fun q : ℝ => (q + 1) / q * traceD q w) 1 :=
    ((continuousAt_id.add continuousAt_const).div continuousAt_id (by norm_num)).mul
      (traceD_continuousAt_one w)
  have ht := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := Set.Ioi (1 : ℝ)))
  rw [traceD_one] at ht
  norm_num at ht
  refine ht.congr' (eventually_nhdsWithin_of_forall fun q (hq : 1 < q) => ?_)
  have hq0 : q ≠ 0 := by positivity
  have hq1 : q - 1 ≠ 0 := sub_ne_zero.2 (ne_of_gt hq)
  field_simp
  ring

end QOU.QBeta.E0WeightAllWords
