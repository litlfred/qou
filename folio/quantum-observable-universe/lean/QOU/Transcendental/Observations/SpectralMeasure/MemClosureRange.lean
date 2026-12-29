import QOU.Transcendental.Observations.SpectralMeasure.Atom

/-!
# SpectralMeasure: `mem_closure_range`

One archimedean statement of `QOU.Transcendental.Observations.SpectralMeasure`.

Archimedean step: T3 mem_closure_range
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.SpectralMeasure

open MeasureTheory Filter Topology Set InnerProductSpace
open scoped CompactlySupported
open QOU.Observations.CoulombFormAlgebra

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  {K : V →L[ℂ] V} {x : V} {ν : Measure ℝ}

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable (hK : IsSelfAdjoint K)
include hK

/-- A vector orthogonal to the eigenspace of `t` is in the closure of the range of `K − t`. -/
theorem mem_closure_range {t : ℝ} {y : V} (hy : ∀ e, K e = t • e → ⟪e, y⟫ = 0) :
    y ∈ closure (range fun z => (K : V →L[ℂ] V) z - t • z) := by
  let T : V →L[ℂ] V := K - (t : ℂ) • ContinuousLinearMap.id ℂ V
  have hT : ∀ z, T z = K z - t • z := fun z => by simp [T]
  have hmem : y ∈ (LinearMap.range (T : V →ₗ[ℂ] V))ᗮᗮ := by
    rw [Submodule.mem_orthogonal]
    intro v hv
    refine hy v (sub_eq_zero.1 (ext_inner_left ℂ fun w => ?_))
    have h1 := hv (T w) (LinearMap.mem_range_self _ w)
    have := hK.isSymmetric w v
    simp only [ContinuousLinearMap.coe_coe] at this
    rw [hT, inner_sub_left, this, ← Complex.coe_smul, inner_smul_left, Complex.conj_ofReal] at h1
    rw [inner_zero_right, inner_sub_right, ← Complex.coe_smul, inner_smul_right, h1]
  rw [Submodule.orthogonal_orthogonal_eq_closure, ← SetLike.mem_coe,
    Submodule.topologicalClosure_coe] at hmem
  simp only [← hT]
  exact hmem

end QOU.Transcendental.Observations.SpectralMeasure
