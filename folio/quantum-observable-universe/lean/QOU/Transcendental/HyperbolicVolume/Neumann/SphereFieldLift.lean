import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityQuat
import QOU.BraidsAndKnots.NeumannFrames.LiftBasic

/-!
# The radial field of a map to the rotation group

Archimedean step: T3 sphereField_of_lift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm QOU.Archimedean.HyperbolicManifoldVolume

theorem sphereField_congr {ψ : ℝ → ℝ} {X Y : (Fin 3 → ℝ) → Fin 4 → ℝ} {p : Fin 3 → ℝ} (h : ∀ᶠ q in 𝓝 p, X q = Y q) :
    sphereField ψ X p = sphereField ψ Y p := by
  have e : ∀ k, dX X p k = dX Y p k := fun k => funext fun i => by
    have h1 : (fun q => X q i) =ᶠ[𝓝 p] fun q => Y q i := h.mono fun q hq => congrFun hq i
    simp only [dX, h1.fderiv_eq]
  simp only [sphereField, sphereCoeff, e, h.self_of_nhds]

theorem sphereField_neg {ψ : ℝ → ℝ} (hψ : ∀ t, ψ (-t) = -ψ t) (X : (Fin 3 → ℝ) → Fin 4 → ℝ) (p : Fin 3 → ℝ) :
    sphereField ψ (fun q => -X q) p = sphereField ψ X p := by
  have e : ∀ k, dX (fun q => -X q) p k = -dX X p k := fun k => funext fun i => by
    show fderiv ℝ (fun q => -X q i) p (Pi.single k 1) = -(fderiv ℝ (fun q => X q i) p (Pi.single k 1))
    rw [fderiv_fun_neg]; rfl
  have h1 : ∀ k l, sphereCoeff ψ (fun q => -X q) k l p = sphereCoeff ψ X k l p := fun k l => by
    simp only [sphereCoeff, e, Pi.neg_apply, hψ, tri, tail, vec_zero, vec_one, vec_two]; ring
  simp only [sphereField, h1]

/-- **The field does not depend on the lift.** -/
theorem sphereField_of_lift {ψ : ℝ → ℝ} (hψ : ∀ t, ψ (-t) = -ψ t) (p : Fin 3 → ℝ) (β β' : (Fin 3 → ℝ) → SL2C)
    (h : (∀ᶠ q in 𝓝 p, β' q = β q) ∨ ∀ᶠ q in 𝓝 p, β' q = -β q) :
    sphereField ψ (fun q => quat (β' q)) p = sphereField ψ (fun q => quat (β q)) p := by
  rcases h with h | h
  · exact sphereField_congr (h.mono fun q hq => by rw [hq])
  · refine (sphereField_congr (Y := fun q => -quat (β q)) (h.mono fun q hq => by rw [hq, quat_neg])).trans (sphereField_neg hψ _ p)

theorem contDiffAt_quat {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) (i : Fin 4) :
    ContDiffAt ℝ 2 (fun q => quat (β q) i) p := by
  fin_cases i
  exacts [Complex.reCLM.contDiff.contDiffAt.comp p (h 0 0), Complex.imCLM.contDiff.contDiffAt.comp p (h 0 0),
    Complex.reCLM.contDiff.contDiffAt.comp p (h 0 1), Complex.imCLM.contDiff.contDiffAt.comp p (h 0 1)]

theorem contDiffAt_sphereField {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) {X : (Fin 3 → ℝ) → Fin 4 → ℝ} {p : Fin 3 → ℝ}
    (h : ∀ i, ContDiffAt ℝ 2 (fun q => X q i) p) (i : Fin 3) : ContDiffAt ℝ 1 (fun q => sphereField ψ X q i) p := by
  have h1 : ∀ i, ContDiffAt ℝ 1 (fun q => X q i) p := fun i => (h i).of_le (by norm_num)
  have h2 : ∀ k i, ContDiffAt ℝ 1 (fun q => dX X q k i) p := fun k i =>
    ((h i).fderiv_right (m := 1) (by norm_num)).clm_apply contDiffAt_const
  have h3 : ∀ k l, ContDiffAt ℝ 1 (fun q => (sphereCoeff ψ X k l q : ℂ)) p := fun k l => by
    refine Complex.ofRealCLM.contDiff.contDiffAt.comp p ((hψ.contDiffAt.comp p (h1 0)).mul ?_)
    exact (((h1 1).mul (((h2 k 2).mul (h2 l 3)).sub ((h2 k 3).mul (h2 l 2)))).sub
      ((h2 k 1).mul (((h1 2).mul (h2 l 3)).sub ((h1 3).mul (h2 l 2))))).add
        ((h2 l 1).mul (((h1 2).mul (h2 k 3)).sub ((h1 3).mul (h2 k 2))))
  fin_cases i
  exacts [h3 1 2, h3 2 0, h3 0 1]

end QOU.HyperbolicVolume.Neumann
