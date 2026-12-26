import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The Maurer–Cartan equation for a map from `ℝ³` to `SL(2, ℂ)`

`∂ₖ(β⁻¹ ∂ᵢβ) - ∂ᵢ(β⁻¹ ∂ₖβ) = [β⁻¹ ∂ᵢβ, β⁻¹ ∂ₖβ]`. The algebra is `QOU.Core.SlTwoForm.left_comm`.

Archimedean step: T3 maurerCartan
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Core.SlTwoForm

/-- The derivatives of `β⁻¹ ∂ᵢβ`. -/
noncomputable def dLogDeriv (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (k i : Fin 3) : Fin 3 → ℂ :=
  fun m => fderiv ℝ (fun q => logDeriv β q i m) p (Pi.single k 1)

theorem logDeriv_eq_left (β : (Fin 3 → ℝ) → SL2C) (p : Fin 3 → ℝ) (k : Fin 3) : logDeriv β p k =
    left (β p 0 0) (β p 0 1) (β p 1 0) (β p 1 1) (partialDeriv β p k 0 0) (partialDeriv β p k 0 1) (partialDeriv β p k 1 0)
      (partialDeriv β p k 1 1) := by
  funext m
  fin_cases m <;> rfl

/-- The derivative of `det β = 1`. -/
theorem trace_logDeriv {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h1 : ∀ a b, DifferentiableAt ℝ (fun q => β q a b) p) (k : Fin 3) :
    β p 0 0 * partialDeriv β p k 1 1 + β p 1 1 * partialDeriv β p k 0 0 - β p 0 1 * partialDeriv β p k 1 0 -
      β p 1 0 * partialDeriv β p k 0 1 = 0 := by
  have hdet : ∀ q, β q 0 0 * β q 1 1 - β q 0 1 * β q 1 0 = 1 := fun q => (Matrix.det_fin_two _).symm.trans (β q).2
  have e1 := (((h1 0 0).hasFDerivAt.mul (h1 1 1).hasFDerivAt).sub ((h1 0 1).hasFDerivAt.mul (h1 1 0).hasFDerivAt)).fderiv
  have e2 : ((fun q => β q 0 0) * (fun q => β q 1 1) - (fun q => β q 0 1) * fun q => β q 1 0 : (Fin 3 → ℝ) → ℂ) = fun _ => 1 := funext hdet
  rw [e2, fderiv_const_apply] at e1
  have e3 := congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1)) e1
  simp at e3
  simp only [partialDeriv]
  linear_combination -e3

theorem differentiableAt_logDeriv {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) (i m : Fin 3) :
    DifferentiableAt ℝ (fun q => logDeriv β q i m) p := by
  have h1 : ∀ a b, DifferentiableAt ℝ (fun q => β q a b) p := fun a b => (hβ a b).differentiableAt (by norm_num)
  have h2 : ∀ a b, DifferentiableAt ℝ (fun q => partialDeriv β q i a b) p := fun a b =>
    (((hβ a b).fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)).clm_apply (differentiableAt_const _)
  fin_cases m
  exacts [((h1 1 1).mul (h2 0 0)).sub ((h1 0 1).mul (h2 1 0)), ((h1 1 1).mul (h2 0 1)).sub ((h1 0 1).mul (h2 1 1)),
    ((h1 0 0).mul (h2 1 0)).sub ((h1 1 0).mul (h2 0 0))]

/-- **The Maurer–Cartan equation.** -/
theorem maurerCartan {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) (k i : Fin 3) :
    dLogDeriv β p k i - dLogDeriv β p i k = br (logDeriv β p i) (logDeriv β p k) := by
  have h1 : ∀ a b, DifferentiableAt ℝ (fun q => β q a b) p := fun a b => (hβ a b).differentiableAt (by norm_num)
  have h2 : ∀ a b, DifferentiableAt ℝ (fderiv ℝ (fun q => β q a b)) p := fun a b =>
    ((hβ a b).fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  let D2 : Fin 3 → Fin 3 → Fin 2 → Fin 2 → ℂ := fun k i a b => fderiv ℝ (fderiv ℝ (fun q => β q a b)) p (Pi.single k 1) (Pi.single i 1)
  have hsym : ∀ k i a b, D2 k i a b = D2 i k a b := fun k i a b => (hβ a b).isSymmSndFDerivAt (by simp) _ _
  have h3 : ∀ i a b, HasFDerivAt (fun q => partialDeriv β q i a b) ((fderiv ℝ (fderiv ℝ (fun q => β q a b)) p).flip (Pi.single i 1)) p :=
    fun i a b => ((ContinuousLinearMap.apply ℝ ℂ (Pi.single i (1 : ℝ) : Fin 3 → ℝ)).hasFDerivAt.comp p (h2 a b).hasFDerivAt).congr_fderiv rfl
  have h4 : ∀ (a b c d a' b' c' d' : Fin 2) (k i : Fin 3),
      fderiv ℝ (fun q => β q a b * partialDeriv β q i c d - β q a' b' * partialDeriv β q i c' d') p (Pi.single k 1) =
        β p a b * D2 k i c d + partialDeriv β p k a b * partialDeriv β p i c d -
          (β p a' b' * D2 k i c' d' + partialDeriv β p k a' b' * partialDeriv β p i c' d') := fun a b c d a' b' c' d' k i => by
    refine (congrArg (fun T : (Fin 3 → ℝ) →L[ℝ] ℂ => T (Pi.single k 1))
      (((h1 a b).hasFDerivAt.mul (h3 i c d)).sub ((h1 a' b').hasFDerivAt.mul (h3 i c' d'))).fderiv).trans ?_
    simp [D2, partialDeriv, mul_comm]
  have hdet : ∀ q, β q 0 0 * β q 1 1 - β q 0 1 * β q 1 0 = 1 := fun q => (Matrix.det_fin_two _).symm.trans (β q).2
  have ht := trace_logDeriv h1
  rw [logDeriv_eq_left, logDeriv_eq_left, ← left_comm (hdet p) (ht i) (ht k)]
  funext m
  fin_cases m
  · refine (congrArg₂ (· - ·) (h4 1 1 0 0 0 1 1 0 k i) (h4 1 1 0 0 0 1 1 0 i k)).trans ?_
    rw [hsym i k, hsym i k]
    simp
    ring
  · refine (congrArg₂ (· - ·) (h4 1 1 0 1 0 1 1 1 k i) (h4 1 1 0 1 0 1 1 1 i k)).trans ?_
    rw [hsym i k, hsym i k]
    simp
    ring
  · refine (congrArg₂ (· - ·) (h4 0 0 1 0 1 0 0 0 k i) (h4 0 0 1 0 1 0 0 0 i k)).trans ?_
    rw [hsym i k, hsym i k]
    simp
    ring

end QOU.HyperbolicVolume.Neumann
