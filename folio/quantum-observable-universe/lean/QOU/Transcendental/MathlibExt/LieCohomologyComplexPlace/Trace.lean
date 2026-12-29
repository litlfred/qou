import Mathlib.Analysis.InnerProductSpace.Trace
import MathlibExt.LieCohomology.TraceForm
import QOU.Transcendental.MathlibExt.LieCohomologyComplexPlace

/-!
# The real part of the trace at a complex place

The real part of the complex trace is a trace form for the pair `(𝔤𝔩(V), U(V))`: it vanishes on
brackets and on `𝔲(V)`, and conjugation preserves it.

Archimedean step: T3 isTraceForm_unitary (the trace as a sum of inner products over an orthonormal
basis: it is purely imaginary on skew-adjoint endomorphisms).
-/

set_option autoImplicit false

namespace LieCohomology

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]
variable [Module ℝ V] [IsScalarTower ℝ ℂ V]

/-- The real part of the complex trace. -/
noncomputable def complexReTrace : Module.End ℂ V →ₗ[ℝ] ℝ :=
  Complex.reLm ∘ₗ (LinearMap.trace ℂ V).restrictScalars ℝ

open scoped InnerProductSpace in
theorem isTraceForm_unitary : IsTraceForm (skewAdjointEnd V) (unitaryConj V) (complexReTrace V) where
  map_lie X Y := congrArg Complex.re (trace_lie X Y)
  map_K X hX := by
    let b := stdOrthonormalBasis ℂ V
    change (LinearMap.trace ℂ V X).re = 0
    rw [X.trace_eq_sum_inner b, Complex.re_sum]
    refine Finset.sum_eq_zero fun i _ => ?_
    have h : ⟪b i, X (b i)⟫_ℂ = -⟪X (b i), b i⟫_ℂ := by
      rw [← LinearMap.adjoint_inner_left, mem_skewAdjointEnd.mp hX, LinearMap.neg_apply,
        inner_neg_left]
    have h' := congrArg Complex.re h
    rw [Complex.neg_re, ← inner_conj_symm (X (b i)), Complex.conj_re] at h'
    linarith
  map_symm g X := by
    change (LinearMap.trace ℂ V (star (g : Module.End ℂ V) * X * g)).re = _
    rw [LinearMap.trace_mul_comm, ← mul_assoc,
      show (g : Module.End ℂ V) * star (g : Module.End ℂ V) = 1 from Unitary.coe_mul_star_self g,
      one_mul]
    rfl

end LieCohomology
