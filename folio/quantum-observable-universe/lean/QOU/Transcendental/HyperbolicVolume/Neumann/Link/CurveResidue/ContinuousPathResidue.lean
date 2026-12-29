import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnResidue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.CurveResidue.FormHMulLeft

/-!
# `continuous_pathResidue`

The residue is a continuous function on the curve.

Archimedean step: T1 continuous_pathResidue
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The residue is a continuous function on the curve. -/
theorem continuous_pathResidue {ψ : ℝ → ℝ} (hψ : Continuous ψ) {E G : ℝ → SL2C} (hE : ∀ i j, ContDiff ℝ 2 fun x => E x i j)
    (hG : ∀ i j, ContDiff ℝ 2 fun x => G x i j) : Continuous (pathResidue ψ E G) := by
  have g0 := (hG 0 0).continuous
  have g1 := (hG 0 1).continuous
  have d0 := continuous_pathDeriv hG 0 0
  have d1 := continuous_pathDeriv hG 0 1
  have hh := continuous_halfTurn
  have hc : Continuous fun z : ℝ × ℝ => torusForm ψ (G z.1 0 0) (G z.1 0 1) (pathDeriv G z.1 0 0) (pathDeriv G z.1 0 1) (halfTurn z.2) := by
    simp only [torusForm, tri, tail, pairVec]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val, Matrix.head_cons, Matrix.tail_cons]
    fun_prop
  exact (continuous_const.mul ((continuous_formH_path hE).sub (continuous_formH_path hG))).sub (continuous_const.mul
    (Complex.continuous_ofReal.comp (intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' hc _ _)))

end QOU.HyperbolicVolume.Neumann
