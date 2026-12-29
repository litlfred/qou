import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff.IsUnitaryRotation

/-!
# `eq_or_neg_of_sq`

Two halves of the same angle agree up to sign.

Archimedean step: T1 eq_or_neg_of_sq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- Two halves of the same angle agree up to sign. -/
theorem eq_or_neg_of_sq {u v : Circle} {w : ℂ} (hw : w ≠ 0) (hu : (u : ℂ) ^ 2 * ‖w‖ = w) (hv : (v : ℂ) ^ 2 * ‖w‖ = w) :
    u = v ∨ (u : ℂ) = -v := by
  have h0 : (‖w‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_pos_iff.2 hw).ne'
  have h1 : (u : ℂ) ^ 2 = v ^ 2 := mul_right_cancel₀ h0 (hu.trans hv.symm)
  exact (sq_eq_sq_iff_eq_or_eq_neg.1 h1).imp Circle.ext id

end QOU.HyperbolicVolume.Neumann
