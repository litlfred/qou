/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Dynamics.Newton
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Etale.Basic
import Mathlib.RingTheory.Ideal.Quotient.Nilpotent

/-!
# A plane curve away from its branch points is étale over the base line

Let `P` be a polynomial over a commutative ring `S`. The ring `S[x]/(P)` with `P'(x)` inverted is
formally étale over `S` (`formallyEtale`). With `S = R[z]` this is the coordinate ring of the curve
`P(x, z) = 0` away from the points where `∂P/∂x = 0`. No hypothesis on `P` is needed: `P` may be
reducible, and its leading coefficient need not be a unit.
-/

set_option autoImplicit false

open Polynomial

namespace MathlibExt.CurveDifferential

universe u

variable {S : Type u} [CommRing S] (P : S[X])

/-- The ring `S[x]/(P)` with `P'(x)` inverted. -/
abbrev PlaneCurve : Type u := Localization.Away (AdjoinRoot.mk P (derivative P))

namespace PlaneCurve

/-- The function `x` on the curve. -/
noncomputable def x : PlaneCurve P := algebraMap (AdjoinRoot P) _ (AdjoinRoot.root P)

theorem aeval_x (Q : S[X]) :
    aeval (x P) Q = algebraMap (AdjoinRoot P) (PlaneCurve P) (AdjoinRoot.mk P Q) := by
  rw [x, aeval_algebraMap_apply, AdjoinRoot.aeval_eq]

/-- The equation of the curve. -/
theorem aeval_x_self : aeval (x P) P = 0 := by rw [aeval_x, AdjoinRoot.mk_self, map_zero]

/-- `P'(x)` is invertible away from the branch points. -/
theorem isUnit_aeval_x_derivative : IsUnit (aeval (x P) (derivative P)) := by
  rw [aeval_x]; exact IsLocalization.Away.algebraMap_isUnit _

variable {P}

/-- A map out of the curve is determined by the image of `x`. -/
theorem hom_ext {C : Type*} [CommRing C] [Algebra S C] {f g : PlaneCurve P →ₐ[S] C}
    (h : f (x P) = g (x P)) : f = g := by
  have h1 : f.comp (Algebra.algHom S (AdjoinRoot P) (PlaneCurve P)) =
      g.comp (Algebra.algHom S (AdjoinRoot P) (PlaneCurve P)) := AdjoinRoot.algHom_ext h
  refine AlgHom.toRingHom_injective
    (IsLocalization.ringHom_ext (Submonoid.powers (AdjoinRoot.mk P (derivative P))) ?_)
  exact RingHom.ext fun a => DFunLike.congr_fun h1 a

/-- **Points of the curve.** A root `c` of `P` with `P'(c)` a unit is the image of `x` under a map
out of the curve. -/
theorem exists_hom {C : Type*} [CommRing C] [Algebra S C] (c : C) (h0 : aeval c P = 0)
    (h1 : IsUnit (aeval c (derivative P))) : ∃ f : PlaneCurve P →ₐ[S] C, f (x P) = c := by
  let g := AdjoinRoot.liftAlgHom P (Algebra.ofId S C) c h0
  have hg : ∀ y : Submonoid.powers (AdjoinRoot.mk P (derivative P)), IsUnit (g y) := by
    rintro ⟨_, n, rfl⟩
    have e : g (AdjoinRoot.mk P (derivative P)) = aeval c (derivative P) :=
      AdjoinRoot.liftAlgHom_mk ..
    change IsUnit (g (AdjoinRoot.mk P (derivative P) ^ n))
    rw [map_pow, e]; exact h1.pow n
  refine ⟨IsLocalization.liftAlgHom (M := Submonoid.powers (AdjoinRoot.mk P (derivative P))) hg, ?_⟩
  rw [IsLocalization.liftAlgHom_apply, x, IsLocalization.lift_eq]
  exact AdjoinRoot.liftAlgHom_root ..

variable (P)

/-- **The curve is formally étale over the base line** away from its branch points: a root of `P`
with `P'` invertible lifts uniquely through a nilpotent thickening. -/
instance formallyEtale : Algebra.FormallyEtale S (PlaneCurve P) :=
  Algebra.FormallyEtale.iff_comp_bijective.2 fun C _ _ I hI => by
    have hnil : ∀ c : C, Ideal.Quotient.mk I c = 0 → IsNilpotent c := fun c hc =>
      ⟨2, by simpa [hI] using Ideal.pow_mem_pow (Ideal.Quotient.eq_zero_iff_mem.mp hc) 2⟩
    have hunit : ∀ c : C, IsUnit (Ideal.Quotient.mk I c) → IsUnit c := fun c hc =>
      (IsNilpotent.isUnit_quotient_mk_iff ⟨2, hI⟩).mp hc
    constructor
    · intro f g hfg
      refine hom_ext ((existsUnique_nilpotent_sub_and_aeval_eq_zero
        (P := P) (x := f (x P)) ?_ ?_).unique ⟨by simp, ?_⟩ ⟨hnil _ ?_, ?_⟩)
      · rw [aeval_algHom_apply, aeval_x_self, map_zero]; exact IsNilpotent.zero
      · rw [aeval_algHom_apply]; exact (isUnit_aeval_x_derivative P).map f
      · rw [aeval_algHom_apply, aeval_x_self, map_zero]
      · rw [map_sub, sub_eq_zero]; exact DFunLike.congr_fun hfg (x P)
      · rw [aeval_algHom_apply, aeval_x_self, map_zero]
    · intro f
      obtain ⟨c, hc⟩ := Ideal.Quotient.mk_surjective (f (x P))
      have hv : ∀ Q : S[X], Ideal.Quotient.mk I (aeval c Q) = f (aeval (x P) Q) := fun Q => by
        rw [← aeval_algHom_apply f, ← hc]
        exact (aeval_algHom_apply (Ideal.Quotient.mkₐ S I) c Q).symm
      have h1 : IsUnit (aeval c (derivative P)) :=
        hunit _ (by rw [hv]; exact (isUnit_aeval_x_derivative P).map f)
      obtain ⟨r, ⟨hr, hr0⟩, -⟩ := existsUnique_nilpotent_sub_and_aeval_eq_zero (P := P) (x := c)
        (hnil _ (by rw [hv, aeval_x_self, map_zero])) h1
      obtain ⟨g, hg⟩ := exists_hom r hr0
        (Polynomial.isUnit_aeval_of_isUnit_aeval_of_isNilpotent_sub h1 (by simpa using hr.neg))
      refine ⟨g, hom_ext ?_⟩
      have hr' : aeval (Ideal.Quotient.mkₐ S I r) P = 0 := by
        rw [aeval_algHom_apply, hr0, map_zero]
      have hu : IsUnit (aeval (f (x P)) (derivative P)) := by
        rw [aeval_algHom_apply]; exact (isUnit_aeval_x_derivative P).map f
      have h0 : aeval (f (x P)) P = 0 := by rw [aeval_algHom_apply, aeval_x_self, map_zero]
      rw [AlgHom.comp_apply, hg]
      refine (existsUnique_nilpotent_sub_and_aeval_eq_zero (P := P) (x := f (x P))
        (h0 ▸ IsNilpotent.zero) hu).unique ⟨?_, hr'⟩ ⟨by simp, h0⟩
      rw [← hc]
      exact hr.map (Ideal.Quotient.mk I)

end PlaneCurve

end MathlibExt.CurveDifferential
