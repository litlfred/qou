import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.Normed.Ring.Units
import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# `1 + A` for an integral operator `A` with a continuous kernel: `finite_quotient`

One step towards `finite_codim`; see `IntegralOperator.lean`.

Archimedean step: T3 finite_quotient
-/

set_option autoImplicit false
open Set Filter Topology MeasureTheory

namespace IntegralOperator

section algebra

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

/-- If `A` differs from an operator of finite rank by one of norm less than 1, the range of `1 + A`
has finite codimension. -/
theorem finite_quotient (A F : E →L[ℂ] E) (hF : FiniteDimensional ℂ (LinearMap.range (F : E →ₗ[ℂ] E)))
    (h : ‖F - A‖ < 1) :
    FiniteDimensional ℂ (E ⧸ LinearMap.range (((1 : E →L[ℂ] E) + A : E →L[ℂ] E) : E →ₗ[ℂ] E)) := by
  obtain ⟨S, hS⟩ : IsUnit (1 - (F - A)) := isUnit_one_sub_of_norm_lt_one h
  let W : Submodule ℂ E := LinearMap.ker (F : E →ₗ[ℂ] E)
  haveI : Module.Finite ℂ (LinearMap.range (F : E →ₗ[ℂ] E)) := hF
  haveI : FiniteDimensional ℂ (E ⧸ W) :=
    Module.Finite.equiv (F : E →ₗ[ℂ] E).quotKerEquivRange.symm
  let T : E →ₗ[ℂ] E := ((S : E →L[ℂ] E) : E →ₗ[ℂ] E)
  have hT : Function.Surjective T := fun y => ⟨(↑S⁻¹ : E →L[ℂ] E) y, by
    change ((S : E →L[ℂ] E) * (↑S⁻¹ : E →L[ℂ] E)) y = y
    rw [Units.mul_inv]; rfl⟩
  let R := LinearMap.range (((1 : E →L[ℂ] E) + A : E →L[ℂ] E) : E →ₗ[ℂ] E)
  have hW : W ≤ (R.comap T) := fun x hx => by
    refine ⟨x, ?_⟩
    have hx' : F x = 0 := hx
    change _ = (S : E →L[ℂ] E) x
    rw [hS]
    simp [hx']
  exact Module.Finite.of_surjective (W.mapQ R T hW) fun y => by
    obtain ⟨y, rfl⟩ := R.mkQ_surjective y
    obtain ⟨x, rfl⟩ := hT y
    exact ⟨W.mkQ x, rfl⟩

end algebra

end IntegralOperator
