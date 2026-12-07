import MathlibExt.OrbitCount
import QOU.Core.ClassicalLogBindingCycleCount
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# `ClassicalLogBindingCycleCount`, step 1 of 9: `classicalLogBinding_eq`

Split from `QOU.Transcendental.MassTheory.ClassicalLogBindingCycleCount` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ClassicalLogBindingCycleCount.lean`.

Archimedean step: T1 classicalLogBinding_eq
-/

namespace QOU.MassTheory.ClassicalLogBindingCycleCount
open _root_.OrbitCount

open Equiv Equiv.Perm _root_.OrbitCount
open _root_.OrbitCount

/-! ## The log law on the `q = 1` trace -/

/-- The ruled log binding law, `B = E₀ · log (tr_free / tr_atom)`. -/
noncomputable def logBinding (E₀ trFree trAtom : ℝ) : ℝ := E₀ * Real.log (trFree / trAtom)

/-- The `q = 1` (Schur–Weyl) trace of a permutation of `n` strands: `2^{c(σ)} / 2^n`. -/
noncomputable def classicalTrace {α : Type*} [Fintype α] [DecidableEq α] (σ : Perm α) : ℝ :=
  (2 : ℝ) ^ orbitCount σ / (2 : ℝ) ^ Fintype.card α

/-- The classical log binding of an assembly: the log law on the `q = 1` traces. -/
noncomputable def classicalLogBinding {α : Type*} [Fintype α] [DecidableEq α]
    (E₀ : ℝ) (σFree σAtom : Perm α) : ℝ :=
  logBinding E₀ (classicalTrace σFree) (classicalTrace σAtom)

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- **1. The classical log binding is a merge count.**
`B_cl = E₀ · log 2 · (c(σ_free) − c(σ_atom))`. -/
theorem classicalLogBinding_eq (E₀ : ℝ) (σFree σAtom : Perm α) :
    classicalLogBinding E₀ σFree σAtom
      = E₀ * Real.log 2 * ((orbitCount σFree : ℝ) - (orbitCount σAtom : ℝ)) := by
  unfold classicalLogBinding logBinding classicalTrace
  have h2 : (0 : ℝ) < 2 := by norm_num
  have hn : (2 : ℝ) ^ Fintype.card α ≠ 0 := by positivity
  rw [div_div_div_cancel_right₀ hn, ← zpow_natCast, ← zpow_natCast, ← zpow_sub₀ h2.ne',
    Real.log_zpow]
  push_cast
  ring

end QOU.MassTheory.ClassicalLogBindingCycleCount
