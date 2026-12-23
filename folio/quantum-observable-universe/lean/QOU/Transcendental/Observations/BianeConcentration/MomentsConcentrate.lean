/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.TransitionMomentCharacter
import QOU.Transcendental.Observations.BianeConcentration.CharactersConcentrate

/-!
# Biane's theorem: moments of the transition measure concentrate

Archimedean step: T3 `bianeTheorem1`

Proof of `BianeTheorem1` ([biane2001], Theorem 1) from `bianeTheorem2`. The moment `m_l(λ)` is the sum
of the characters `χ^λ(σ)` with weights `J^l(σ)` that do not depend on `λ`, so its deviation from
`m_l(ψ)` is the same sum of the deviations `χ^λ(σ) - ψ(σ)`. These are `O(q^{-|σ|/2})` on the diagrams
of Theorem 2, and `Σ_σ J^l(σ) q^{-|σ|/2} ≤ l! q^{l/2}`.
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset Equiv MathlibExt.PermutationLengthOverlap MathlibExt.CharacterSecondMoment
open QOU.BraidKnot QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.GelfandZetlinTrace

/-- **Biane, Theorem 1** (moments concentrate), from Theorem 2.

Cited result: arxiv-math-0006111v2#theorem:1 -/
theorem bianeTheorem1 : BianeTheorem1 := by
  intro c n hc
  obtain ⟨K, hK⟩ := bianeTheorem2 c n hc
  refine ⟨|K| * n.factorial, fun δ hδ q hq ψ p hψ hp => ?_⟩
  refine (hK δ hδ q hq ψ p hψ hp).trans_le ?_
  obtain ⟨hcard, hp0, hp1, hexp⟩ := hp
  rw [planchMass, planchMass]
  refine sum_le_sum_of_subset_of_nonneg (fun μ hμ => ?_) fun μ _ _ => hp0 μ
  obtain ⟨hμp, hgood⟩ := mem_filter.1 hμ
  refine mem_filter.2 ⟨hμp, fun l hl => ?_⟩
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  set e : ℝ := (δ + (q : ℝ)⁻¹) ^ (1 / 4 : ℝ) with he
  have he0 : 0 ≤ e := Real.rpow_nonneg (add_nonneg hδ (inv_nonneg.2 hq0.le)) _
  -- moments through characters
  have hmom : ∀ ν ∈ p.support, (transitionMoment ν l : ℂ) =
      ∑ σ : Perm (Fin q), starCoeff ℂ q l σ * normChar ν σ := fun ν hν => by
    refine (transitionMoment_eq q l ⟨ν, hcard ν hν⟩).trans (sum_congr rfl fun σ _ => ?_)
    rw [normChar, dif_pos (hcard ν hν)]; rfl
  have hψm : (psiMoment p l : ℂ) = ∑ σ : Perm (Fin q), starCoeff ℂ q l σ * ψ σ := by
    rw [psiMoment]; push_cast
    rw [sum_congr rfl fun ν hν => by rw [hmom ν hν, mul_sum], sum_comm]
    refine sum_congr rfl fun σ _ => ?_
    rw [hexp, mul_sum]
    exact sum_congr rfl fun ν _ => by ring
  -- the scale
  let r : ℝ := (q : ℝ) ^ (-(1 / 2) : ℝ)
  have hr : 0 < r := Real.rpow_pos_of_pos hq0 _
  have hrl : ∀ m : ℕ, (q : ℝ) ^ (-(m : ℝ) / 2) = r ^ m := fun m => by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hq0.le]; congr 1; ring
  have hrq : r ^ 2 * q = 1 := by
    rw [← hrl 2]
    have : (-((2 : ℕ) : ℝ) / 2) = -1 := by norm_num
    rw [this, Real.rpow_neg_one, inv_mul_cancel₀ hq0.ne']
  have hrinv : (q : ℝ) ^ ((l : ℝ) / 2) * r ^ l = 1 := by
    rw [← hrl, ← Real.rpow_add hq0]
    have : (l : ℝ) / 2 + -(l : ℝ) / 2 = 0 := by ring
    rw [this, Real.rpow_zero]
  have hr1 : r ≤ 1 := by
    have : (1 : ℝ) ≤ q := by exact_mod_cast hq
    by_contra h
    nlinarith [not_le.1 h]
  -- the deviation as a sum over words
  have h1 : ((transitionMoment μ l - psiMoment p l : ℝ) : ℂ) =
      ∑ σ : Perm (Fin q), starCoeff ℂ q l σ * (normChar μ σ - ψ σ) := by
    push_cast
    rw [hmom μ hμp, hψm, ← sum_sub_distrib]
    exact sum_congr rfl fun σ _ => by ring
  have h2 : |transitionMoment μ l - psiMoment p l| ≤
      ∑ w : Fin l → Fin q, |K| * e * r ^ len (starProd l w) := by
    rw [← Real.norm_eq_abs, ← Complex.norm_real, h1]
    refine (norm_sum_le _ _).trans ?_
    refine le_trans (le_of_eq (sum_congr rfl fun σ _ => ?_)) (sum_starCoeff_le q l
      (fun σ => ‖normChar μ σ - ψ σ‖) (fun m => |K| * e * r ^ m) (fun m => by positivity)
      fun σ hσ => ?_)
    · rw [norm_mul, starCoeff_eq, Complex.norm_natCast]
    · have h3 := hgood σ (hσ.trans hl)
      rw [hrl] at h3
      refine h3.trans (mul_le_mul_of_nonneg_right ?_ (by positivity))
      exact mul_le_mul_of_nonneg_right (le_abs_self K) he0
  have h3 : ∑ w : Fin l → Fin q, r ^ len (starProd l w) * r ^ l ≤ l.factorial := by
    have h4 := sum_letters_le hq (r := (q : ℚ)⁻¹)
      (inv_mul_cancel₀ (by exact_mod_cast hq.ne')) l
    have h5 : ∑ w : Fin l → Fin q, ((q : ℝ)⁻¹) ^ letters w ≤ l.factorial := by
      have h := (Rat.cast_le (K := ℝ)).2 h4
      push_cast at h
      exact h
    refine (sum_le_sum fun w _ => ?_).trans h5
    have h6 : (q : ℝ)⁻¹ = r ^ 2 := (eq_inv_of_mul_eq_one_left hrq).symm
    rw [h6, ← pow_mul, ← pow_add]
    exact pow_le_pow_of_le_one hr.le hr1 (by have := (two_mul_letters_le l w).1; omega)
  have hln : (l.factorial : ℝ) ≤ n.factorial := by
    exact_mod_cast Nat.factorial_le (hl.trans (Nat.div_le_self n 2))
  have hq2 : 0 < (q : ℝ) ^ ((l : ℝ) / 2) := Real.rpow_pos_of_pos hq0 _
  calc _ ≤ ∑ w : Fin l → Fin q, |K| * e * r ^ len (starProd l w) := h2
    _ = |K| * e * (∑ w : Fin l → Fin q, r ^ len (starProd l w) * r ^ l) *
          (q : ℝ) ^ ((l : ℝ) / 2) := by
        rw [← sum_mul, ← mul_sum]
        linear_combination (-(|K| * e * ∑ w : Fin l → Fin q, r ^ len (starProd l w))) * hrinv
    _ ≤ |K| * e * n.factorial * (q : ℝ) ^ ((l : ℝ) / 2) := by
        gcongr
        exact h3.trans hln
    _ = _ := by ring

end QOU.Observations.BianeConcentration
