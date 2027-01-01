import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Instances.Irrational
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import QOU.Transcendental.MathlibExt.MurakamiYokota.Growth

/-!
# A parameter for which the limit does not exist: `isOpen_close`

A step of `NoLimit`.

Archimedean step: T3 isOpen_close
-/

set_option autoImplicit false

open Filter Topology
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- `t/(1-t)` is within about `5^{-N}` of a fraction with denominator `N`. -/
def Close (t : ℝ) (N : ℕ) : Prop :=
  ∃ p : ℕ, 0 < p ∧ p < N ∧ |2 * Real.pi * t - 2 * Real.pi * (1 - t) * p / N| < (1 / 5) ^ N

/-- The sum is larger than `e^{N/100}`. -/
def Large (t : ℝ) (N : ℕ) : Prop := Real.exp (N / 100) < |realJones t N|

theorem isOpen_close (N : ℕ) : IsOpen {t | Close t N} := by
  have : {t | Close t N} = ⋃ p : ℕ, ⋃ _ : 0 < p, ⋃ _ : p < N,
      {t : ℝ | |2 * Real.pi * t - 2 * Real.pi * (1 - t) * p / N| < (1 / 5) ^ N} := by
    ext t; simp only [Close, Set.mem_setOf_eq, Set.mem_iUnion, exists_prop]
  rw [this]
  exact isOpen_iUnion fun p => isOpen_iUnion fun _ => isOpen_iUnion fun _ =>
    isOpen_lt (by fun_prop) continuous_const

end MathlibExt.MurakamiYokota
