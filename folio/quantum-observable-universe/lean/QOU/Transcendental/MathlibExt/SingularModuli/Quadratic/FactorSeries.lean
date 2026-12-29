import QOU.Transcendental.MathlibExt.SingularModuli.Quadratic.IsInvCmProd

/-!
# The modular invariant at quadratic points: `factor_series`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `factor_series`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Polynomial MathlibExt.IntegralMobius
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {n : ℤ} {f : ℂ → ℂ}

/-- The ring of all algebraic integers. -/
def algInt : Subring ℂ := (integralClosure ℤ ℂ).toSubring

/-- The factor of an upper triangular matrix: a series, with a unit as constant term. -/
theorem factor_series {n : ℕ} (hn : 0 < n) (hsq : ¬ IsSquare n) {M : IntMob n}
    (h10 : M.c = 0) (ha : 0 < M.a) (hb : 0 ≤ M.b) : ∃ (K : ℕ) (S : ℂ → ℂ),
      IsSer algInt S ∧ (S 0 ≠ 0 ∧ (S 0)⁻¹ ∈ algInt) ∧
      ∀ τ : ℂ, 0 < τ.im → (jInv τ - jInv (mob M τ)) * par n τ ^ K = S (par n τ) := by
  have hdet := M.det
  rw [h10, mul_zero, sub_zero] at hdet
  obtain ⟨a, ea⟩ := Int.eq_ofNat_of_zero_le ha.le
  obtain ⟨b, eb⟩ := Int.eq_ofNat_of_zero_le hb
  have ha' : 0 < a := by rw [ea] at ha; exact_mod_cast ha
  have hn' : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  have hadC : (a : ℂ) * (M.d : ℤ) = n := by rw [ea] at hdet; exact_mod_cast hdet
  have hd0 : ((M.d : ℤ) : ℂ) ≠ 0 := fun h => hn' (by rw [← hadC, h, mul_zero])
  set c : ℂ := cexp (π * I / n) ^ (a * b) with hc
  have hc2 : c ^ (2 * n) = 1 := by
    rw [hc, pow_right_comm, ← Complex.exp_nat_mul,
      show ((2 * n : ℕ) : ℂ) * (π * I / n) = 2 * π * I by
      push_cast; field_simp, Complex.exp_two_pi_mul_I, one_pow]
  have hc0 : c ≠ 0 := pow_ne_zero _ (exp_ne_zero _)
  have hpow : ∀ {x : ℂ} {k : ℕ}, 0 < k → x ^ k = 1 → x ∈ algInt := fun hk h =>
    IsIntegral.of_pow hk (h ▸ isIntegral_one)
  have hcA : c ∈ algInt := hpow (by omega) hc2
  have hcA' : c⁻¹ ∈ algInt := hpow (k := 2 * n) (by omega) (by
    rw [inv_pow, hc2, inv_one])
  have hc1 : ‖c‖ = 1 := norm_eq_one_of_pow_eq_one hc2 (by omega)
  have hp : ∀ τ : ℂ, par 1 (mob M τ) = c * par n τ ^ (a ^ 2) := fun τ => by
    rw [hc, par, par, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul, ← Complex.exp_add, mob, h10, ea,
      eb]
    congr 1
    push_cast
    rw [← hadC]
    have ha0 : (a : ℂ) ≠ 0 := by exact_mod_cast ha'.ne'
    rw [zero_mul, zero_add]
    generalize ((M.d : ℤ) : ℂ) = d at hd0
    field_simp
    ring
  have hdM : (0 : ℤ) < n := by exact_mod_cast hn
  have key : ∀ τ : ℂ, 0 < τ.im →
      jInv (mob M τ) * par n τ ^ (2 * a ^ 2) = c⁻¹ ^ 2 * serJ (c * par n τ ^ a ^ 2) := fun τ h => by
    have := jInv_eq (differentiableAt_mob hdM M h).2.1
    rw [hp] at this
    rw [← this]; field_simp; ring
  have key1 : ∀ τ : ℂ, 0 < τ.im → jInv τ * par n τ ^ (2 * n) = serJ (1 * par n τ ^ n) :=
    fun τ h => by rw [one_mul, (par_rules hn _).2, ← jInv_eq h, ← (par_rules hn _).2]; ring
  have s1 : IsSer algInt fun z => serJ (1 * z ^ n) := isSer_serJ.comp algInt.one_mem (by simp) hn
  have s2 : IsSer algInt fun z => c⁻¹ ^ 2 * serJ (c * z ^ a ^ 2) :=
    (isSer_const (algInt.pow_mem hcA' 2)).mul (isSer_serJ.comp hcA hc1 (by positivity))
  have hne : n ≠ a ^ 2 := fun h => hsq ⟨a, by rw [h, sq]⟩
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · refine ⟨2 * a ^ 2, fun z => z ^ (2 * a ^ 2 - 2 * n) * serJ (1 * z ^ n) -
      c⁻¹ ^ 2 * serJ (c * z ^ a ^ 2), ((isSer_id.pow _).mul s1).sub s2, ?_, fun τ h => ?_⟩
    · have e : (0 : ℂ) ^ (2 * a ^ 2 - 2 * n) = 0 := zero_pow (by omega)
      simp only [e, zero_mul, zero_sub, zero_pow (pow_ne_zero 2 ha'.ne'), mul_zero, serJ_zero,
        mul_one]
      refine ⟨neg_ne_zero.2 (pow_ne_zero 2 (inv_ne_zero hc0)), ?_⟩
      rw [inv_neg, inv_pow, inv_inv]
      exact algInt.neg_mem (algInt.pow_mem hcA 2)
    · dsimp only
      rw [sub_mul, key τ h, ← key1 τ h, mul_left_comm, ← pow_add]
      congr 3; omega
  · refine ⟨2 * n, fun z => serJ (1 * z ^ n) - z ^ (2 * n - 2 * a ^ 2) *
      (c⁻¹ ^ 2 * serJ (c * z ^ a ^ 2)), s1.sub ((isSer_id.pow _).mul s2), ?_, fun τ h => ?_⟩
    · have e : (0 : ℂ) ^ (2 * n - 2 * a ^ 2) = 0 := zero_pow (by omega)
      simp only [e, zero_mul, sub_zero, zero_pow hn.ne', mul_zero, serJ_zero]
      exact ⟨one_ne_zero, by rw [inv_one]; exact algInt.one_mem⟩
    · dsimp only
      rw [sub_mul, ← key τ h, ← key1 τ h, mul_left_comm, ← pow_add]
      congr 3; omega

end

end MathlibExt.SingularModuli
