import QOU.Transcendental.MathlibExt.StraightDegree.Euclidean.Geometry
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs
import MathlibExt.OrderedConeProjective
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# Affine maps of determinant `1` are symmetries

Archimedean step: T3 sym

An affine map whose linear part has determinant `1` preserves volume and degree, so closed oriented quotients of Euclidean
space by such maps are covered by the general theorem.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Euclidean

open Set Filter Topology MeasureTheory Module MathlibExt.OrderedConeCocycle
  MathlibExt.AffineCoordinates

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (b : Basis (Fin d) ℝ E)
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (ν : Measure E) [ν.IsAddHaarMeasure]

/-- **Volume-preserving affine maps of determinant `1` are symmetries.** -/
theorem sym (A : E ≃ₗ[ℝ] E) (hA : LinearMap.det (A : E →ₗ[ℝ] E) = 1) (t : E) :
    (geom b).Sym ν (A.toContinuousLinearEquiv.toHomeomorph.trans (Homeomorph.addRight t)) := by
  constructor
  · refine (measurePreserving_add_right ν t).comp ⟨A.toContinuousLinearEquiv.continuous.measurable, ?_⟩
    have := Measure.map_linearMap_addHaar_eq_smul_addHaar ν (f := (A : E →ₗ[ℝ] E))
      (by rw [hA]; exact one_ne_zero)
    rw [hA] at this
    simpa using this
  · intro v y
    have h := deg_smul_vecMul (fun i => lift b (v i)) (lift b y) (A := affMat b A t)
      (by rw [det_affMat, hA]; exact one_pos) (fun _ => one_pos) one_pos
    simp only [one_smul, ← lift_affine] at h
    exact h

end MathlibExt.StraightDegree.Euclidean
