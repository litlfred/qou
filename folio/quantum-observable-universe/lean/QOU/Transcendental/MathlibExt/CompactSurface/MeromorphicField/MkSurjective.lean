import QOU.Transcendental.MathlibExt.CompactSurface.MeromorphicField.EventuallyNeZero

/-!
# The field of meromorphic functions on a Riemann surface: `mk_surjective`

One step towards `regular_spec`; see `MeromorphicField.lean`.

Archimedean step: T3 mk_surjective
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology
open scoped Manifold ContDiff

namespace CompactSurface

variable (X : Type u) [TopologicalSpace X] [ChartedSpace ℂ X]
variable {X}

instance nullIdeal_isMaximal [T1Space X] [PreconnectedSpace X] [Nonempty X] :
    (nullIdeal X).IsMaximal := by
  refine Ideal.isMaximal_iff.2 ⟨fun h => ?_, fun J f hJ hf hfJ => ?_⟩
  · obtain ⟨x⟩ := ‹Nonempty X›
    haveI := neBot_punctured x
    obtain ⟨y, hy⟩ := (h x).exists
    exact one_ne_zero hy
  · have h1 : f * merInv f - 1 ∈ nullIdeal X := fun x => by
      filter_upwards [eventually_ne_zero hf x] with y hy
      change (f : X → ℂ) y * ((f : X → ℂ) y)⁻¹ - 1 = 0
      rw [mul_inv_cancel₀ hy, sub_self]
    have h2 := J.sub_mem (J.mul_mem_right (merInv f) hfJ) (hJ h1)
    rwa [sub_sub_cancel] at h2

variable (X) in
/-- **The field of meromorphic functions.** -/
def Mero : Type u := merFun X ⧸ nullIdeal X

section field

variable [T1Space X] [PreconnectedSpace X] [Nonempty X]

noncomputable instance : Field (Mero X) :=
  letI := Ideal.Quotient.field (nullIdeal X)
  inferInstanceAs (Field (merFun X ⧸ nullIdeal X))

noncomputable instance : Algebra ℂ (Mero X) :=
  inferInstanceAs (Algebra ℂ (merFun X ⧸ nullIdeal X))

/-- The class of a function. -/
noncomputable def mk : merFun X →ₐ[ℂ] Mero X := Ideal.Quotient.mkₐ ℂ (nullIdeal X)

theorem mk_surjective : Function.Surjective (mk (X := X)) := Ideal.Quotient.mk_surjective

end field

end CompactSurface
