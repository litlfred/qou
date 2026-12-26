import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation
import QOU.BraidsAndKnots.NeumannFrames.Quat

/-!
# The radial 2-form of a rotation that turns around an axis

Archimedean step: T3 sphereCoeff_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The four real coordinates of two complex numbers. -/
def pairVec (a b : ℂ) : Fin 4 → ℝ := ![a.re, a.im, b.re, b.im]

theorem quat_mul_rotation (g : SL2C) (u : Circle) : quat (g * rotation u) = pairVec (g 0 0 * u) (g 0 1 * star (u : ℂ)) := by
  obtain ⟨h0, h1⟩ := mul_rotation_entry g u 0
  rw [quat, h0, h1]; rfl

/-- The derivative of the coordinates without the turning. -/
noncomputable def turnP (g : (Fin 3 → ℝ) → SL2C) (y : Fin 3 → ℝ) (u : Circle) (k : Fin 3) : Fin 4 → ℝ :=
  pairVec (partialDeriv g y k 0 0 * u) (partialDeriv g y k 0 1 * star (u : ℂ))

/-- The derivative of the coordinates by the angle. -/
noncomputable def turnQ (g : SL2C) (u : Circle) : Fin 4 → ℝ :=
  pairVec (Complex.I / 2 * (g 0 0 * u)) (-(Complex.I / 2) * (g 0 1 * star (u : ℂ)))

theorem dX_mul_rotation {g : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hg : ∀ i j, DifferentiableAt ℝ (fun q => g q i j) y) (hε : HasHalfAngle ε y φ) (k : Fin 3) (i : Fin 4) :
    dX (fun q => quat (g q * rotation (ε q))) y k i = turnP g y (ε y) k i + φ k * turnQ (g y) (ε y) i := by
  have h1 := hε.1.hasFDerivAt
  have h1' : HasFDerivAt (fun q => star (ε q : ℂ)) (Complex.conjCLE.toContinuousLinearMap.comp (fderiv ℝ (fun y => (ε y : ℂ)) y)) y :=
    Complex.conjCLE.toContinuousLinearMap.hasFDerivAt.comp y h1
  have ha := (hg 0 0).hasFDerivAt.mul h1
  have hb := (hg 0 1).hasFDerivAt.mul h1'
  have ea : ((g y 0 0 : ℂ) • fderiv ℝ (fun y => (ε y : ℂ)) y + (ε y : ℂ) • fderiv ℝ (fun q => (g q 0 0 : ℂ)) y) (Pi.single k 1) =
      partialDeriv g y k 0 0 * ε y + φ k * (Complex.I / 2 * (g y 0 0 * ε y)) := by
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, hε.2 k, partialDeriv]; ring
  have eb : ((g y 0 1 : ℂ) • Complex.conjCLE.toContinuousLinearMap.comp (fderiv ℝ (fun y => (ε y : ℂ)) y) +
      star (ε y : ℂ) • fderiv ℝ (fun q => (g q 0 1 : ℂ)) y) (Pi.single k 1) =
      partialDeriv g y k 0 1 * star (ε y : ℂ) + φ k * (-(Complex.I / 2) * (g y 0 1 * star (ε y : ℂ))) := by
    simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, partialDeriv, ContinuousLinearMap.comp_apply, hε.2 k]
    simp
    rw [show (starRingEnd ℂ) (2 : ℂ) = 2 from map_ofNat _ 2]
    ring
  have hq : ∀ q, quat (g q * rotation (ε q)) = pairVec (g q 0 0 * ε q) (g q 0 1 * star (ε q : ℂ)) := fun q => quat_mul_rotation _ _
  have r : ∀ (c : ℝ) (z w : ℂ), (z + c * w).re = z.re + c * w.re ∧ (z + c * w).im = z.im + c * w.im := fun c z w => by simp
  simp only [dX, hq]
  fin_cases i
  · refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single k 1)) (Complex.reCLM.hasFDerivAt.comp y ha).fderiv).trans ?_
    exact (congrArg Complex.re ea).trans (r _ _ _).1
  · refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single k 1)) (Complex.imCLM.hasFDerivAt.comp y ha).fderiv).trans ?_
    exact (congrArg Complex.im ea).trans (r _ _ _).2
  · refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single k 1)) (Complex.reCLM.hasFDerivAt.comp y hb).fderiv).trans ?_
    exact (congrArg Complex.re eb).trans (r _ _ _).1
  · refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single k 1)) (Complex.imCLM.hasFDerivAt.comp y hb).fderiv).trans ?_
    exact (congrArg Complex.im eb).trans (r _ _ _).2

/-- **The radial form.** -/
theorem sphereCoeff_mul_rotation {ψ : ℝ → ℝ} {g : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hg : ∀ i j, DifferentiableAt ℝ (fun q => g q i j) y) (hε : HasHalfAngle ε y φ) (k l : Fin 3) :
    sphereCoeff ψ (fun q => quat (g q * rotation (ε q))) k l y = ψ (quat (g y * rotation (ε y)) 0) *
      (tri (tail (quat (g y * rotation (ε y)))) (tail (turnP g y (ε y) k)) (tail (turnP g y (ε y) l)) +
        φ l * tri (tail (quat (g y * rotation (ε y)))) (tail (turnP g y (ε y) k)) (tail (turnQ (g y) (ε y))) -
          φ k * tri (tail (quat (g y * rotation (ε y)))) (tail (turnP g y (ε y) l)) (tail (turnQ (g y) (ε y)))) := by
  simp only [sphereCoeff, tri, tail, dX_mul_rotation hg hε, vec_zero, vec_one, vec_two]
  ring

end QOU.HyperbolicVolume.Neumann
