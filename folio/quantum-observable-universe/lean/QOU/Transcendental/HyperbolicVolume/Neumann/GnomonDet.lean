import QOU.Transcendental.HyperbolicVolume.Neumann.DensityQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.DetFinThreeApply
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftFunction

/-!
# The density in the coordinates `xᵢ / x₀`

Archimedean step: T3 IsLift.density_eq_det
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm QOU.Archimedean.HyperbolicManifoldVolume

/-- **The density is `-2 x₀⁴` times the Jacobian determinant** of the map to the quotients. -/
theorem IsLift.density_eq_det {u β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h : IsLift u p β) (hu : ∀ᶠ q in 𝓝 p, IsUnitary (u q))
    (h0 : quat (β p) 0 ≠ 0) : ContDiffAt ℝ 2 (fun q => gnomon (u q)) p ∧
      density β p = ((-2 * quat (β p) 0 ^ 4 * (fderiv ℝ (fun q => gnomon (u q)) p).det : ℝ) : ℂ) := by
  have hβu : ∀ᶠ q in 𝓝 p, IsUnitary (β q) := by
    filter_upwards [hu, h.same] with q h1 h2 using h1.of_sameFrame h2.symm
  obtain ⟨hX, hd⟩ := density_eq_sig (fun i j => (h.contDiffAt i j).differentiableAt (by norm_num)) hβu
  let X : (Fin 3 → ℝ) → Fin 4 → ℝ := fun q => quat (β q)
  have hXc : ∀ i, ContDiffAt ℝ 2 (fun q => X q i) p := fun i => by
    fin_cases i
    exacts [Complex.reCLM.contDiff.contDiffAt.comp p (h.contDiffAt 0 0), Complex.imCLM.contDiff.contDiffAt.comp p (h.contDiffAt 0 0),
      Complex.reCLM.contDiff.contDiffAt.comp p (h.contDiffAt 0 1), Complex.imCLM.contDiff.contDiffAt.comp p (h.contDiffAt 0 1)]
  let s : Fin 3 → Fin 4 := ![1, 2, 3]
  have hs : ∀ (x : Fin 4 → ℝ) i, tail x i = x (s i) := fun x i => by fin_cases i <;> rfl
  have e : (fun q => gnomon (u q)) =ᶠ[𝓝 p] fun q i => X q (s i) / X q 0 := by
    filter_upwards [h.same] with q hq
    rw [hq.gnomon]; funext i; simp only [gnomon, hs, X]
  have hG : ContDiffAt ℝ 2 (fun q i => X q (s i) / X q 0) p := contDiffAt_pi.2 fun i => (hXc (s i)).div (hXc 0) h0
  refine ⟨hG.congr_of_eventuallyEq e, ?_⟩
  have h1 : ∀ k i, fderiv ℝ (fun q i => X q (s i) / X q 0) p (Pi.single k 1) i =
      (X p 0 * tail (dX X p k) i - dX X p k 0 * tail (X p) i) / X p 0 ^ 2 := fun k i => by
    have h2 : HasFDerivAt (fun q => X q (s i) / X q 0) _ p := 
      (hX (s i)).hasFDerivAt.mul ((hasFDerivAt_inv' (𝕜 := ℝ) h0).comp p (hX 0).hasFDerivAt)
    have h3 := (hasFDerivAt_pi'.1 (hG.differentiableAt (by norm_num)).hasFDerivAt i).unique h2
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℝ => T (Pi.single k 1)) h3).trans ?_
    rw [hs, hs]
    simp [dX, X]
    field_simp
    ring
  rw [e.fderiv_eq, hd]
  congr 1
  have h4 := tri_gnomonic (X p) (dX X p 0) (dX X p 1) (dX X p 2)
  have h5 : (fderiv ℝ (fun q i => X q (s i) / X q 0) p).det * X p 0 ^ 6 = X p 0 ^ 2 * sig (X p) (dX X p 0) (dX X p 1) (dX X p 2) := by
    rw [det_fin_three_apply, ← h4]
    simp only [h1, tri]
    have h0' : X p 0 ≠ 0 := h0
    field_simp
    ring
  have h6 : X p 0 ^ 4 * (fderiv ℝ (fun q i => X q (s i) / X q 0) p).det = sig (X p) (dX X p 0) (dX X p 1) (dX X p 2) := by
    refine mul_right_cancel₀ (pow_ne_zero 2 (show X p 0 ≠ 0 from h0)) ?_
    linear_combination h5
  linear_combination 2 * h6

end QOU.HyperbolicVolume.Neumann
