import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SmulDet
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Flux.WedgeMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DiagAt
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftBasic
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftMul
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.WedgeField.DiagAtCongr

/-!
# The 2-form of two frames: `diagForm_smul`

Archimedean step: T3 diagForm_smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- The connection form of an invariant frame is invariant. -/
theorem diagForm_smul {u : (Fin 3 → ℝ) → SL2C} {γ : SL2C} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) {β β' : (Fin 3 → ℝ) → SL2C}
    (h : IsLift u p β) (h' : IsLift u (γ • p) β') (hu : ∀ᶠ q in 𝓝 p, SameFrame (u (γ • q)) (γ * u q)) (j : Fin 3) :
    diagForm β p j = ∑ i, diagForm β' (γ • p) i * (fderiv ℝ (fun q : Fin 3 → ℝ => γ • q) p (Pi.single j 1) i : ℂ) := by
  have hd : ∀ {u β : (Fin 3 → ℝ) → SL2C} {p}, IsLift u p β → ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p := fun h i j =>
    (h.contDiffAt i j).differentiableAt (by norm_num)
  have h1 := diagAt_congr (IsLift.smul hp (h.mul_left γ) h' hu) (Pi.single j 1)
  rw [diagAt_mul_left γ (hd h), diagAt_comp (B := β') (φ := fun q => γ • q) (jacobian_smul γ hp).1 (hd h')] at h1
  have h2 : ∀ w : Fin 3 → ℝ, diagAt β' (γ • p) w = ∑ i, diagForm β' (γ • p) i * (w i : ℂ) := fun w => by
    have h3 : w = ∑ i, w i • (Pi.single i (1 : ℝ) : Fin 3 → ℝ) := by
      funext k; simp [Finset.sum_apply, Pi.single_apply]
    have h4 : ∀ i, diagForm β' (γ • p) i = diagAt β' (γ • p) (Pi.single i 1) := fun _ => rfl
    simp only [h4]
    conv_lhs => rw [h3]
    simp only [diagAt, formH, Fin.sum_univ_three, map_add, map_smul, Complex.real_smul]
    ring
  exact h1.symm.trans (h2 _)

end QOU.HyperbolicVolume.Neumann
