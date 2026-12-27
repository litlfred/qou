import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairCap.IsUnitaryNormSq

/-!
# `quat_inv_mul`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

theorem quat_inv_mul {k w : SL2C} (hk : IsUnitary k) (hw : IsUnitary w) : quat (k⁻¹ * w⁻¹) 0 = quat (k * w) 0 := by
  have h1 := (quat_conj hk (hk.mul hw).inv).1
  have h2 := hk.dot_quat
  simp only [dot] at h2
  rw [show k⁻¹ * ((k * w)⁻¹ * k) = k⁻¹ * w⁻¹ by group] at h1
  rw [h1]
  have h3 : quat (k * w)⁻¹ 0 = quat (k * w) 0 := by
    show ((k * w)⁻¹ 0 0).re = _
    rw [(inv_entries (k * w)).1, (hk.mul hw).2]; simp [quat]
  rw [h3]; linear_combination quat (k * w) 0 * h2

end QOU.HyperbolicVolume.Neumann
