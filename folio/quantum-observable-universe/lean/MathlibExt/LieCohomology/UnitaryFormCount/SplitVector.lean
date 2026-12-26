import MathlibExt.LieCohomology.BasicForms
import MathlibExt.LieCohomology.EndTraceFrame
import MathlibExt.LieCohomology.UnitaryFormCount.HasCount

/-!
# The scalars and the trace

Let `A ≃ ∏ End(V i)` be as in `MathlibExt.LieCohomology.UnitaryFormCount`. The sum of the real parts of the
traces (`placesTraceForm`) takes the same value on `x y` and `y x`, and its value at `1` is the sum `d` of
the ranks of the `V i` (`placesTraceForm_one`).

If a trace of a star algebra has a unit as its value at `1`, the self-adjoint elements are the sum of the
scalars and the elements of trace zero (`isSplitVector_one`).
-/

set_option autoImplicit false

namespace LieCohomology

open Finset

universe u

section Trace

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] {S : ι → Type*} [∀ i, CommRing (S i)]
variable [∀ i, StarRing (S i)] [∀ i, Algebra R (S i)] {V : ι → Type*} [∀ i, AddCommGroup (V i)]
variable [∀ i, Module (S i) (V i)] [∀ i, Module R (V i)] [∀ i, IsScalarTower R (S i) (V i)]
variable [∀ i, StarRing (Module.End (S i) (V i))] {A : Type*} [Ring A] [StarRing A] [Algebra R A]
variable (re : ∀ i, S i →ₗ[R] R) (e : A ≃⋆ₐ[R] ∀ i, Module.End (S i) (V i))

/-- The sum of the real parts of the traces over the places. -/
noncomputable def placesTraceForm : A →ₗ[R] R :=
  (∑ i, reTrace (V i) (re i) ∘ₗ LinearMap.proj i) ∘ₗ
    { toFun := e, map_add' := map_add e, map_smul' := map_smul e }

omit [∀ i, StarRing (S i)] in
theorem placesTraceForm_apply (x : A) :
    placesTraceForm re e x = ∑ i, re i (LinearMap.trace (S i) (V i) (e x i)) := by
  rw [placesTraceForm, LinearMap.comp_apply, LinearMap.sum_apply]
  rfl

omit [∀ i, StarRing (S i)] in
theorem placesTraceForm_mul_comm (x y : A) :
    placesTraceForm re e (x * y) = placesTraceForm re e (y * x) := by
  rw [placesTraceForm_apply, placesTraceForm_apply, map_mul, map_mul]
  exact sum_congr rfl fun i _ => congrArg (re i) (LinearMap.trace_mul_comm (S i) (e x i) (e y i))

variable {re} {κ : ι → Type*} [∀ i, Fintype (κ i)] (b : ∀ i, Module.Basis (κ i) (S i) (V i))
variable (hS : ∀ i, IsPlace (re i))
include b hS

omit [Fintype ι] [∀ i, StarRing (Module.End (S i) (V i))] [∀ i, Module R (V i)]
  [∀ i, IsScalarTower R (S i) (V i)] in
/-- The real part of the trace of the identity is the rank. -/
theorem re_trace_one (i : ι) : re i (LinearMap.trace (S i) (V i) 1) = (Fintype.card (κ i) : R) := by
  have : DecidableEq (κ i) := (Fintype.equivFin (κ i)).decidableEq
  have h : LinearMap.trace (S i) (V i) 1 = ∑ _k : κ i, (1 : S i) := by
    rw [LinearMap.trace_eq_matrix_trace (S i) (b i)]
    refine sum_congr rfl fun k _ => (LinearMap.toMatrix_apply ..).trans ?_
    rw [Module.End.one_apply, (b i).repr_self, Finsupp.single_eq_same]
  rw [h, sum_const, card_univ, nsmul_one, ← map_natCast (algebraMap R (S i)), (hS i).re_algebraMap]

theorem placesTraceForm_one : placesTraceForm re e 1 = ((∑ i, Fintype.card (κ i) : ℕ) : R) := by
  rw [placesTraceForm_apply, map_one, Nat.cast_sum]
  exact sum_congr rfl fun i _ => re_trace_one b hS i

end Trace

variable {R : Type*} [CommRing R] [StarRing R] [TrivialStar R]

/-- The self-adjoint element `1`. -/
def hermOne (R A : Type*) [CommRing R] [StarRing R] [TrivialStar R] [Ring A] [StarRing A] [Algebra R A]
    [StarModule R A] : selfAdjoint.submodule R A := ⟨1, star_one A⟩

/-- **The scalars split off** from the self-adjoint elements, if there is a trace whose value at `1` is
a unit. -/
theorem isSplitVector_one {A : Type u} [Ring A] [StarRing A] [Algebra R A] [StarModule R A]
    (τ : A →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) {c : R} (hc : c * τ 1 = 1) :
    IsSplitVector (commDer R A) (unitarySubst R A) (hermOne R A)
      (c • τ ∘ₗ Submodule.subtype _) := by
  refine ⟨hc, ?_, ?_, ?_, ?_⟩
  · rintro d ⟨x, -, hd⟩
    exact Subtype.ext ((hd _).trans ((congrArg₂ _ (mul_one x) (one_mul x)).trans (sub_self x)))
  · rintro a ⟨v, -, hv, ha⟩
    exact Subtype.ext ((ha _).trans ((congrArg (· * star v) (mul_one v)).trans hv))
  · rintro d ⟨x, -, hd⟩ y
    change c * τ (d y) = 0
    rw [hd, map_sub, hτ, sub_self, mul_zero]
  · rintro a ⟨v, hv, -, ha⟩ y
    change c * τ (a y) = c * τ y
    rw [ha, hτ, ← mul_assoc, hv, one_mul]

end LieCohomology
