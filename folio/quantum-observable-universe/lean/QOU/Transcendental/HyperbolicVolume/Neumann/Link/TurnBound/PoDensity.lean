import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.PoTurnField

/-!
# `po_density`

The densities of the turned maps have the size `1/ρ`.

Archimedean step: T1 po_density
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

/-- The densities of the turned maps have the size `1/ρ`. -/
theorem po_density (hK : IsCompact K) {β : (Fin 3 → ℝ) → SL2C} (hβ : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) y)
    {ε : (Fin 3 → ℝ) → (Fin 3 → ℝ) → Circle} (hε : ∀ y ∈ K, axisSq y ≠ 0 → HasHalfAngle (ε y) y (angleForm y)) :
    Po K fun y => density (fun q => β q * rotation (ε y q)) y := by
  obtain ⟨-, -, b3, b4⟩ := bd_smooth hK hβ
  have hm : ∀ m l, Bd K fun y => logDeriv β y m 1 * logDeriv β y l 2 - logDeriv β y m 2 * logDeriv β y l 1 := fun m l =>
    ((b3 m 1).mul (b3 l 2)).sub ((b3 m 2).mul (b3 l 1))
  have h := (b4.po hK).add ((Bd.const (Complex.I / 2)).mul_po ((((po_angleForm K 0).ofReal.mul_bd (hm 1 2)).sub
    ((po_angleForm K 1).ofReal.mul_bd (hm 0 2))).add ((po_angleForm K 2).ofReal.mul_bd (hm 0 1))))
  obtain ⟨C, h0, h⟩ := h
  refine ⟨C, h0, fun y hy h1 => ?_⟩
  exact (congrArg norm (density_mul_rotation (fun i j => (hβ y hy i j).differentiableAt (by norm_num)) (hε y hy h1))).trans_le (h y hy h1)

end QOU.HyperbolicVolume.Neumann
