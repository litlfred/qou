import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.CurlEqClassical

/-!
# `KhesinHelicityR3`: `integral_curl_dot_grad`

`∫ curl A ⬝ᵥ ∇g = 0` for `A` of class `C¹` and `g` of class `C²` with compact support: integrate by parts
in each coordinate and use the symmetry of the second derivatives of `g`. The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 integral_curl_dot_grad
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- A curl is orthogonal in `L²` to every gradient of compact support. -/
theorem integral_curl_dot_grad {A : E3 → E3} {g : E3 → ℝ} (hA : ContDiff ℝ 1 A)
    (hg : ContDiff ℝ 2 g) (hs : HasCompactSupport g) :
    ∫ y, curl A y ⬝ᵥ (fun i => fderiv ℝ g y (e i)) = 0 := by
  have hgi : ∀ i, ContDiff ℝ 1 fun y => fderiv ℝ g y (e i) := fun i =>
    (hg.fderiv_right (m := 1) (by norm_num)).clm_apply contDiff_const
  have hgs : ∀ i, HasCompactSupport fun y => fderiv ℝ g y (e i) := fun i => hs.fderiv_apply ℝ (e i)
  have hAk : ∀ k, ContDiff ℝ 1 fun y => A y k := fun k => contDiff_pi.mp hA k
  have hAc : ∀ k j, Continuous fun y => fderiv ℝ (fun z => A z k) y (e j) := fun k j =>
    ((hAk k).continuous_fderiv le_rfl).clm_apply continuous_const
  have hgc : ∀ i j, Continuous fun y => fderiv ℝ (fun z => fderiv ℝ g z (e i)) y (e j) :=
    fun i j => ((hgi i).continuous_fderiv le_rfl).clm_apply continuous_const
  have hI : ∀ i j k, Integrable fun y => fderiv ℝ (fun z => A z k) y (e j) * fderiv ℝ g y (e i) :=
    fun i j k => ((hAc k j).mul (hgi i).continuous).integrable_of_hasCompactSupport (hgs i).mul_left
  have parts : ∀ i j k, ∫ y, fderiv ℝ (fun z => A z k) y (e j) * fderiv ℝ g y (e i)
      = -∫ y, A y k * fderiv ℝ (fun z => fderiv ℝ g z (e i)) y (e j) := fun i j k => by
    rw [integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable (hI i j k)
      (((hAk k).continuous.mul (hgc i j)).integrable_of_hasCompactSupport
        ((hgs i).fderiv_apply ℝ (e j)).mul_left)
      (((hAk k).continuous.mul (hgi i).continuous).integrable_of_hasCompactSupport (hgs i).mul_left)
      ((hAk k).differentiable le_rfl) ((hgi i).differentiable le_rfl), neg_neg]
  have symm : ∀ i j y, fderiv ℝ (fun z => fderiv ℝ g z (e i)) y (e j)
      = fderiv ℝ (fun z => fderiv ℝ g z (e j)) y (e i) := fun i j y => by
    have hD : DifferentiableAt ℝ (fderiv ℝ g) y :=
      (hg.fderiv_right (m := 1) (by norm_num)).differentiable le_rfl y
    have hs := hg.contDiffAt (x := y) |>.isSymmSndFDerivAt
      (by simp [minSmoothness_of_isRCLikeNormedField])
    rw [fderiv_clm_apply hD (differentiableAt_const _),
      fderiv_clm_apply hD (differentiableAt_const _)]
    simpa using hs (e j) (e i)
  have hswap : ∀ i j k, ∫ y, fderiv ℝ (fun z => A z k) y (e j) * fderiv ℝ g y (e i)
      = ∫ y, fderiv ℝ (fun z => A z k) y (e i) * fderiv ℝ g y (e j) := fun i j k => by
    rw [parts, parts]; simp_rw [symm i j]
  have hcomp : ∀ y j k, fderiv ℝ A y (e j) k = fderiv ℝ (fun z => A z k) y (e j) := fun y j k => by
    rw [(hasFDerivAt_pi'.mp (hA.differentiable le_rfl y).hasFDerivAt k).fderiv]; rfl
  have hcurl : ∀ y, curl A y ⬝ᵥ (fun i => fderiv ℝ g y (e i))
      = ((fderiv ℝ (fun z => A z 2) y (e 1) * fderiv ℝ g y (e 0)
          - fderiv ℝ (fun z => A z 2) y (e 0) * fderiv ℝ g y (e 1))
        + (fderiv ℝ (fun z => A z 0) y (e 2) * fderiv ℝ g y (e 1)
          - fderiv ℝ (fun z => A z 0) y (e 1) * fderiv ℝ g y (e 2)))
        + (fderiv ℝ (fun z => A z 1) y (e 0) * fderiv ℝ g y (e 2)
          - fderiv ℝ (fun z => A z 1) y (e 2) * fderiv ℝ g y (e 0)) := fun y => by
    rw [curl_eq_classical (hA.differentiable le_rfl y)]
    simp only [dotProduct, Fin.sum_univ_three, hcomp, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val]
    ring
  simp_rw [hcurl]
  have hJ : ∀ i j k, Integrable fun y => fderiv ℝ (fun z => A z k) y (e j) * fderiv ℝ g y (e i)
      - fderiv ℝ (fun z => A z k) y (e i) * fderiv ℝ g y (e j) := fun i j k =>
    (hI i j k).sub (hI j i k)
  have hJ0 : ∀ i j k, ∫ y, (fderiv ℝ (fun z => A z k) y (e j) * fderiv ℝ g y (e i)
      - fderiv ℝ (fun z => A z k) y (e i) * fderiv ℝ g y (e j)) = 0 := fun i j k => by
    rw [integral_sub (hI i j k) (hI j i k), hswap i j k, sub_self]
  have h12 : Integrable fun y =>
      (fderiv ℝ (fun z => A z 2) y (e 1) * fderiv ℝ g y (e 0)
        - fderiv ℝ (fun z => A z 2) y (e 0) * fderiv ℝ g y (e 1))
      + (fderiv ℝ (fun z => A z 0) y (e 2) * fderiv ℝ g y (e 1)
        - fderiv ℝ (fun z => A z 0) y (e 1) * fderiv ℝ g y (e 2)) := (hJ 0 1 2).add (hJ 1 2 0)
  rw [integral_add h12 (hJ 2 0 1), integral_add (hJ 0 1 2) (hJ 1 2 0),
    hJ0, hJ0, hJ0, add_zero, add_zero]

end QOU.FluidDynamics.KhesinHelicityR3
