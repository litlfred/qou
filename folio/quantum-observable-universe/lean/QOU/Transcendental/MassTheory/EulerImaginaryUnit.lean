import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Euler's formula for a square root of `-1`

For `prop:photon-vertex-sl2`, last paragraph.
Archimedean step: T1 exp_smul_of_mul_self
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory

/-- **Euler's formula.** Let `A` be a real algebra with a Hausdorff topology in which the operations are
continuous, and `J² = -1` in `A`. Then `exp (θ J) = cos θ + sin θ J`. -/
theorem exp_smul_of_mul_self {A : Type*} [Ring A] [Algebra ℝ A] [TopologicalSpace A] [IsTopologicalRing A]
    [ContinuousSMul ℝ A] [T2Space A] {J : A} (hJ : J * J = -1) (θ : ℝ) :
    NormedSpace.exp ℝ (θ • J) = Real.cos θ • (1 : A) + Real.sin θ • J := by
  let f : ℂ →ₐ[ℝ] A := Complex.lift ⟨J, hJ⟩
  have hf : Continuous f := f.toLinearMap.continuous_of_finiteDimensional
  have h1 : f (NormedSpace.exp ℝ ((θ : ℂ) * Complex.I)) = NormedSpace.exp ℝ (f ((θ : ℂ) * Complex.I)) := by
    have hs := (NormedSpace.expSeries_summable' (𝕂 := ℝ) ((θ : ℂ) * Complex.I)).hasSum.map f hf
    simp only [NormedSpace.exp_eq_tsum]
    rw [← hs.tsum_eq]
    exact tsum_congr fun n => by simp only [Function.comp_apply, map_smul, map_pow]
  have h2 : f ((θ : ℂ) * Complex.I) = θ • J := by
    simp [f, Complex.lift_apply, Complex.liftAux_apply]
  rw [← h2, ← h1, NormedSpace.exp_eq_exp ℝ ℂ, ← Complex.exp_eq_exp_ℂ, Complex.exp_mul_I,
    ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  simp [f, Complex.lift_apply, Complex.liftAux_apply, Algebra.algebraMap_eq_smul_one, Complex.cos_ofReal_re,
    Complex.sin_ofReal_re, Complex.cos_ofReal_im, Complex.sin_ofReal_im]

end QOU.Transcendental.MassTheory
