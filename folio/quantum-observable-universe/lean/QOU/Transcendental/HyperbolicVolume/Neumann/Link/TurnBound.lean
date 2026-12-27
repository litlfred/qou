import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.PoDensity

/-!
# The 2-form near a curve has the size `1/ρ`

Archimedean step: T3 po_turnDiv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

/-- **The derivative has the size `1/ρ`.** -/
theorem po_turnDiv (hK : IsCompact K) {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) (k : SL2C) {b τ g : (Fin 3 → ℝ) → SL2C}
    (hb : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y) (hτ : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => τ q i j) y)
    (hg : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => g q i j) y) (hkg : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => (k * g q) i j) y)
    {ε : (Fin 3 → ℝ) → (Fin 3 → ℝ) → Circle} (hε : ∀ y ∈ K, axisSq y ≠ 0 → HasHalfAngle (ε y) y (angleForm y)) :
    Po K fun y => 2 * density τ y - 2 * density (fun q => b q * rotation (ε y q)) y +
      2 * ((1 - radialFactor ψ (quat (k * g y * rotation (ε y y)) 0) : ℝ) : ℂ) * density (fun q => g q * rotation (ε y q)) y := by
  obtain ⟨-, -, -, b4⟩ := bd_smooth hK hτ
  obtain ⟨g1, -, -, -⟩ := bd_smooth hK hkg
  have hX := bd_quat g1 fun y => ε y y
  have hc : Continuous fun t => 1 - radialFactor ψ t := by
    have h1 := hψ.continuous
    have h2 := hψ.continuous_deriv le_rfl
    unfold radialFactor; fun_prop
  exact ((((Bd.const 2).mul b4).po hK).sub ((Bd.const 2).mul_po (po_density hK hb hε))).add
    (((Bd.const 2).mul ((hX 0).comp hc).ofReal).mul_po (po_density hK hg hε))

end QOU.HyperbolicVolume.Neumann
