import QOU.Transcendental.MathlibExt.StraightDegree.Euclidean.Geometry
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar

/-!
# Affine hyperplanes are null

Archimedean step: T3 nullPlanes

Affine hyperplanes have Haar measure zero.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Euclidean

open Set Filter Topology MeasureTheory Module MathlibExt.OrderedConeCocycle

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  (hr : finrank ℝ E = d) (ω : (ℝ × E) [⋀^Fin (d + 1)]→ₗ[ℝ] ℝ) (hω : ω ≠ 0)
  [MeasurableSpace E] [BorelSpace E] (ν : Measure E) [ν.IsAddHaarMeasure]

/-- Affine hyperplanes are null. -/
theorem nullPlanes : (geom hr ω hω).NullPlanes ν := fun ψ hψ => by
  let f : E →ₗ[ℝ] ℝ := ψ ∘ₗ LinearMap.inr ℝ ℝ E
  have hf : ∀ x : E, ψ (1, x) = ψ (1, 0) + f x := fun x => by
    rw [show ((1, x) : ℝ × E) = (1, 0) + (0, x) by simp, map_add]; rfl
  let A : AffineSubspace ℝ E :=
    (AffineSubspace.mk' (-ψ (1, 0)) (⊥ : Submodule ℝ ℝ)).comap f.toAffineMap
  have hA : {y | ψ ((geom hr ω hω).L y) = 0} = A := by
    ext x
    show ψ (1, x) = 0 ↔ f x ∈ AffineSubspace.mk' (-ψ (1, 0)) (⊥ : Submodule ℝ ℝ)
    rw [hf, AffineSubspace.mem_mk', Submodule.mem_bot, vsub_eq_sub, sub_neg_eq_add, add_comm]
  rw [hA]
  refine Measure.addHaar_affineSubspace ν A fun htop => hψ ?_
  have h : ∀ x, ψ (1, 0) + f x = 0 := fun x => by
    rw [← hf]
    exact (hA ▸ (htop ▸ AffineSubspace.mem_top ℝ E x : x ∈ A) :
      x ∈ {y | ψ ((geom hr ω hω).L y) = 0})
  have h0 : ψ (1, 0) = 0 := by simpa using h 0
  refine LinearMap.prod_ext (LinearMap.ext_ring h0) (LinearMap.ext fun x => ?_)
  have := h x
  rwa [h0, zero_add] at this

end MathlibExt.StraightDegree.Euclidean
