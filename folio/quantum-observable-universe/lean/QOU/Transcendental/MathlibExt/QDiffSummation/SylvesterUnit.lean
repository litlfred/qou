import QOU.Transcendental.MathlibExt.QBorelLevel.RamisSauloy
import Mathlib.FieldTheory.IsAlgClosed.Spectrum
import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# Sylvester's equation

For finite-dimensional spaces `r X - A X B⁻¹ = Y` has one solution `X` for every `Y` when `r B` and
`A` have no common eigenvalue.

Archimedean step: T1 isUnit_sub_conjOp
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Polynomial MathlibExt.QBorelLevel

variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W]

theorem isUnit_sub_conjOp (r : ℂ) (A : (V →L[ℂ] V)ˣ) (B : (W →L[ℂ] W)ˣ)
    (h : Disjoint (spectrum ℂ (A : V →L[ℂ] V)) (spectrum ℂ (r • (B : W →L[ℂ] W)))) :
    IsUnit (r • (1 : (W →L[ℂ] V) →L[ℂ] (W →L[ℂ] V)) - conjOp A B) := by
  haveI : FiniteDimensional ℂ (V →L[ℂ] V) := inferInstance
  haveI : CompleteSpace (W →L[ℂ] V) := FiniteDimensional.complete ℂ _
  have hA := Algebra.IsIntegral.isIntegral (R := ℂ) (A : V →L[ℂ] V)
  have hint : ∀ {X : W →L[ℂ] V}, (A : V →L[ℂ] V).comp X = X.comp (r • (B : W →L[ℂ] W)) →
      ∀ p : ℂ[X], (aeval (A : V →L[ℂ] V) p).comp X = X.comp (aeval (r • (B : W →L[ℂ] W)) p) := by
    intro X hX p
    induction p using Polynomial.induction_on' with
    | add p q hp hq =>
      rw [map_add, map_add, ContinuousLinearMap.add_comp, ContinuousLinearMap.comp_add, hp, hq]
    | monomial n a =>
      have hpow : ((A : V →L[ℂ] V) ^ n).comp X = X.comp ((r • (B : W →L[ℂ] W)) ^ n) := by
        induction n with
        | zero => rw [pow_zero, pow_zero]; exact X.id_comp.trans X.comp_id.symm
        | succ n ih =>
          rw [pow_succ, pow_succ]
          change ((_ : V →L[ℂ] V).comp _).comp X = X.comp ((_ : W →L[ℂ] W).comp _)
          rw [ContinuousLinearMap.comp_assoc, hX, ← ContinuousLinearMap.comp_assoc, ih,
            ContinuousLinearMap.comp_assoc]
      rw [aeval_monomial, aeval_monomial, ← Algebra.smul_def, ← Algebra.smul_def,
        ContinuousLinearMap.smul_comp, ContinuousLinearMap.comp_smul, hpow]
  have hroot : ∀ x, (minpoly ℂ (A : V →L[ℂ] V)).IsRoot x → x ∈ spectrum ℂ (A : V →L[ℂ] V) := by
    intro x hx hu
    obtain ⟨g, hg⟩ := dvd_iff_isRoot.2 hx
    have hm := minpoly.monic hA
    have hg0 : g ≠ 0 := by rintro rfl; rw [mul_zero] at hg; exact hm.ne_zero hg
    have h0 := minpoly.aeval ℂ (A : V →L[ℂ] V)
    rw [hg, map_mul, map_sub, aeval_X, aeval_C, ← neg_sub, neg_mul, neg_eq_zero] at h0
    have hd := minpoly.degree_le_of_ne_zero ℂ _ hg0 (hu.mul_right_eq_zero.1 h0)
    rw [hg, degree_mul, degree_X_sub_C, degree_eq_natDegree hg0] at hd
    exact absurd hd (by norm_cast; omega)
  have hunit : IsUnit (aeval (r • (B : W →L[ℂ] W)) (minpoly ℂ (A : V →L[ℂ] V))) := by
    by_contra hn
    rw [eq_prod_roots_of_monic_of_splits_id (minpoly.monic hA) (IsAlgClosed.splits _)] at hn
    obtain ⟨x, hx, hx0⟩ := spectrum.exists_mem_of_not_isUnit_aeval_prod hn
    exact Set.disjoint_left.1 h (hroot x hx0) hx
  let T : (W →L[ℂ] V) →L[ℂ] (W →L[ℂ] V) := r • 1 - (conjOp A B : _ →L[ℂ] _)
  change IsUnit T
  have hinj : Function.Injective T := by
    refine (injective_iff_map_eq_zero _).2 fun X hX => ?_
    have h1 : r • X = ((A : V →L[ℂ] V).comp X).comp ((B⁻¹ : (W →L[ℂ] W)ˣ) : W →L[ℂ] W) :=
      sub_eq_zero.1 hX
    have h2 : (A : V →L[ℂ] V).comp X = X.comp (r • (B : W →L[ℂ] W)) := by
      rw [ContinuousLinearMap.comp_smul, ← ContinuousLinearMap.smul_comp, h1,
        ContinuousLinearMap.comp_assoc]
      exact ((congrArg _ B.inv_mul).trans (ContinuousLinearMap.comp_id _)).symm
    have h3 := hint h2 (minpoly ℂ (A : V →L[ℂ] V))
    rw [minpoly.aeval, ContinuousLinearMap.zero_comp] at h3
    have h4 := congrArg (fun T => T.comp ((hunit.unit⁻¹ : (W →L[ℂ] W)ˣ) : W →L[ℂ] W)) h3
    simp only [ContinuousLinearMap.zero_comp, ContinuousLinearMap.comp_assoc] at h4
    exact ((h4.trans (congrArg X.comp hunit.mul_val_inv)).trans X.comp_id).symm
  exact ContinuousLinearMap.isUnit_iff_bijective.2
    ⟨hinj, LinearMap.surjective_of_injective (f := T.toLinearMap) hinj⟩

end MathlibExt.QDiffSummation
