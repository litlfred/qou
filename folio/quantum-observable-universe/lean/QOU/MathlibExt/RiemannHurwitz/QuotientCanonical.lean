/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.RiemannHurwitz.BringOrbitsAndQuotients
import QOU.MathlibExt.RiemannHurwitz.PointDivisors
import QOU.MathlibExt.Plucker.Places

set_option autoImplicit false
set_option synthInstance.maxHeartbeats 400000

/-!
# The genus of a quotient is the genus of the fixed field

`IsQuotientGenus k H g g'` is a list of formulas that determine the number `g'`. Here is that `g'` is the genus of the field of the
functions that `H` leaves invariant: this field has a canonical divisor, for which the formula of Riemann and Roch holds with `g'`.
-/

open Polynomial IsDedekindDomain MulAction Equiv

namespace RiemannRoch

section canonical

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k] {E : Type*} [Field E] [Algebra k E]

/-- A function field with a coordinate has a canonical divisor. -/
theorem exists_isCanonicalDivisor (k E : Type*) [Field k] [IsAlgClosed k] [CharZero k] [Field E] [Algebra k E] [Algebra k[X] E]
    [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
    [Algebra.IsSeparable (RatFunc k) E] : ∃ W : curvePoints k E →₀ ℤ, IsCanonicalDivisor k (genus k E) W := by
  obtain ⟨W, hRR, -, -⟩ := riemannRoch k E closed_of_isAlgClosed'
  refine ⟨((divEquiv k E).symm W).equivMapDomain (Equiv.ofBijective _ toPoint_bijective),
    isCanonicalDivisor_of_places (fun P => ?_) hRR⟩
  conv_lhs => rw [← (divEquiv k E).apply_symm_apply W]
  rw [dcoeff_divEquiv, Finsupp.equivMapDomain_apply]
  exact congrArg _ ((Equiv.ofBijective _ toPoint_bijective).symm_apply_apply P).symm

/-- **The number `g'` of a quotient is the genus of the fixed field**: the formula of Riemann and Roch holds with it. -/
theorem IsQuotientGenus.exists_canonical [Algebra k[X] E]
    [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
    [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
    [Algebra.IsSeparable (RatFunc k) E] {H : Subgroup (E ≃ₐ[k] E)} [Finite H] {g' : ℕ}
    (hq : IsQuotientGenus k H (genus k E) g') :
    ∃ W : curvePoints k (FixedPoints.intermediateField H : IntermediateField k E) →₀ ℤ, IsCanonicalDivisor k g' W := by
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  let F : IntermediateField k E := FixedPoints.intermediateField H
  haveI : Module.Finite F E := inferInstanceAs (Module.Finite (FixedPoints.subfield H E) E)
  haveI : IsGalois F E := inferInstanceAs (IsGalois (FixedPoints.subfield H E) E)
  have hH : ∀ σ : E ≃ₐ[k] E, σ ∈ H ↔ ∀ x : F, σ (algebraMap F E x) = algebraMap F E x := by
    intro σ
    constructor
    · intro hσ x
      exact x.2 ⟨σ, hσ⟩
    · intro h
      obtain ⟨τ, hτ⟩ := (FixedPoints.toAlgAut_bijective H E).2
        (AlgEquiv.ofRingEquiv (f := σ.toRingEquiv) h)
      have : σ = τ.1 := AlgEquiv.ext fun x => (DFunLike.congr_fun hτ x).symm
      rw [this]
      exact τ.2
  obtain ⟨x, hx⟩ : ∃ x : F, Transcendental k x := by
    by_contra h
    push_neg at h
    haveI : Algebra.IsAlgebraic k F := ⟨fun x => not_not.1 (h x)⟩
    haveI : Algebra.IsAlgebraic k E := Algebra.IsAlgebraic.trans k F E
    have hinj : Function.Injective (algebraMap k[X] E) := by
      rw [injective_iff_map_eq_zero]
      intro p hp
      by_contra h0
      exact algebraMap_poly_ne_zero h0 hp
    exact (transcendental_algebraMap_iff hinj).2 (transcendental_X k)
      (Algebra.IsAlgebraic.isAlgebraic _)
  haveI : Fact (Transcendental k x) := ⟨hx⟩
  haveI hxE : Fact (Transcendental k (x : E)) :=
    ⟨(transcendental_algebraMap_iff (algebraMap F E).injective).2 hx⟩
  let F' := Rebase k F x
  let E' := Rebase k E (x : E)
  haveI : FiniteDimensional (RatFunc k) E' := finiteDimensional_rebase (k := k) (x : E)
  haveI : FiniteDimensional (RatFunc k) F' := FiniteDimensional.left (RatFunc k) F' E'
  haveI : FiniteDimensional F' E' := inferInstanceAs (Module.Finite F E)
  haveI : IsGalois F' E' := inferInstanceAs (IsGalois F E)
  have hgen : genus k E = genus k E' := genus_congr (Rebase.equiv (k := k) (x : E))
  have h1 : IsQuotientGenus k H (genus k E) (genus k F') := by
    rw [hgen]
    exact isQuotientGenus_galois (k := k) (F := F') (E := E') (H := H) hH
  rw [hq.unique h1]
  exact exists_isCanonicalDivisor k F'

end canonical

end RiemannRoch
