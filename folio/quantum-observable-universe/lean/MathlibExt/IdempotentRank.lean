import MathlibExt.FormalIntertwine
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.LinearAlgebra.FreeModule.IdealQuotient

/-!
# The rank of an idempotent

Let `M` be a finite free module over a principal ideal domain `R` of characteristic `0`.

* `trace_eq_finrank`: the trace of an idempotent is the rank of its image.
* `finrank_eq_sum`: if idempotents have the sum `1`, the ranks of their images have the sum `rank M`.
* `finrank_range_eq`: an idempotent matrix over a commutative ring has the same rank after all homomorphisms to principal ideal domains of characteristic `0`,
  if one of the homomorphisms is injective.
* `finrank_reduction`: in coordinates, the rank does not change under a homomorphism from `R` to a principal ideal domain of characteristic `0`.

Base ring: a principal ideal domain of characteristic `0`.
-/

set_option autoImplicit false

namespace GenericSolution

variable {R M : Type*} [CommRing R] [IsDomain R] [IsPrincipalIdealRing R] [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]

theorem trace_eq_finrank {e : Module.End R M} (h : e * e = e) : LinearMap.trace R M e = Module.finrank R (LinearMap.range e) :=
  LinearMap.IsProj.trace (p := LinearMap.range e) (f := e) ⟨fun v => ⟨v, rfl⟩, by rintro _ ⟨v, rfl⟩; exact LinearMap.congr_fun h v⟩

theorem finrank_eq_sum [CharZero R] {I : Type*} (S : Finset I) (P : I → Module.End R M) (hP : ∀ i, P i * P i = P i) (h1 : ∑ i ∈ S, P i = 1) :
    Module.finrank R M = ∑ i ∈ S, Module.finrank R (LinearMap.range (P i)) := by
  have h := congrArg (LinearMap.trace R M) h1
  rw [map_sum, LinearMap.trace_one, Finset.sum_congr rfl fun i _ => trace_eq_finrank (hP i)] at h
  exact_mod_cast h.symm

theorem cast_finrank {R F ι : Type*} [CommRing R] [CommRing F] [IsDomain F] [IsPrincipalIdealRing F] [Fintype ι] [DecidableEq ι] (φ : R →+* F) {T : Module.End R (ι → R)}
    (h : T * T = T) : φ (∑ a, ent T a a) = (Module.finrank F (LinearMap.range (mapEnd φ T)) : F) := by
  rw [← trace_eq_finrank (e := mapEnd φ T) (by rw [← map_mul, h]), trace_ent, map_sum]
  exact Finset.sum_congr rfl fun a _ => (ent_mapEnd φ T a a).symm

theorem finrank_range_eq {R F F' ι : Type*} [CommRing R] [CommRing F] [IsDomain F] [IsPrincipalIdealRing F] [CharZero F]
    [CommRing F'] [IsDomain F'] [IsPrincipalIdealRing F'] [CharZero F'] [Fintype ι] [DecidableEq ι] {φ : R →+* F} (hφ : Function.Injective φ) (π : R →+* F')
    {T : Module.End R (ι → R)} (h : T * T = T) :
    Module.finrank F (LinearMap.range (mapEnd φ T)) = Module.finrank F' (LinearMap.range (mapEnd π T)) := by
  have h1 := cast_finrank φ h
  have h2 : ∑ a, ent T a a = (Module.finrank F (LinearMap.range (mapEnd φ T)) : R) := hφ (by rw [h1, map_natCast])
  have h4 := cast_finrank π h
  rw [h2, map_natCast] at h4
  exact_mod_cast h4

theorem finrank_reduction {F ι : Type*} [CommRing F] [IsDomain F] [IsPrincipalIdealRing F] [CharZero F] [Fintype ι] [DecidableEq ι] (c : Module.Basis ι R M) (π : R →+* F) {e : Module.End R M} (h : e * e = e) :
    Module.finrank F (LinearMap.range (mapEnd π (c.equivFun.conjAlgEquiv R e))) = Module.finrank R (LinearMap.range e) := by
  have h1 : c.equivFun.conjAlgEquiv R e * c.equivFun.conjAlgEquiv R e = c.equivFun.conjAlgEquiv R e := by rw [← map_mul, h]
  have h2 := cast_finrank π h1
  rw [← trace_ent, show LinearMap.trace R _ (c.equivFun.conjAlgEquiv R e) = LinearMap.trace R M e from LinearMap.trace_conj' e c.equivFun, trace_eq_finrank h, map_natCast] at h2
  exact_mod_cast h2.symm

end GenericSolution
