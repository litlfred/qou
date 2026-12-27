import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation

/-!
# `poleField_mul_rotation`

The 2-form of a frame field that turns around a curve.

Archimedean step: T1 poleField_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The part of the coefficient that is multiplied by the derivative of the angle. -/
noncomputable def turnPart (ψ : ℝ → ℝ) (k : SL2C) (b g : (Fin 3 → ℝ) → SL2C) (u : Circle) (m : Fin 3) (y : Fin 3 → ℝ) : ℂ :=
  Complex.I * (logDeriv b y m 0 - logDeriv g y m 0) + 4 * ((ψ (quat (k * g y * rotation u) 0) * tri (tail (quat (k * g y * rotation u)))
    (tail (turnP (fun q => k * g q) y u m)) (tail (turnQ (k * g y) u)) : ℝ) : ℂ)

/-- The part of the coefficient without the derivative of the angle. -/
noncomputable def turnRest (ψ : ℝ → ℝ) (k : SL2C) (b g : (Fin 3 → ℝ) → SL2C) (u : Circle) (m l : Fin 3) (y : Fin 3 → ℝ) : ℂ :=
  mixed b g m l y + 4 * ((ψ (quat (k * g y * rotation u) 0) * tri (tail (quat (k * g y * rotation u)))
    (tail (turnP (fun q => k * g q) y u m)) (tail (turnP (fun q => k * g q) y u l)) : ℝ) : ℂ)

/-- A coefficient of the 2-form. -/
noncomputable def turnCoeff (ψ : ℝ → ℝ) (k : SL2C) (b g : (Fin 3 → ℝ) → SL2C) (φ : Fin 3 → ℝ) (u : Circle) (m l : Fin 3)
    (y : Fin 3 → ℝ) : ℂ := turnRest ψ k b g u m l y + (φ l * turnPart ψ k b g u m y - φ m * turnPart ψ k b g u l y)

/-- The 2-form as a field. -/
noncomputable def turnField (ψ : ℝ → ℝ) (k : SL2C) (b g : (Fin 3 → ℝ) → SL2C) (φ : Fin 3 → ℝ) (u : Circle) (y : Fin 3 → ℝ) : Fin 3 → ℂ :=
  ![turnCoeff ψ k b g φ u 1 2 y, turnCoeff ψ k b g φ u 2 0 y, turnCoeff ψ k b g φ u 0 1 y]

/-- **The 2-form of a frame field that turns around a curve.** -/
theorem poleField_mul_rotation {ψ : ℝ → ℝ} {k : SL2C} {b τ : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hb : ∀ i j, ContDiffAt ℝ 2 (fun q => b q i j) y) (hτ : ∀ i j, ContDiffAt ℝ 2 (fun q => τ q i j) y) (hε : HasHalfAngle ε y φ) :
    poleField ψ k (fun q => b q * rotation (ε q)) τ y = turnField ψ k b (fun q => (τ q)⁻¹ * b q) φ (ε y) y := by
  have lb : IsLift b y b := ⟨hb, Eventually.of_forall fun _ => Or.inl rfl⟩
  have lτ : IsLift τ y τ := ⟨hτ, Eventually.of_forall fun _ => Or.inl rfl⟩
  have hd : ∀ {s β : (Fin 3 → ℝ) → SL2C}, IsLift s y β → ∀ i j, DifferentiableAt ℝ (fun q => β q i j) y := fun h i j =>
    (h.contDiffAt i j).differentiableAt (by norm_num)
  have e1 : (fun q => (τ q)⁻¹ * (b q * rotation (ε q))) = fun q => (fun q => (τ q)⁻¹ * b q) q * rotation (ε q) := funext fun q => (mul_assoc _ _ _).symm
  have e2 : (fun q => quat (k * ((τ q)⁻¹ * (b q * rotation (ε q))))) = fun q => quat ((fun q => k * ((τ q)⁻¹ * b q)) q * rotation (ε q)) :=
    funext fun q => congrArg quat (by simp only [mul_assoc])
  have key : ∀ m l, mixed (fun q => b q * rotation (ε q)) (fun q => (τ q)⁻¹ * (b q * rotation (ε q))) m l y +
      4 * ((sphereCoeff ψ (fun q => quat (k * ((τ q)⁻¹ * (b q * rotation (ε q))))) m l y : ℝ) : ℂ) =
      turnCoeff ψ k b (fun q => (τ q)⁻¹ * b q) φ (ε y) m l y := fun m l => by
    rw [e1, e2, mixed_mul_rotation (hd lb) (hd (lb.inv_mul lτ)) hε, sphereCoeff_mul_rotation (hd ((lb.inv_mul lτ).mul_left k)) hε]
    simp only [turnCoeff, turnRest, turnPart]
    push_cast; ring
  funext i
  fin_cases i
  exacts [key 1 2, key 2 0, key 0 1]

end QOU.HyperbolicVolume.Neumann
