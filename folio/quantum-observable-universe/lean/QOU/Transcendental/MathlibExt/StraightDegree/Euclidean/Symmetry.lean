import QOU.Transcendental.MathlibExt.StraightDegree.Euclidean.Geometry
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs
import MathlibExt.OrderedConeProjective
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# Affine maps of determinant `1` are symmetries

Archimedean step: T3 sym

An affine map whose linear part has determinant `1` preserves volume and degree, so closed oriented
quotients of Euclidean space by such maps are covered by the general theorem.

**Why.** On `ℝ × E` the affine map `x ↦ A x + t` is the linear map `(s, x) ↦ (s, A x + s t)`, the
product of `1 × A` and of a shear. A shear is the square of the shear by half the vector, so its
determinant is positive.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Euclidean

open Set Filter Topology MeasureTheory Module MathlibExt.OrderedConeCocycle

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  (hr : finrank ℝ E = d) (ω : (ℝ × E) [⋀^Fin (d + 1)]→ₗ[ℝ] ℝ) (hω : ω ≠ 0)
  [MeasurableSpace E] [BorelSpace E] (ν : Measure E) [ν.IsAddHaarMeasure]

/-- The shear `(s, x) ↦ (s, x + s t)`. -/
def shear (t : E) : ℝ × E →ₗ[ℝ] ℝ × E :=
  LinearMap.id + LinearMap.inr ℝ ℝ E ∘ₗ LinearMap.toSpanSingleton ℝ E t ∘ₗ LinearMap.fst ℝ ℝ E

/-- **Volume-preserving affine maps of determinant `1` are symmetries.** -/
theorem sym (A : E ≃ₗ[ℝ] E) (hA : LinearMap.det (A : E →ₗ[ℝ] E) = 1) (t : E) :
    (geom hr ω hω).Sym ν
      (A.toContinuousLinearEquiv.toHomeomorph.trans (Homeomorph.addRight t)) := by
  constructor
  · refine (measurePreserving_add_right ν t).comp
      ⟨A.toContinuousLinearEquiv.continuous.measurable, ?_⟩
    have := Measure.map_linearMap_addHaar_eq_smul_addHaar ν (f := (A : E →ₗ[ℝ] E))
      (by rw [hA]; exact one_ne_zero)
    rw [hA] at this
    simpa using this
  · have hS : ∀ s t : E, shear s ∘ₗ shear t = shear (s + t) := fun s t => by
      ext x <;> simp [shear, add_comm]
    have hS0 : shear (0 : E) = LinearMap.id := by ext x <;> simp [shear]
    have hSd : 0 < LinearMap.det (shear t) := by
      have h1 : t = (2⁻¹ : ℝ) • t + (2⁻¹ : ℝ) • t := by rw [← add_smul]; norm_num
      have h2 : LinearMap.det (shear ((2⁻¹ : ℝ) • t)) *
          LinearMap.det (shear (-(2⁻¹ : ℝ) • t)) = 1 := by
        rw [← LinearMap.det_comp, hS, neg_smul, add_neg_cancel, hS0, LinearMap.det_id]
      rw [h1, ← hS, LinearMap.det_comp]
      exact mul_self_pos.2 (left_ne_zero_of_mul_eq_one h2)
    let B : ℝ × E →ₗ[ℝ] ℝ × E := shear t ∘ₗ LinearMap.prodMap LinearMap.id (A : E →ₗ[ℝ] E)
    have hBd : 0 < LinearMap.det B := by
      rw [LinearMap.det_comp, LinearMap.det_prodMap, LinearMap.det_id, hA, one_mul, mul_one]
      exact hSd
    have hB : ∀ x : E, B (1, x) = (1, A x + t) := fun x => by simp [B, shear]
    intro v y
    have h := deg_smul_map (A := B) (LinearMap.ker_eq_bot.1
        (not_not.1 fun h => hBd.ne' (LinearMap.det_eq_zero_iff_ker_ne_bot.2 h))) hBd
      (compLinearMap_eq_det_smul (finBasisOfFinrankEq ℝ (ℝ × E) (geom hr ω hω).rank) ω B)
      (fun i => ((1 : ℝ), v i)) (1, y) (fun _ => one_pos) one_pos
    simp only [one_smul, hB] at h
    exact h

end MathlibExt.StraightDegree.Euclidean
