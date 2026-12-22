import QOU.Transcendental.FluidDynamics.DSSObstructions
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# `DSSObstructions`, step 2 of 5: `qKappa_is_root_of_unity`

Split from `QOU.Transcendental.FluidDynamics.DSSObstructions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qKappa_is_root_of_unity
-/


namespace QOU.FluidDynamics.DSSObstructions


/-- **L2, as a conflict.** `q_κ` fails the QOU requirement "`q^n ≠ 1` for every
    `n ≥ 1`": the exponent `n = 2κ` is a witness. -/
theorem qKappa_is_root_of_unity (κ : ℕ) (hκ : κ ≠ 0) :
    ¬ ∀ n : ℕ, 0 < n → Complex.exp (Real.pi * Complex.I / κ) ^ n ≠ 1 :=
  fun h => h (2 * κ) (by omega) (qKappa_pow_two_kappa κ hκ)

/-! ### L3 — enstrophy blow-up is forced by a nonzero periodic profile -/

/-- Enstrophy of a backward self-similar field in Leray variables:
    `(T - t)^{-1/2} · E(-log(T - t))`, where `E(s) = ‖∇_y V(·, s)‖²` is the
    enstrophy of the rescaled profile at similarity time `s`. -/
noncomputable def lerayEnstrophy (E : ℝ → ℝ) (T t : ℝ) : ℝ :=
  E (-Real.log (T - t)) / Real.sqrt (T - t)


end QOU.FluidDynamics.DSSObstructions
