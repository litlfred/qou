import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation

/-!
# The 2-form near a curve, with the turning explicit

Archimedean step: T3 poleField_mul_rotation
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

theorem isUnitary_rotation (u : Circle) : IsUnitary (rotation u) := by
  obtain ⟨h1, h2, h3, h4⟩ := rotation_entries u
  exact ⟨by rw [h3, h2, star_zero, neg_zero], by rw [h4, h1]⟩

/-- Two halves of the same angle agree up to sign. -/
theorem eq_or_neg_of_sq {u v : Circle} {w : ℂ} (hw : w ≠ 0) (hu : (u : ℂ) ^ 2 * ‖w‖ = w) (hv : (v : ℂ) ^ 2 * ‖w‖ = w) :
    u = v ∨ (u : ℂ) = -v := by
  have h0 : (‖w‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_pos_iff.2 hw).ne'
  have h1 : (u : ℂ) ^ 2 = v ^ 2 := mul_right_cancel₀ h0 (hu.trans hv.symm)
  exact (sq_eq_sq_iff_eq_or_eq_neg.1 h1).imp Circle.ext id

theorem rotation_neg {u v : Circle} (h : (u : ℂ) = -v) : rotation u = -rotation v := by
  obtain ⟨h1, h2, h3, h4⟩ := rotation_entries u
  obtain ⟨h1', h2', h3', h4'⟩ := rotation_entries v
  have hn : ∀ i j, (-rotation v) i j = -(rotation v i j) := fun i j => by simp
  apply Subtype.ext
  ext i j
  fin_cases i <;> fin_cases j
  · exact (h1.trans (h.trans (by rw [h1']))).trans (hn 0 0).symm
  · exact (h2.trans (by rw [h2', neg_zero])).trans (hn 0 1).symm
  · exact (h3.trans (by rw [h3', neg_zero])).trans (hn 1 0).symm
  · exact (h4.trans (by rw [h, h4', star_neg])).trans (hn 1 1).symm

theorem sameFrame_mul_rotation (g : SL2C) {u v : Circle} {w : ℂ} (hw : w ≠ 0) (hu : (u : ℂ) ^ 2 * ‖w‖ = w) (hv : (v : ℂ) ^ 2 * ‖w‖ = w) :
    SameFrame (g * rotation u) (g * rotation v) := by
  rcases eq_or_neg_of_sq hw hu hv with rfl | h
  · exact Or.inl rfl
  · exact Or.inr (by rw [rotation_neg h, mul_neg])

theorem pairVec_neg (a b : ℂ) : pairVec (-a) (-b) = -pairVec a b := by
  funext i; fin_cases i <;> simp [pairVec]

/-- **The coefficient does not depend on the choice of the half.** -/
theorem turnField_neg {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) (k : SL2C) (b g : (Fin 3 → ℝ) → SL2C) (φ : Fin 3 → ℝ) {u v : Circle}
    (h : (u : ℂ) = -v) (y : Fin 3 → ℝ) : turnField ψ k b g φ u y = turnField ψ k b g φ v y := by
  have h1 : quat (k * g y * rotation u) = -quat (k * g y * rotation v) := by
    rw [quat_mul_rotation, quat_mul_rotation, h, star_neg, mul_neg, mul_neg, pairVec_neg]
  have h2 : ∀ m, turnP (fun q => k * g q) y u m = -turnP (fun q => k * g q) y v m := fun m => by
    simp only [turnP, h, star_neg, mul_neg, pairVec_neg]
  have h3 : turnQ (k * g y) u = -turnQ (k * g y) v := by simp only [turnQ, h, star_neg, mul_neg, pairVec_neg]
  have h4 : ∀ a b c d : Fin 4 → ℝ, ψ ((-d) 0) * tri (tail (-a)) (tail (-b)) (tail (-c)) = ψ (d 0) * tri (tail a) (tail b) (tail c) := fun a b c d => by
    rw [Pi.neg_apply, hodd]; simp only [tri, tail, Pi.neg_apply, vec_zero, vec_one, vec_two]; ring
  simp only [turnField, turnCoeff, turnRest, turnPart, h1, h2, h3, h4]

end QOU.HyperbolicVolume.Neumann
