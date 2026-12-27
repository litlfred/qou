import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.MathlibExt.FreeQuotientCovering
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Instances.Matrix
import QOU.BraidsAndKnots.NeumannFrames.MemSign

/-!
# `ne_neg_sl`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume

theorem ne_neg_sl (g : SL2C) : g ≠ -g := fun h => by
  have h0 : ∀ i j, g i j = 0 := fun i j => by
    have h1 : g i j = -(g i j) := (congrArg (fun g : SL2C => g i j) h).trans (by simp)
    linear_combination h1 / 2
  have h1 := sl_det g
  rw [h0, h0 0 1, zero_mul, zero_mul, sub_zero] at h1
  exact zero_ne_one h1

end QOU.HyperbolicVolume.Neumann
