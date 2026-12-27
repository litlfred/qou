import QOU.MathlibExt.Plucker.Places
import QOU.MathlibExt.RiemannHurwitz.TransitiveWeierstrass

/-!
# Maps between curves of equal genus

`bijective_of_genus_eq`: a non-constant map between two curves of the same genus `g ≥ 2`, over an
algebraically closed field of characteristic zero, is an isomorphism. In terms of function fields: every
`k`-homomorphism `F → E` is bijective.

**Why.** For a map of degree `d` the Riemann–Hurwitz formula reads `2 g - 2 = d (2 g - 2) + deg 𝔇` with
`deg 𝔇 ≥ 0`, so `d ≤ 1`.
-/

set_option autoImplicit false

open Polynomial

namespace RiemannRoch

variable {k : Type*} [Field k] [IsAlgClosed k] [CharZero k]
  {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F] [Algebra (RatFunc k) F]
  [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F]
  [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]
  {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E] [Algebra (RatFunc k) E]
  [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
  [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E]

/-- **A non-constant map between curves of equal genus at least two is an isomorphism.** -/
theorem bijective_of_genus_eq (hg : genus k F = genus k E) (h2 : 2 ≤ genus k E) (f : F →ₐ[k] E) :
    Function.Bijective f := by
  refine ⟨f.toRingHom.injective, ?_⟩
  haveI : CharZero (RatFunc k) := charZero_of_injective_algebraMap (algebraMap k _).injective
  -- the image `K` of `F`, with the coordinate of `F`
  let K : IntermediateField k E := f.fieldRange
  let e : F ≃ₐ[k] K := AlgEquiv.ofInjectiveField f
  let t : K := e (algebraMap (RatFunc k) F RatFunc.X)
  have ht : Transcendental k t := by
    have h1 : Transcendental k (algebraMap (RatFunc k) F RatFunc.X) :=
      (transcendental_algebraMap_iff (algebraMap (RatFunc k) F).injective).2 RatFunc.transcendental_X
    exact fun h => h1 ((isAlgebraic_algHom_iff e.toAlgHom e.injective).1 h)
  haveI : Fact (Transcendental k t) := ⟨ht⟩
  haveI : Fact (Transcendental k (t : E)) :=
    ⟨(transcendental_algebraMap_iff (algebraMap K E).injective).2 ht⟩
  let K' := Rebase k K t
  let E' := Rebase k E (t : E)
  haveI : CharZero K' := charZero_of_injective_algebraMap (algebraMap k K').injective
  haveI : CharZero E' := charZero_of_injective_algebraMap (algebraMap k E').injective
  haveI : FiniteDimensional (RatFunc k) E' := finiteDimensional_rebase (k := k) (t : E)
  haveI : FiniteDimensional (RatFunc k) K' := FiniteDimensional.left (RatFunc k) K' E'
  haveI : FiniteDimensional K' E' := FiniteDimensional.right (RatFunc k) K' E'
  have hK : genus k K' = genus k E := (genus_congr (F₂ := K') (e.trans (Rebase.equiv t))).symm.trans hg
  have hE : genus k E' = genus k E := (genus_congr (F₂ := E') (Rebase.equiv (k := k) (t : E))).symm
  have hRH := riemannHurwitz_functionField k K' E'
    (closed_of_isAlgClosed' (k := k) (F := K')) (closed_of_isAlgClosed' (k := k) (F := E'))
  have hΔ := deg_nonneg (k := k) (diffDiv_nonneg (R₁ := chart₁ k K') (R₂ := chart₂ k K')
    (S₁ := chart₁ k E') (S₂ := chart₂ k E'))
  rw [hK, hE] at hRH
  have hd : 0 < Module.finrank K' E' := Module.finrank_pos
  have h2' : (2 : ℤ) ≤ genus k E := by exact_mod_cast h2
  have hd1 : Module.finrank K' E' = 1 := by
    have h3 : (Module.finrank K' E' : ℤ) ≤ 1 := by nlinarith only [hRH, hΔ, h2']
    omega
  have htop : K = ⊤ := IntermediateField.finrank_eq_one_iff_eq_top.1 hd1
  intro y
  have hy : y ∈ K := htop ▸ IntermediateField.mem_top
  exact hy

end RiemannRoch
