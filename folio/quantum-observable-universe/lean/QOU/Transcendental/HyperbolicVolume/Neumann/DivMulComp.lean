import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralUnfold
import QOU.Transcendental.HyperbolicVolume.Neumann.PoincareExtJacobian
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.FundamentalDomainVolume
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv

/-!
# The divergence of a product at the image under a map

Archimedean step: T3 div_mul_comp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Archimedean.HyperbolicMobius

attribute [local instance] mobiusAction

/-- The divergence of `χ W` at the image of `p` under a map `φ` that takes the 2-form of `W` to that of `W'`. -/
theorem div_mul_comp {χ : (Fin 3 → ℝ) → ℝ} {W W' : (Fin 3 → ℝ) → Fin 3 → ℂ} {φ : (Fin 3 → ℝ) → Fin 3 → ℝ} {p : Fin 3 → ℝ} {c c' : ℂ}
    (hφ : DifferentiableAt ℝ φ p) (hχ : DifferentiableAt ℝ χ (φ p)) (hW : ∀ i, DifferentiableAt ℝ (fun q => W q i) (φ p))
    (h : ∀ i, c' * W (φ p) i = c * ∑ j, (fderiv ℝ φ p (Pi.single j 1) i : ℂ) * W' p j) (h' : c' * div W (φ p) = c * div W' p) :
    c' * div (fun q i => (χ q : ℂ) * W q i) (φ p) = (χ (φ p) : ℂ) * (c * div W' p) +
      c * ∑ j, (fderiv ℝ (fun q => χ (φ q)) p (Pi.single j 1) : ℂ) * W' p j := by
  have e1 : ∀ i, fderiv ℝ (fun q => (χ q : ℂ) * W q i) (φ p) (Pi.single i 1) = (χ (φ p) : ℂ) * fderiv ℝ (fun q => W q i) (φ p) (Pi.single i 1) +
      (fderiv ℝ χ (φ p) (Pi.single i 1) : ℂ) * W (φ p) i := fun i => by
    have h1 : HasFDerivAt (fun q => (χ q : ℂ)) (Complex.ofRealCLM.comp (fderiv ℝ χ (φ p))) (φ p) :=
      Complex.ofRealCLM.hasFDerivAt.comp _ hχ.hasFDerivAt
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single i 1)) (h1.mul (hW i).hasFDerivAt).fderiv).trans ?_
    simp [mul_comm]
  have e2 : div (fun q i => (χ q : ℂ) * W q i) (φ p) = (χ (φ p) : ℂ) * div W (φ p) +
      ∑ i, (fderiv ℝ χ (φ p) (Pi.single i 1) : ℂ) * W (φ p) i := by
    simp only [div, e1, Finset.sum_add_distrib, Finset.mul_sum]
  have e3 : ∀ j, (fderiv ℝ (fun q => χ (φ q)) p (Pi.single j 1) : ℂ) =
      ∑ i, (fderiv ℝ φ p (Pi.single j 1) i : ℂ) * fderiv ℝ χ (φ p) (Pi.single i 1) := fun j => by
    have : fderiv ℝ (fun q => χ (φ q)) p = (fderiv ℝ χ (φ p)).comp (fderiv ℝ φ p) := (hχ.hasFDerivAt.comp p hφ.hasFDerivAt).fderiv
    rw [this, ContinuousLinearMap.comp_apply]
    generalize fderiv ℝ φ p (Pi.single j 1) = v
    conv_lhs => rw [show v = ∑ m, v m • (Pi.single m 1 : Fin 3 → ℝ) from by ext t; simp [Finset.sum_apply, Pi.single_apply]]
    rw [map_sum]
    push_cast
    exact Finset.sum_congr rfl fun m _ => by rw [map_smul, smul_eq_mul]; push_cast; rfl
  rw [e2, mul_add, mul_left_comm, h', Finset.mul_sum]
  congr 1
  calc _ = ∑ i, (fderiv ℝ χ (φ p) (Pi.single i 1) : ℂ) * (c' * W (φ p) i) := Finset.sum_congr rfl fun i _ => by ring
    _ = _ := by
        simp only [h, e3, Fin.sum_univ_three]
        ring

end QOU.HyperbolicVolume.Neumann
