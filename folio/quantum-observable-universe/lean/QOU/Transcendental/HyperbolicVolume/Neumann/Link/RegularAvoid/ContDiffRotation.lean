import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.RegularValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid.ContDiffHalfCircle

/-!
# `contDiff_rotation`

Archimedean step: T1 contDiff_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem contDiff_rotation (i j : Fin 2) : ContDiff ℝ 2 fun θ => rotation (halfCircle θ) i j := by
  have h4 : ∀ i : Fin 2, i = 0 ∨ i = 1 := by decide
  have e := fun θ => rotation_entries (halfCircle θ)
  rcases h4 i with rfl | rfl <;> rcases h4 j with rfl | rfl
  · simp only [fun θ => (e θ).1]; exact contDiff_halfCircle
  · simp only [fun θ => (e θ).2.1]; exact contDiff_const
  · simp only [fun θ => (e θ).2.2.1]; exact contDiff_const
  · simp only [fun θ => (e θ).2.2.2]; exact Complex.conjCLE.contDiff.comp contDiff_halfCircle

end QOU.HyperbolicVolume.Neumann
