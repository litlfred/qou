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
  MathlibExt.AffineCoordinates

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (b : Basis (Fin d) ℝ E)
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (ν : Measure E) [ν.IsAddHaarMeasure]

/-- Affine hyperplanes are null. -/
theorem nullPlanes : (geom b).NullPlanes ν := fun ψ hψ => by
  let f : E →ₗ[ℝ] ℝ := (Fintype.linearCombination ℝ (Fin.tail ψ)) ∘ₗ b.equivFun.toLinearMap
  have hf : ∀ x, lift b x ⬝ᵥ ψ = ψ 0 + f x := fun x => by
    simp [lift, dotProduct, Fin.sum_univ_succ, f, Fintype.linearCombination_apply, Fin.tail]
  let A : AffineSubspace ℝ E := (AffineSubspace.mk' (-ψ 0) (⊥ : Submodule ℝ ℝ)).comap f.toAffineMap
  have hA : {y | (geom b).L y ⬝ᵥ ψ = 0} = A := by
    ext x
    show lift b x ⬝ᵥ ψ = 0 ↔ f x ∈ AffineSubspace.mk' (-ψ 0) (⊥ : Submodule ℝ ℝ)
    rw [hf, AffineSubspace.mem_mk', Submodule.mem_bot, vsub_eq_sub, sub_neg_eq_add, add_comm]
  rw [hA]
  refine Measure.addHaar_affineSubspace ν A fun htop => hψ ?_
  have h : ∀ x, ψ 0 + f x = 0 := fun x => by
    rw [← hf]
    exact (hA ▸ (htop ▸ AffineSubspace.mem_top ℝ E x : x ∈ A) : x ∈ {y | (geom b).L y ⬝ᵥ ψ = 0})
  have h0 : ψ 0 = 0 := by simpa using h 0
  funext i
  refine Fin.cases h0 (fun j => ?_) i
  have := h (b j)
  rw [h0, zero_add] at this
  simpa [f, Fintype.linearCombination_apply, Finsupp.single_apply, Fin.tail] using this

end MathlibExt.StraightDegree.Euclidean
