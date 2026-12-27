import QOU.Core.SphereRotate
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivMulInv
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap.QuatConj

/-!
# `sphereCoeff_conj_inv`

The radial form of the conjugate of the inverse.

Archimedean step: T1 sphereCoeff_conj_inv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm QOU.Core.SphereForm

/-- The radial form of the conjugate of the inverse. -/
theorem sphereCoeff_conj_inv {ψ : ℝ → ℝ} {k : SL2C} (hk : IsUnitary k) {v : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ}
    (hv : ∀ i j, DifferentiableAt ℝ (fun q => v q i j) p) (hu : ∀ᶠ q in 𝓝 p, IsUnitary (v q)) (m l : Fin 3) :
    sphereCoeff ψ (fun q => quat (k⁻¹ * ((v q)⁻¹ * k))) m l p = -sphereCoeff ψ (fun q => quat (v q)) m l p := by
  have hdot := hk.dot_quat
  have hX : ∀ i, DifferentiableAt ℝ (fun q => quat (v q) i) p := fun i => by
    fin_cases i
    exacts [Complex.reCLM.differentiableAt.comp p (hv 0 0), Complex.imCLM.differentiableAt.comp p (hv 0 0),
      Complex.reCLM.differentiableAt.comp p (hv 0 1), Complex.imCLM.differentiableAt.comp p (hv 0 1)]
  have h1 : ∀ᶠ q in 𝓝 p, quat (k⁻¹ * ((v q)⁻¹ * k)) 0 = quat (v q) 0 ∧
      tail (quat (k⁻¹ * ((v q)⁻¹ * k))) = fun i => -rotVec (quat k) (quat (v q)) i := hu.mono fun q hq => by
    obtain ⟨a, b⟩ := quat_conj hk hq.inv
    obtain ⟨c1, c2, -, -⟩ := inv_entries (v q)
    have d0 : quat (v q)⁻¹ 0 = quat (v q) 0 := by show ((v q)⁻¹ 0 0).re = _; rw [c1, hq.2]; simp [quat]
    have d1 : quat (v q)⁻¹ 1 = -quat (v q) 1 := by show ((v q)⁻¹ 0 0).im = _; rw [c1, hq.2]; simp [quat]
    have d2 : quat (v q)⁻¹ 2 = -quat (v q) 2 := by show ((v q)⁻¹ 0 1).re = _; rw [c2]; simp [quat]
    have d3 : quat (v q)⁻¹ 3 = -quat (v q) 3 := by show ((v q)⁻¹ 0 1).im = _; rw [c2]; simp [quat]
    refine ⟨?_, ?_⟩
    · rw [a, d0]; simp only [dot] at hdot; linear_combination quat (v q) 0 * hdot
    · rw [b]; funext i
      fin_cases i <;> simp only [rotVec, d1, d2, d3] <;> simp <;> ring
  have h2 : ∀ n, tail (dX (fun q => quat (k⁻¹ * ((v q)⁻¹ * k))) p n) = fun i => -rotVec (quat k) (dX (fun q => quat (v q)) p n) i := fun n => by
    have h3 : ∀ i : Fin 3, ∀ c d e : ℝ, (∀ x, rotVec (quat k) x i = c * x 1 + d * x 2 + e * x 3) →
        fderiv ℝ (fun q => tail (quat (k⁻¹ * ((v q)⁻¹ * k))) i) p (Pi.single n 1) = -rotVec (quat k) (dX (fun q => quat (v q)) p n) i := fun i c d e hc => by
      have h4 := ((((hX 1).hasFDerivAt.const_mul c).add ((hX 2).hasFDerivAt.const_mul d)).add ((hX 3).hasFDerivAt.const_mul e)).neg
      have h5 : (fun q => tail (quat (k⁻¹ * ((v q)⁻¹ * k))) i) =ᶠ[𝓝 p] fun q => -(c * quat (v q) 1 + d * quat (v q) 2 + e * quat (v q) 3) :=
        h1.mono fun q hq => by simp only [hq.2, hc]
      rw [h5.fderiv_eq, hc]
      refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single n 1)) h4.fderiv).trans ?_
      simp [dX]
    have h7 := fun i => h3 i _ _ _ fun x => rotVec_linear _ x i
    funext i
    fin_cases i
    exacts [h7 0, h7 1, h7 2]
  simp only [sphereCoeff, h1.self_of_nhds.1, h1.self_of_nhds.2, h2]
  have h6 : ∀ a b c : Fin 3 → ℝ, tri (fun i => -a i) (fun i => -b i) (fun i => -c i) = -tri a b c := fun a b c => by simp only [tri]; ring
  rw [h6, tri_rotVec hdot]; ring

end QOU.HyperbolicVolume.Neumann
