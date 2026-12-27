import QOU.Transcendental.HyperbolicVolume.Neumann.ContinuousDensity
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleBound
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnBound.BdQuat

/-!
# `po_turnField`

The field has the size `1/ρ`.

Archimedean step: T1 po_turnField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {K : Set (Fin 3 → ℝ)}

/-- **The field has the size `1/ρ`.** -/
theorem po_turnField (hK : IsCompact K) {ψ : ℝ → ℝ} (hψ : Continuous ψ) (k : SL2C) {b g : (Fin 3 → ℝ) → SL2C}
    (hb : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y) (hg : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => (g q) i j) y)
    (hkg : ∀ y ∈ K, ∀ i j, ContDiffAt ℝ 2 (fun q => (k * g q) i j) y) (u : (Fin 3 → ℝ) → Circle) (i : Fin 3) :
    Po K fun y => turnField ψ k b g (angleForm y) (u y) y i := by
  obtain ⟨-, -, b3, -⟩ := bd_smooth hK hb
  obtain ⟨-, -, g3, -⟩ := bd_smooth hK hg
  obtain ⟨g1, g2, -, -⟩ := bd_smooth hK hkg
  obtain ⟨u1, u2⟩ := bd_circle (K := K) u
  have hX := bd_quat g1 u
  have hP : ∀ m i, Bd K fun y => turnP (fun q => k * g q) y (u y) m i := fun m i => bd_pairVec ((g2 m 0 0).mul u1) ((g2 m 0 1).mul u2) i
  have hQ : ∀ i, Bd K fun y => turnQ (k * g y) (u y) i := fun i =>
    bd_pairVec ((Bd.const _).mul ((g1 0 0).mul u1)) ((Bd.const _).mul ((g1 0 1).mul u2)) i
  have hS : ∀ m, Bd K fun y => turnPart ψ k b g (u y) m y := fun m =>
    ((Bd.const Complex.I).mul ((b3 m 0).sub (g3 m 0))).add ((Bd.const 4).mul (((hX 0).comp hψ).mul
      (bd_tri (bd_tail hX) (bd_tail (hP m)) (bd_tail hQ))).ofReal)
  have hR : ∀ m l, Bd K fun y => turnRest ψ k b g (u y) m l y := fun m l =>
    (bd_mixed b3 g3 m l).add ((Bd.const 4).mul (((hX 0).comp hψ).mul (bd_tri (bd_tail hX) (bd_tail (hP m)) (bd_tail (hP l)))).ofReal)
  have hC : ∀ m l, Po K fun y => turnCoeff ψ k b g (angleForm y) (u y) m l y := fun m l =>
    ((hR m l).po hK).add (((po_angleForm K l).ofReal.mul_bd (hS m)).sub ((po_angleForm K m).ofReal.mul_bd (hS l)))
  fin_cases i
  exacts [hC 1 2, hC 2 0, hC 0 1]

end QOU.HyperbolicVolume.Neumann
