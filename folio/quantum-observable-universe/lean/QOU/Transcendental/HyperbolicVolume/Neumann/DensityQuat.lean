import QOU.Transcendental.HyperbolicVolume.Neumann.DotTangent
import QOU.BraidsAndKnots.NeumannFrames.Quat
import QOU.BraidsAndKnots.NeumannFrames.DensityTri

/-!
# The density of a map to the unitary elements

It is `-2` times the pullback of the volume form of the unit quaternions.

Archimedean step: T3 density_eq_sig
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm QOU.Core.SlTwoEntries QOU.Archimedean.HyperbolicManifoldVolume

theorem density_eq_sig {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p)
    (hu : ∀ᶠ q in 𝓝 p, IsUnitary (β q)) : (∀ i, DifferentiableAt ℝ (fun q => quat (β q) i) p) ∧ density β p =
      ((-2 * sig (quat (β p)) (dX (fun q => quat (β q)) p 0) (dX (fun q => quat (β q)) p 1) (dX (fun q => quat (β q)) p 2) : ℝ) : ℂ) := by
  let X : (Fin 3 → ℝ) → Fin 4 → ℝ := fun q => quat (β q)
  have hX : ∀ i, DifferentiableAt ℝ (fun q => X q i) p := fun i => by
    fin_cases i
    exacts [Complex.reCLM.differentiableAt.comp p (hβ 0 0), Complex.imCLM.differentiableAt.comp p (hβ 0 0),
      Complex.reCLM.differentiableAt.comp p (hβ 0 1), Complex.imCLM.differentiableAt.comp p (hβ 0 1)]
  refine ⟨hX, ?_⟩
  have hc : ∀ i, HasFDerivAt (fun q => (X q i : ℂ)) (Complex.ofRealCLM.comp (fderiv ℝ (fun q => X q i) p)) p := fun i =>
    Complex.ofRealCLM.hasFDerivAt.comp p (hX i).hasFDerivAt
  have hsplit : ∀ z : ℂ, z = (z.re : ℂ) + (z.im : ℂ) * Complex.I := fun z => (Complex.re_add_im z).symm
  have hst : ∀ z : ℂ, star z = (z.re : ℂ) - (z.im : ℂ) * Complex.I := fun z => by apply Complex.ext <;> simp
  have e00 : ∀ q, β q 0 0 = X q 0 + X q 1 * Complex.I := fun q => hsplit _
  have e01 : ∀ q, β q 0 1 = X q 2 + X q 3 * Complex.I := fun q => hsplit _
  have e10 : ∀ᶠ q in 𝓝 p, β q 1 0 = -X q 2 + X q 3 * Complex.I := hu.mono fun q hq => by
    rw [hq.1, hst]; show -((X q 2 : ℂ) - X q 3 * Complex.I) = _; ring
  have e11 : ∀ᶠ q in 𝓝 p, β q 1 1 = X q 0 - X q 1 * Complex.I := hu.mono fun q hq => by rw [hq.2, hst]; rfl
  have d00 : ∀ k, partialDeriv β p k 0 0 = dX X p k 0 + dX X p k 1 * Complex.I := fun k => by
    have := ((hc 0).add ((hc 1).mul_const Complex.I)).congr_of_eventuallyEq (Eventually.of_forall e00)
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) this.fderiv).trans ?_
    simp [dX, mul_comm]
  have d01 : ∀ k, partialDeriv β p k 0 1 = dX X p k 2 + dX X p k 3 * Complex.I := fun k => by
    have := ((hc 2).add ((hc 3).mul_const Complex.I)).congr_of_eventuallyEq (Eventually.of_forall e01)
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) this.fderiv).trans ?_
    simp [dX, mul_comm]
  have d10 : ∀ k, partialDeriv β p k 1 0 = -dX X p k 2 + dX X p k 3 * Complex.I := fun k => by
    have := ((hc 2).neg.add ((hc 3).mul_const Complex.I)).congr_of_eventuallyEq e10
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) this.fderiv).trans ?_
    simp [dX, mul_comm]
  have d11 : ∀ k, partialDeriv β p k 1 1 = dX X p k 0 - dX X p k 1 * Complex.I := fun k => by
    have := ((hc 0).sub ((hc 1).mul_const Complex.I)).congr_of_eventuallyEq e11
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) this.fderiv).trans ?_
    simp [dX, mul_comm]
  have hl : ∀ k, logDeriv β p k = quatLeft Complex.I (fun i => (X p i : ℂ)) (fun i => (dX X p k i : ℂ)) := fun k => by
    simp only [logDeriv, formH, formE, formF, quatLeft, left, d00, d01, d10, d11, e00 p, e01 p, e10.self_of_nhds, e11.self_of_nhds]
  have h1 : ∀ᶠ q in 𝓝 p, dot (X q) (X q) = 1 := hu.mono fun q hq => hq.dot_quat
  have h2 := dot_dX hX h1
  have cdot : ∀ x y : Fin 4 → ℝ, dot (fun i => (x i : ℂ)) (fun i => (y i : ℂ)) = (dot x y : ℝ) := fun x y => by simp [dot]
  rw [density_eq_tri, hl, hl, hl, tri_quatLeft Complex.I_sq (by rw [cdot, h1.self_of_nhds]; simp) (by rw [cdot, h2]; simp)
    (by rw [cdot, h2]; simp) (by rw [cdot, h2]; simp)]
  simp only [sig, tri, tail, vec_zero, vec_one, vec_two]
  push_cast
  rfl

end QOU.HyperbolicVolume.Neumann
