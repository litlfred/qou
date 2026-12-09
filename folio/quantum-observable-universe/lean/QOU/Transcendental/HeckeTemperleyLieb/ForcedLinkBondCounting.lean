import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# `ForcedLinkBondCounting` — Uniform Normalised Bond-Counting Sum (`(A - 1) · E₀ · (-ln w)`)

Split from `QOU.Transcendental.HeckeTemperleyLieb.ForcedLinkNormalisation` per the
one-archimedean-step-per-file discipline (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T3 bondCounting_of_uniform
-/

namespace QOU.MathlibExt.ForcedLinkNormalisation

/-- **Pure bond counting.** If every one of the `A − 1` bond letters has the same normalised
weight `w`, the additive law `B = E₀ · Σ_bonds (−ln w_k)` equals `(A − 1) · E₀ · (−ln w)`. -/
theorem bondCounting_of_uniform (E₀ w : ℝ) (A : ℕ) (wk : Fin (A - 1) → ℝ)
    (huni : ∀ k, wk k = w) :
    E₀ * ∑ k, -Real.log (wk k) = ((A - 1 : ℕ) : ℝ) * (E₀ * -Real.log w) := by
  simp [huni, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
  ring

end QOU.MathlibExt.ForcedLinkNormalisation
