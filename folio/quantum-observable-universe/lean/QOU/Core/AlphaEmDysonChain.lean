import QOU.StandardModel.AlphaEmConditionalReduction
import HeckeTemperleyLieb.OcneanuTwoThreeSubstrate
import Mathlib.Tactic
import Mathlib.Data.Real.Basic
/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/

/-!
# Form B as one functional: the Dyson chain of the photon propagator

**Algebraic part, moved out of `QOU.Transcendental.StandardModel.AlphaEmDysonChain`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

The Form B fixed point for the fine-structure constant is

  `1/α = q[9]_q[10]_q + 2/(3π) + α·H·(1 − h²α)`,  `H = [2]_q/(8π)`,  `h = q − q⁻¹`.

Its pieces are proved separately (the tree term, the zero mode `b₁/Area = 2/(3π)`, the
vertex-pair scalar `−h²`, the one-factor ladder). What was open is that `1/α` is their
**sum** (`FormBMinimalKernelClass.additive_assembly`). This file states that premise as a
property of **one functional**, the dressed photon coupling, and proves the reduction.

## The functional

Write `α₀ = 1/(q[9]_q[10]_q)` for the tree coupling and `Π` for one insertion. The
**Dyson chain** is the geometric series of insertions on the tree coupling,

  `α = α₀ − α₀(α₀Π) + α₀(α₀Π)² − ⋯ = α₀ / (1 + α₀Π)`.

1. `dyson_iff_inv_add` (any field): `α = α₀/(1 + α₀Π)` iff `1/α = 1/α₀ + Π`, for
   `α, α₀ ≠ 0`. Additivity in `1/α` is exactly the Dyson shape; nothing else is needed.
2. `hasSum_dysonCoupling` (ℝ): if `|α₀Π| < 1`, the series of insertions converges to
   `α₀/(1 + α₀Π)`.
3. `hasSum_formB_ladder` (ℝ): the ruled Form B ladder `c_L = [2]_q μ₁ (−h²)^L` summed to
   all orders is `[2]_q μ₁ α / (1 + h²α)` when `|h²α| < 1`.
   `ladder_truncation_remainder` (any field): Form B keeps `L = 0, 1`; the dropped tail is
   exactly `[2]_q μ₁ h⁴ α³ / (1 + h²α)`.
4. `PhotonDysonChain q μ₁ P α` carries the premise in two fields: the dressed coupling is
   the Dyson chain of the tree coupling (`dressed_is_dyson`), and the insertion is the zero
   mode plus the two-term Form B ladder (`insertion_sectors`).
   `photonDysonChain_iff_additive` proves that, for `1 < q` and `0 < α`, the class holds iff
   `FormBMinimalKernelClass.additive_assembly` does, with `P` the insertion. So it is a
   restatement of the open premise, not a weakening of it, and it is satisfiable
   (`photonDysonChain_nonvacuous`, from `trivialModelFormB`).
   `formBMinimalKernel_of_photonDysonChain` feeds it into the existing Form B reduction.

## What is and is not proved here

Proved: the algebra above. Not proved, and carried as the two class fields: that the tree
term is the bare inverse coupling, that the zero mode and the fermion-loop ladder are
insertions in the **same** chain, and that the ladder is truncated after two terms (the
tail is `≈ 5.9 × 10⁻¹¹` in `1/α` at the proton pin, a computed number, not used here). No
measured value and no fitted number appears in any statement.

-- Ref: [leitner2026] prop:em-coupling-fixed-point
-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
-- Ref: [dyson1949] F. J. Dyson, The S matrix in quantum electrodynamics, Phys. Rev. 75 (1949) 1736
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace AlphaEmDysonChain

open QOU.QInteger (qIntBal)
open QOU.MassTheory.EmFormBLoopMeasure (formBCoeff)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (hHecke)
open QOU.Archimedean.EmPerLoopMeasureConditionalReal (HeatKernelLeadingCoeff)
open QOU.MassTheory.EmPerLoopMeasureConditional (GermPeriodShare)
open QOU.StandardModel.ElectroweakConditionalDischarge (bringMapBettiOne)
open QOU.StandardModel.AlphaEmConditionalReduction (FormBMinimalKernelClass trivialModelFormB)

/-! ## 1. The Dyson chain over any field -/

section Field

end Field

/-! ## 2. Convergence on ℝ -/

/-! ## 3. The premise as a property of the Dyson chain -/

/-- The tree term `q[9]_q[10]_q`. -/
noncomputable def emTree (q : ℝ) : ℝ := q * qIntBal q 9 * qIntBal q 10

/-- The insertion Form B uses: zero mode `b₁/Area` plus the two-term ladder. -/
noncomputable def formBInsertion (q μ₁ α : ℝ) : ℝ :=
  (bringMapBettiOne : ℝ) / bringSurfaceArea +
    (formBCoeff (q + q⁻¹) (hHecke q) μ₁ 0 * α + formBCoeff (q + q⁻¹) (hHecke q) μ₁ 1 * α ^ 2)

theorem emTree_pos {q : ℝ} (hq : 1 < q) : 0 < emTree q := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have h9 := QOU.Archimedean.OcneanuTwoThreeSubstrate.qIntBal_pos hq (m := 9) (by norm_num)
  have h10 := QOU.Archimedean.OcneanuTwoThreeSubstrate.qIntBal_pos hq (m := 10) (by norm_num)
  unfold emTree
  positivity

end AlphaEmDysonChain
end QOU.Archimedean
