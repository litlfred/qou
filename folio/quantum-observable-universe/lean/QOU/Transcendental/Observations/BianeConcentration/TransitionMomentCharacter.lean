/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Observations.BianeConcentration.StarTranspositionWords
import QOU.Core.KerovTransitionFormula

/-!
# Moments of the transition measure are character sums

For `μ ⊢ q` the `l`-th moment of the transition measure is
`m_l(μ) = Σ_{σ ∈ S_q} J^l(σ) χ^μ(σ)`, with `J` the last Jucys–Murphy element of `S_{q+1}` and `χ^μ`
the normalised character. The coefficients `J^l(σ)` do not depend on `μ`.
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset Equiv QOU.Mathlib QOU.BraidKnot QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.GelfandZetlinTrace MathlibExt.CharacterSecondMoment
open QOU.BraidKnot.JucysMurphy (jucysMurphy)

/-- The coefficient of `σ` in `J^l`. -/
noncomputable def starCoeff (q l : ℕ) (σ : Perm (Fin q)) : ℂ :=
  (jucysMurphy (k := ℂ) (q + 1) (Fin.last q) ^ l) (incl q σ)

theorem transitionMoment_eq (q l : ℕ) (μ : PartitionIndex q) :
    (transitionMoment μ.1 l : ℂ) =
      ∑ σ : Perm (Fin q), starCoeff q l σ * nchar (spechtRepAt (k := ℂ) μ.2) σ := by
  have h1 := moment_jucysMurphy_last q l μ
  have hd : ∀ ν : YoungDiagram,
      (Module.finrank ℂ (SpechtSubmodule (k := ℂ) ν) : ℂ) = (numSYT ν : ℂ) := fun ν => by
    rw [SpechtFinrankWired.specht_finrank_eq_numSYT_wired]
  have hne : ((q : ℂ) + 1) * Module.finrank ℂ (SpechtSubmodule (k := ℂ) μ.1) ≠ 0 :=
    mul_ne_zero (by exact_mod_cast q.succ_ne_zero) (finrank_specht_ne_zero μ.1)
  refine mul_left_cancel₀ hne (Eq.trans ?_ h1.symm)
  have hsum : transitionMoment μ.1 l = ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
      transitionWeight μ.1 (content s.1) * (content s.1 : ℝ) ^ l := by
    rw [transitionMoment]
    refine (sum_bij (fun (s : {s : ℕ × ℕ // IsAddableCell μ.1 s}) _ => content s.1)
      (fun s _ => (mem_minima_iff μ.1 _).2 ⟨s.1, s.2, rfl⟩)
      (fun s _ t _ h => Subtype.ext (content_injOn μ.1 s.2 t.2 h)) (fun x hx => ?_)
      fun _ _ => rfl).symm
    obtain ⟨s, hs, h⟩ := (mem_minima_iff μ.1 x).1 hx
    exact ⟨⟨s, hs⟩, mem_univ _, h⟩
  rw [hsum]
  push_cast
  rw [mul_sum]
  refine sum_congr rfl fun s _ => ?_
  rw [transitionWeight_content μ.1 s.2, hd, hd]
  have hq : (μ.1.card : ℂ) = q := by exact_mod_cast μ.2
  have hn : (numSYT μ.1 : ℂ) ≠ 0 := by rw [← hd]; exact finrank_specht_ne_zero μ.1
  have hq1 : (q : ℂ) + 1 ≠ 0 := by exact_mod_cast q.succ_ne_zero
  push_cast
  rw [hq, ← mul_assoc, mul_div_cancel₀ _ (mul_ne_zero hq1 hn)]
  rfl

/-- `J^l(σ)` counts the words whose product is `σ`. -/
theorem starCoeff_eq (q l : ℕ) (σ : Perm (Fin q)) :
    starCoeff q l σ = ((univ.filter fun w : Fin l → Fin q => starProd l w = incl q σ).card : ℂ) := by
  rw [starCoeff, jucysMurphy_last_pow, Finsupp.finset_sum_apply, card_filter]
  push_cast
  refine sum_congr rfl fun w _ => ?_
  exact Finsupp.single_apply

/-- Regrouping a sum over `S_q` with weights `J^l(σ)` as a sum over words. -/
theorem sum_starCoeff_le (q l : ℕ) (a : Perm (Fin q) → ℝ) (c : ℕ → ℝ) (hc : ∀ m, 0 ≤ c m)
    (hab : ∀ σ, MathlibExt.PermutationLengthOverlap.len σ ≤ l →
      a σ ≤ c (MathlibExt.PermutationLengthOverlap.len σ)) :
    ∑ σ : Perm (Fin q),
        ((univ.filter fun w : Fin l → Fin q => starProd l w = incl q σ).card : ℝ) * a σ ≤
      ∑ w : Fin l → Fin q, c (MathlibExt.PermutationLengthOverlap.len (starProd l w)) := by
  have h1 : ∀ σ : Perm (Fin q),
      ((univ.filter fun w : Fin l → Fin q => starProd l w = incl q σ).card : ℝ) * a σ =
        ∑ w : Fin l → Fin q, if starProd l w = incl q σ then a σ else 0 := fun σ => by
    rw [← sum_filter, sum_const, nsmul_eq_mul]
  simp only [h1]
  rw [sum_comm]
  refine sum_le_sum fun w _ => ?_
  by_cases h : ∃ σ, starProd l w = incl q σ
  · obtain ⟨σ, hσ⟩ := h
    rw [sum_eq_single σ, if_pos hσ, hσ, len_incl]
    · exact hab σ (by rw [← len_incl, ← hσ]; exact (two_mul_letters_le l w).2)
    · exact fun τ _ hτ => if_neg fun h => hτ (incl_injective q (h.symm.trans hσ))
    · exact fun h => absurd (mem_univ _) h
  · push_neg at h
    rw [sum_eq_zero fun σ _ => if_neg (h σ)]
    exact hc _

end QOU.Observations.BianeConcentration
