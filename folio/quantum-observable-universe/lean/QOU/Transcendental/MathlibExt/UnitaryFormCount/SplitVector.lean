import Mathlib.LinearAlgebra.Trace
import MathlibExt.LieCohomology.BasicForms
import QOU.Transcendental.MathlibExt.UnitaryFormCount.HasCount

/-!
# The scalars and the trace

The real part of the trace, divided by its value at `1`, is a linear form on the self-adjoint
elements of `∏ End(V i)`. It is invariant under the unitary groups, and it is `1` at `1`. So the
self-adjoint elements are the sum of the real scalars and the elements of trace zero.
The overview is in `QOU.Transcendental.MathlibExt.UnitaryFormCount`.

Archimedean step: T3 isSplitVector_one (the real part of the trace is positive at `1`).
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type*) [∀ i, RCLike (𝕜 i)] (V : ι → Type u)
variable [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
variable [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)]
variable [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]
variable {A : Type u} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
variable (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))

/-- The sum of the real parts of the traces. -/
noncomputable def reTraceSum : (∀ i, Module.End (𝕜 i) (V i)) →ₗ[ℝ] ℝ :=
  ∑ i, (RCLike.reLm ∘ₗ (LinearMap.trace (𝕜 i) (V i)).restrictScalars ℝ) ∘ₗ LinearMap.proj i

variable (A) in
/-- The self-adjoint element `1`. -/
def hermOne : selfAdjoint.submodule ℝ A := ⟨1, star_one A⟩

variable {𝕜 V} in
/-- **The real scalars split off.** -/
theorem isSplitVector_one [Nonempty ι] (hV : ∀ i, 0 < Module.finrank (𝕜 i) (V i)) :
    IsSplitVector (commDer ℝ A) (unitarySubst ℝ A) (hermOne A)
      ((reTraceSum 𝕜 V (e 1))⁻¹ • reTraceSum 𝕜 V ∘ₗ
        { toFun := e, map_add' := map_add e, map_smul' := map_smul e } ∘ₗ Submodule.subtype _) := by
  have hc : ∀ X Y : ∀ i, Module.End (𝕜 i) (V i),
      reTraceSum 𝕜 V (X * Y) = reTraceSum 𝕜 V (Y * X) := fun X Y => by
    simp only [reTraceSum, LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun i _ =>
      congrArg RCLike.re (LinearMap.trace_mul_comm (𝕜 i) (X i) (Y i))
  have h0 : reTraceSum 𝕜 V (e 1) ≠ 0 := by
    rw [map_one]
    simp only [reTraceSum, LinearMap.sum_apply]
    refine (Finset.sum_pos (fun i _ => ?_) Finset.univ_nonempty).ne'
    change 0 < RCLike.re (LinearMap.trace (𝕜 i) (V i) 1)
    rw [LinearMap.trace_one, RCLike.natCast_re]
    exact Nat.cast_pos.mpr (hV i)
  refine ⟨inv_mul_cancel₀ h0, ?_, ?_, ?_, ?_⟩
  · rintro d ⟨x, -, hd⟩
    exact Subtype.ext ((hd _).trans ((congrArg₂ _ (mul_one x) (one_mul x)).trans (sub_self x)))
  · rintro a ⟨v, -, hv, ha⟩
    exact Subtype.ext ((ha _).trans ((congrArg (· * star v) (mul_one v)).trans hv))
  · rintro d ⟨x, -, hd⟩ y
    change _ * reTraceSum 𝕜 V (e (d y)) = 0
    rw [hd, map_sub, map_sub, map_mul e, map_mul e, hc, sub_self, mul_zero]
  · rintro a ⟨v, hv, -, ha⟩ y
    change _ * reTraceSum 𝕜 V (e (a y)) = _ * reTraceSum 𝕜 V (e y)
    rw [ha, map_mul e, hc, ← map_mul e, ← mul_assoc, hv, one_mul]

end LieCohomology
