import QOU.Core.SphereRotate
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst

/-!
# `quat_conj`

The conjugate of a unitary element, in coordinates.

Archimedean step: T1 quat_conj
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- The conjugate of a unitary element, in coordinates. -/
theorem quat_conj {k w : SL2C} (hk : IsUnitary k) (hw : IsUnitary w) :
    quat (k⁻¹ * (w * k)) 0 = (quat k 0 ^ 2 + quat k 1 ^ 2 + quat k 2 ^ 2 + quat k 3 ^ 2) * quat w 0 ∧
      tail (quat (k⁻¹ * (w * k))) = rotVec (quat k) (quat w) := by
  obtain ⟨h1, h2, h3, h4⟩ := inv_entries k
  have e0 : (k⁻¹ * (w * k)) 0 0 = star (k 0 0) * (w 0 0 * k 0 0 - w 0 1 * star (k 0 1)) + k 0 1 * (star (w 0 1) * k 0 0 + star (w 0 0) * star (k 0 1)) := by
    rw [mul_entry, mul_entry, mul_entry, h1, h2, hk.1, hk.2, hw.1, hw.2]; ring
  have e1 : (k⁻¹ * (w * k)) 0 1 = star (k 0 0) * (w 0 0 * k 0 1 + w 0 1 * star (k 0 0)) - k 0 1 * (-(star (w 0 1) * k 0 1) + star (w 0 0) * star (k 0 0)) := by
    rw [mul_entry, mul_entry, mul_entry, h1, h2, hk.2, hw.1, hw.2]; ring
  constructor
  · show ((k⁻¹ * (w * k)) 0 0).re = _
    rw [e0]; simp [quat]; ring
  · funext i
    fin_cases i
    · show ((k⁻¹ * (w * k)) 0 0).im = _
      rw [e0]; simp [quat, rotVec]; ring
    · show ((k⁻¹ * (w * k)) 0 1).re = _
      rw [e1]; simp [quat, rotVec]; ring
    · show ((k⁻¹ * (w * k)) 0 1).im = _
      rw [e1]; simp [quat, rotVec]; ring

end QOU.HyperbolicVolume.Neumann
