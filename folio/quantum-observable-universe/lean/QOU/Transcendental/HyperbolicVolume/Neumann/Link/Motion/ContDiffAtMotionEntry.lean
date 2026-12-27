import QOU.Core.EquivariantExtension
import QOU.Transcendental.HyperbolicVolume.Neumann.BumpMotion
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.DetSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame

/-!
# `contDiffAt_motion_entry`

The matrix of the motion near `p`, where `u x` is the image of a smooth map `x ↦ g x`.

Archimedean step: T1 contDiffAt_motion_entry
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The matrix of the motion near `p`, where `u x` is the image of a smooth map `x ↦ g x`. -/
theorem contDiffAt_motion_entry (k : SL2C) {u g : (Fin 3 → ℝ) → Fin 3 → ℝ} {p : Fin 3 → ℝ} (hu : ContDiffAt ℝ 2 u p) (hg : ContDiffAt ℝ 2 g p)
    (hup : u p ∈ upperHalfSpace) (hgp : g p ∈ upperHalfSpace) (i j : Fin 2) :
    ContDiffAt ℝ 2 (fun x => (k⁻¹ * (pointFrame (u x) * (pointFrame (g x))⁻¹) * k) i j) p := by
  have c2 : ∀ i k, ContDiffAt ℝ 2 (fun x => pointFrame (g x) i k) p := fun i k =>
    ContDiffAt.comp (g := fun x => pointFrame x i k) p (contDiffAt_pointFrame hgp i k) hg
  have c3 : ∀ i k, ContDiffAt ℝ 2 (fun x => pointFrame (u x) i k) p := fun i k =>
    ContDiffAt.comp (g := fun x => pointFrame x i k) p (contDiffAt_pointFrame hup i k) hu
  have c4 : ∀ i k, ContDiffAt ℝ 2 (fun x => (pointFrame (u x) * (pointFrame (g x))⁻¹) i k) p := contDiffAt_mul_entry c3 (contDiffAt_inv_entry c2)
  have c0 : ∀ (l : SL2C) (i j : Fin 2), ContDiffAt ℝ 2 (fun _ : Fin 3 → ℝ => l i j) p := fun _ _ _ => contDiffAt_const
  have c5 : ∀ i j, ContDiffAt ℝ 2 (fun x => (k⁻¹ * (pointFrame (u x) * (pointFrame (g x))⁻¹)) i j) p :=
    contDiffAt_mul_entry (f := fun _ => k⁻¹) (c0 k⁻¹) c4
  exact contDiffAt_mul_entry (g := fun _ => k) c5 (c0 k) i j

end QOU.HyperbolicVolume.Neumann
