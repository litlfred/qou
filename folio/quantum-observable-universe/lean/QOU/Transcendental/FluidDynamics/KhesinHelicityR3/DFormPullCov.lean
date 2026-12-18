import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.PullCovDot

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `KhesinHelicityR3`, step 8 of 25: `dForm_pullCov`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 dForm_pullCov
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

/-- **Naturality of the exterior derivative** (the step that needs `D²ψ` symmetric):
`d(ψ^* A)_y(u, v) = dA_{ψ y}(Dψ u, Dψ v)` for `ψ` of class `C²` at `y`. -/
theorem dForm_pullCov {ψ A : E3 → E3} {y : E3} (hψ : ContDiffAt ℝ 2 ψ y)
    (hA : DifferentiableAt ℝ A (ψ y)) (u v : E3) :
    dForm (pullCov ψ A) y u v = dForm A (ψ y) (fderiv ℝ ψ y u) (fderiv ℝ ψ y v) := by
  have hψd : DifferentiableAt ℝ ψ y := hψ.differentiableAt (by norm_num)
  have hAψ : DifferentiableAt ℝ (fun z => A (ψ z)) y := hA.comp y hψd
  have hDψ : DifferentiableAt ℝ (fderiv ℝ ψ) y :=
    (hψ.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have hcol : ∀ w : E3, DifferentiableAt ℝ (fun z => fderiv ℝ ψ z w) y := fun w =>
    hDψ.clm_apply (differentiableAt_const w)
  have hcolD : ∀ w x : E3, fderiv ℝ (fun z => fderiv ℝ ψ z w) y x =
      fderiv ℝ (fderiv ℝ ψ) y x w := fun w x => by
    rw [fderiv_clm_apply hDψ (differentiableAt_const w)]
    simp
  have hcomp : ∀ x : E3, fderiv ℝ (fun z => A (ψ z)) y x = fderiv ℝ A (ψ y) (fderiv ℝ ψ y x) :=
    fun x => by
      rw [show (fun z => A (ψ z)) = A ∘ ψ from rfl, fderiv_comp y hA hψd]
      rfl
  have hsymm := hψ.isSymmSndFDerivAt (by simp [minSmoothness_of_isRCLikeNormedField])
  unfold dForm
  simp only [pullCov_dot]
  rw [fderiv_dot_apply hAψ (hcol v), fderiv_dot_apply hAψ (hcol u), hcolD, hcolD, hcomp, hcomp,
    fderiv_dot_apply hA (differentiableAt_const _), fderiv_dot_apply hA (differentiableAt_const _),
    hsymm u v]
  simp

end QOU.FluidDynamics.KhesinHelicityR3
