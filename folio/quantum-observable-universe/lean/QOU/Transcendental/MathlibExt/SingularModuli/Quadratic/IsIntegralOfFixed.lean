import QOU.Transcendental.MathlibExt.SingularModuli.Quadratic.FactorSeries

/-!
# The modular invariant at quadratic points: `isIntegral_of_fixed`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isIntegral_of_fixed`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Polynomial MathlibExt.IntegralMobius
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {n : ℤ} {f : ℂ → ℂ}

/-- **`j` at a fixed point of a matrix whose determinant is not a square is an algebraic
integer.** -/
theorem isIntegral_of_fixed {n : ℕ} (hn : 0 < n) (hsq : ¬ IsSquare n) (M : IntMob n) {τ : ℂ}
    (h : 0 < τ.im) (hM : IntMob.IsMob M τ τ) : IsIntegral ℤ (jInv τ) := by
  have hm : (0 : ℤ) < n := by exact_mod_cast hn
  haveI := IntMob.finite_cls hm
  haveI := Fintype.ofFinite (IntMob.Cls (n : ℤ))
  have hf : ∀ q : IntMob.Cls (n : ℤ), ∃ (K : ℕ) (S : ℂ → ℂ), IsSer algInt S ∧
      (S 0 ≠ 0 ∧ (S 0)⁻¹ ∈ algInt) ∧
      ∀ τ : ℂ, 0 < τ.im → (jInv τ - jInv (mob q.out τ)) * par n τ ^ K = S (par n τ) := fun q => by
    obtain ⟨N, hN, hc, ha, hb, -⟩ := IntMob.exists_upper hm q
    obtain ⟨K, S, h1, h2, h3⟩ := factor_series hn hsq hc ha hb
    refine ⟨K, S, h1, h2, fun τ h => ?_⟩
    rw [isInv_jInv.eq_of_cls hm (q.out_eq.trans hN.symm) h, h3 τ h]
  choose K S h1 h2 h3 using hf
  obtain ⟨P, hP, hPe, -, hPl⟩ := exists_poly hn (isInv_jInv) isSer_serJ serJ_zero
    (fun τ h => jInv_eq h) (∑ q, K q) (cmProd jInv n) (fun z => ∏ q, S q z)
    (isInv_jInv.cmProd hm) (IsSer.prod fun q _ => h1 q)
    fun τ h => by
      rw [cmProd, ← Finset.prod_pow_eq_pow_sum, ← Finset.prod_mul_distrib]
      exact Finset.prod_congr rfl fun q _ => h3 q τ h
  have hl := hPl (Finset.prod_ne_zero_iff.2 fun q _ => (h2 q).1)
  have hl0 : P.leadingCoeff ≠ 0 := by
    rw [hl]; exact Finset.prod_ne_zero_iff.2 fun q _ => (h2 q).1
  have hli : P.leadingCoeff⁻¹ ∈ algInt := by
    rw [hl, ← Finset.prod_inv_distrib]; exact algInt.prod_mem fun q _ => (h2 q).2
  have h0 : P.eval (jInv τ) = 0 := by
    rw [← hPe τ h]
    refine Finset.prod_eq_zero (Finset.mem_univ (⟦M⟧ : IntMob.Cls (n : ℤ))) ?_
    rw [isInv_jInv.eq_of_cls hm (Quotient.out_eq _) h,
      ((differentiableAt_mob hm M h).2.2 _).1 hM, sub_self]
  -- the monic multiple of `P` has integral coefficients
  let Q : ℂ[X] := C P.leadingCoeff⁻¹ * P
  have hQm : Q.Monic := by
    rw [Monic, leadingCoeff_mul, leadingCoeff_C, inv_mul_cancel₀ hl0]
  have hQ : ∀ i, Q.coeff i ∈ algInt := fun i => by
    rw [coeff_C_mul]; exact algInt.mul_mem hli (hP i)
  have hQl : Q ∈ Polynomial.lifts (algebraMap (integralClosure ℤ ℂ) ℂ) := by
    rw [Polynomial.lifts_iff_coeff_lifts]
    exact fun i => ⟨⟨Q.coeff i, hQ i⟩, rfl⟩
  obtain ⟨R, hR, -, hRm⟩ := Polynomial.lifts_and_natDegree_eq_and_monic hQl hQm
  have : IsIntegral (integralClosure ℤ ℂ) (jInv τ) := ⟨R, hRm, by
    rw [← eval_map, hR, eval_mul, h0, mul_zero]⟩
  exact isIntegral_trans _ this

end

end MathlibExt.SingularModuli
