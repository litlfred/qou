import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.MathlibExt.FreeQuotientCovering
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Topology.Instances.Matrix

/-!
# `mem_sign`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicManifoldVolume

theorem mem_sign {c : SL2C} : c ∈ Subgroup.zpowers (-1 : SL2C) ↔ c = 1 ∨ c = -1 := by
  constructor
  · rintro ⟨n, rfl⟩
    show (-1 : SL2C) ^ n = 1 ∨ (-1 : SL2C) ^ n = -1
    have h : (-1 : SL2C) ^ (2 : ℤ) = 1 := by rw [zpow_ofNat, neg_one_sq]
    rcases Int.even_or_odd' n with ⟨m, rfl | rfl⟩
    · left; rw [zpow_mul, h, one_zpow]
    · right; rw [zpow_add, zpow_mul, h, one_zpow, one_mul, zpow_one]
  · rintro (rfl | rfl)
    exacts [one_mem _, Subgroup.mem_zpowers _]

end QOU.HyperbolicVolume.Neumann
