import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.DensityEqDivSymbol
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The product of two gradients is free of divergence

Archimedean step: T3 div_wedge_grad
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

/-- The coefficients of the 1-form `df`. -/
noncomputable def grad (f : (Fin 3 → ℝ) → ℂ) (p : Fin 3 → ℝ) (k : Fin 3) : ℂ := fderiv ℝ f p (Pi.single k 1)

/-- **`d (df ∧ dg) = 0`.** -/
theorem div_wedge_grad {f g : (Fin 3 → ℝ) → ℂ} {p : Fin 3 → ℝ} (hf : ContDiffAt ℝ 2 f p) (hg : ContDiffAt ℝ 2 g p) :
    (∀ i, DifferentiableAt ℝ (fun q => wedge (grad f q) (grad g q) i) p) ∧ div (fun q => wedge (grad f q) (grad g q)) p = 0 := by
  have h2 : ∀ {f : (Fin 3 → ℝ) → ℂ}, ContDiffAt ℝ 2 f p → ∀ i, HasFDerivAt (fun q => grad f q i) ((fderiv ℝ (fderiv ℝ f) p).flip (Pi.single i 1)) p :=
    fun hf i => ((ContinuousLinearMap.apply ℝ ℂ (Pi.single i (1 : ℝ) : Fin 3 → ℝ)).hasFDerivAt.comp p
      ((hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by simp)).hasFDerivAt).congr_fderiv rfl
  have hs : ∀ {f : (Fin 3 → ℝ) → ℂ}, ContDiffAt ℝ 2 f p → ∀ i j, fderiv ℝ (fderiv ℝ f) p (Pi.single i 1) (Pi.single j 1) =
      fderiv ℝ (fderiv ℝ f) p (Pi.single j 1) (Pi.single i 1) := fun hf i j => hf.isSymmSndFDerivAt (by simp) _ _
  have hw : ∀ i j, HasFDerivAt (fun q => grad f q i * grad g q j - grad f q j * grad g q i) _ p := fun i j =>
    ((h2 hf i).mul (h2 hg j)).sub ((h2 hf j).mul (h2 hg i))
  refine ⟨fun i => by fin_cases i; exacts [(hw 1 2).differentiableAt, (hw 2 0).differentiableAt, (hw 0 1).differentiableAt], ?_⟩
  have e0 : fderiv ℝ (fun q => wedge (grad f q) (grad g q) 0) p = _ := (hw 1 2).fderiv
  have e1 : fderiv ℝ (fun q => wedge (grad f q) (grad g q) 1) p = _ := (hw 2 0).fderiv
  have e2 : fderiv ℝ (fun q => wedge (grad f q) (grad g q) 2) p = _ := (hw 0 1).fderiv
  rw [div, Fin.sum_univ_three, e0, e1, e2]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.sub_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, ContinuousLinearMap.flip_apply]
  rw [hs hf 1 0, hs hf 2 0, hs hf 2 1, hs hg 1 0, hs hg 2 0, hs hg 2 1]
  ring

end QOU.HyperbolicVolume.Neumann
