import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Tactic

/-!
# `DilogarithmArchimedeanLimit`, step 1 of 7: `log_neg_factor_split`

Split from `QOU.Transcendental.MathlibExt.DilogarithmArchimedeanLimit` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_neg_factor_split
-/

namespace QPochhammer

/-- Local restatement of the q-Pochhammer denominator, kept self-
    contained so this Lean file does not depend on its sibling
    `q-pochhammer-partial-product.lean`. The two definitions agree
    by inspection. -/
-- Ref: [leitner2026] def:q-pochhammer-partial-product
def denomPolyLocal (q x : ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => (1 - x * q ^ n) * denomPolyLocal q x n

/-- Local restatement of the partial product. -/
-- Ref: [leitner2026] def:q-pochhammer-partial-product
noncomputable def partialProductLocal (q x : ℝ) (n : ℕ) : ℝ :=
  (denomPolyLocal q x n)⁻¹

/-! ## Part B primitives — the substrate `q → 1⁺` continuation

Sorry-free primitives for the Part-B derivation
(`docs/audits/2026-07-17-dilog-archimedean-limit-partB-pole-cancellation.md`,
`computations/dilog_archimedean_partB_probe.py`): the substrate continuation
crosses the cusp `x = 1`, where the factors `1 − x qᵏ` with `k > k*` turn
negative. The two facts formalizable within this module's imports (`Log.Basic`,
`InfiniteSum.Basic`) are the **algebraic pole-subtraction** and the reduction of
the **cusp value** `LiTwo 1` to the Basel series.  -/

/-- **Pole-subtraction (algebraic core of Part B).** For a negative factor
    `1 − w < 0` (i.e. `w > 1`), the principal `log|1 − w| = log(w − 1)` splits as
    the **algebraic pole** `log w` plus the convergent remainder `log(1 − w⁻¹)`:

    `log(w − 1) = log w + log(1 − w⁻¹)`.

    This is exactly the subtraction that regularizes each `k > k*` factor in the
    Part-B continuation (the `+iπ` branch phase lives on the complex side and is
    the Faddeev modular anomaly; here we isolate the real magnitude). -/
theorem log_neg_factor_split (w : ℝ) (hw : 1 < w) :
    Real.log (w - 1) = Real.log w + Real.log (1 - w⁻¹) := by
  have hw0 : 0 < w := lt_trans one_pos hw
  rw [← Real.log_mul (by positivity)
        (by nlinarith [inv_pos.mpr hw0, inv_lt_one_iff₀.mpr (Or.inr hw)])]
  congr 1
  field_simp
end QPochhammer
