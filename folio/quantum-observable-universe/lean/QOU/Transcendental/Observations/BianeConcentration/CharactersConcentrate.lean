/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.CharacterSecondMoment
import QOU.Transcendental.Observations.BianeConcentration
import QOU.Transcendental.Observations.BianeConcentration.SecondMomentBound

/-!
# Biane's theorem: characters of symmetric groups concentrate

Archimedean step: T3 `bianeTheorem2`

Proof of `BianeTheorem2` ([biane2001], Theorem 2). Biane's proof goes through the transition measure
and non-commutative moments. For characters alone the second moment is enough: by Schur's lemma the
mean square deviation of `χ^λ(ρ)` from `ψ(ρ)` is the average of `ψ(ρ⁻¹ τ ρ τ⁻¹) - |ψ(ρ)|²` over `τ`,
which `norm_sum_sub_le` bounds by `O(δ + q⁻¹) q^{-|ρ|}`. Chebyshev's inequality for each of the
finitely many cycle types with `|ρ| ≤ n / 2`, whose number does not depend on `q`, gives the claim.
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset Equiv MathlibExt.PermutationLengthOverlap MathlibExt.CharacterSecondMoment
open QOU.BraidKnot QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification

/-- **Biane, Theorem 2** (characters concentrate).

Cited result: arxiv-math-0006111v2#theorem:2 -/
theorem bianeTheorem2 : BianeTheorem2 := by
  intro c n hc
  -- the constants
  let C : ℝ := ∑ l ∈ range (n + 1), c l
  have hC : 0 ≤ C := sum_nonneg fun l _ => (hc l).le
  have hcC : ∀ l ≤ n, c l ≤ C := fun l hl =>
    single_le_sum (fun l _ => (hc l).le) (mem_range.2 (by omega))
  let B : ℝ := (C + C ^ 2) * ∑ j ∈ range n, ((n : ℝ) ^ (j + 1)) ^ 2 * ((j : ℝ) + 1) ^ (j + 1)
  have hB : 0 ≤ B := by positivity
  let T : Finset (Multiset ℕ) := (range (n + 1)).biUnion fun m =>
    univ.image (Nat.Partition.parts : Nat.Partition m → Multiset ℕ)
  let K : ℝ := T.card * (1 + B) + 1
  have hK1 : 1 ≤ K := le_add_of_nonneg_left (by positivity)
  refine ⟨K, fun δ hδ q hq ψ p hψ hp => ?_⟩
  obtain ⟨⟨-, hcen, -⟩, hsmall, hfac⟩ := hψ
  obtain ⟨hcard, hp0, hp1, hexp⟩ := hp
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  -- normalised characters
  have hchar : ∀ μ ∈ p.support, (∀ g : Perm (Fin q), normChar μ g⁻¹ = star (normChar μ g)) ∧
      (∀ h g : Perm (Fin q), (Fintype.card (Perm (Fin q)) : ℂ) * (normChar μ h * normChar μ g) =
        ∑ τ, normChar μ (h * (τ * g * τ⁻¹))) ∧
      ∀ g τ : Perm (Fin q), normChar μ (τ * g * τ⁻¹) = normChar μ g := by
    intro μ hμ
    obtain rfl := hcard μ hμ
    have he : ∀ g : Perm (Fin μ.card), normChar μ g = nchar (spechtRep (k := ℂ) μ) g := fun g => by
      rw [normChar, dif_pos rfl]; rfl
    simp only [he]
    exact ⟨nchar_inv _, nchar_mul _ (spechtRep_stable_eq_bot_or_top μ), nchar_conj _⟩
  have hψinv : ∀ g : Perm (Fin q), ψ g⁻¹ = star (ψ g) := fun g => by
    rw [hexp, hexp, star_sum]
    refine sum_congr rfl fun μ hμ => ?_
    rw [(hchar μ hμ).1, star_mul', ← Complex.conj_ofReal (p μ)]
    simp
  -- the scale `q^{-1/2}`
  let r : ℝ := (q : ℝ) ^ (-(1 / 2) : ℝ)
  have hr : 0 < r := Real.rpow_pos_of_pos hq0 _
  have hrl : ∀ l : ℕ, (q : ℝ) ^ (-(l : ℝ) / 2) = r ^ l := fun l => by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hq0.le]; congr 1; ring
  have hrq : r ^ 2 * q = 1 := by
    rw [← hrl 2]
    have : (-((2 : ℕ) : ℝ) / 2) = -1 := by norm_num
    rw [this, Real.rpow_neg_one, inv_mul_cancel₀ hq0.ne']
  -- the small parameter
  let ε : ℝ := δ + (q : ℝ)⁻¹
  have hε : 0 < ε := add_pos_of_nonneg_of_pos hδ (inv_pos.2 hq0)
  let e : ℝ := ε ^ (1 / 4 : ℝ)
  have he : 0 < e := Real.rpow_pos_of_pos hε _
  have he2 : ε ^ (1 / 2 : ℝ) = e ^ 2 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hε.le]; norm_num
  have he4 : ε = e ^ 4 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hε.le]; norm_num
  -- the second moment
  have hvar : ∀ g : Perm (Fin q), 2 * len g ≤ n →
      ∑ μ ∈ p.support, p μ * Complex.normSq (normChar μ g - ψ g) ≤
        (1 + B) * e ^ 4 * r ^ (2 * len g) := fun g hg => by
    have h1 := sum_normSq_sub p.support p (fun μ => normChar (q := q) μ) ψ hp1 hexp
      (fun μ hμ => (hchar μ hμ).1)
      (fun μ hμ => (hchar μ hμ).2.1) g
    have h2 := norm_sum_sub_le hq hr hrq hC hδ (ψ := ψ) (n := n)
      (fun ρ hρ => by
        have := hsmall ρ hρ
        rw [hrl] at this
        exact this.trans (mul_le_mul_of_nonneg_right (hcC _ hρ) (by positivity)))
      (fun ρ σ hd hl => by
        have := hfac ρ σ hd hl
        rwa [hrl] at this)
      hcen hψinv g hg
    rw [← h1, Complex.norm_real, Fintype.card_perm, Fintype.card_fin] at h2
    have h3 := (le_abs_self _).trans h2
    have h4 : (0 : ℝ) < q.factorial := by exact_mod_cast q.factorial_pos
    refine (le_of_mul_le_mul_left h3 h4).trans ?_
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    rw [← he4]
    have h5 : B / q = B * (q : ℝ)⁻¹ := div_eq_mul_inv _ _
    have h6 : 0 ≤ B * δ := mul_nonneg hB hδ
    have h7 : 0 < (q : ℝ)⁻¹ := inv_pos.2 hq0
    change δ + B / q ≤ (1 + B) * (δ + (q : ℝ)⁻¹)
    rw [h5]; nlinarith
  -- the exceptional diagrams, sorted by cycle type
  let bad : Multiset ℕ → YoungDiagram → Prop := fun t μ => ∃ ρ : Perm (Fin q),
    ρ.cycleType = t ∧ 2 * len ρ ≤ n ∧ K * e * r ^ len ρ < ‖normChar μ ρ - ψ ρ‖
  have hbad : ∀ t, ∃ S : Finset YoungDiagram, (∀ μ ∈ p.support, bad t μ → μ ∈ S) ∧
      K ^ 2 * ∑ μ ∈ S, p μ ≤ (1 + B) * e ^ 2 := by
    intro t
    by_cases ht : ∃ ρ : Perm (Fin q), ρ.cycleType = t ∧ 2 * len ρ ≤ n
    swap
    · refine ⟨∅, fun μ _ ⟨ρ, h1, h2, _⟩ => absurd ⟨ρ, h1, h2⟩ ht, ?_⟩
      rw [sum_empty, mul_zero]; positivity
    obtain ⟨g, hg, hgn⟩ := ht
    refine ⟨p.support.filter fun μ => K * e * r ^ len g < ‖normChar μ g - ψ g‖,
      fun μ hμ ⟨ρ, h1, h2, h3⟩ => ?_, ?_⟩
    · obtain ⟨τ, rfl⟩ := isConj_iff.1 (Perm.isConj_iff_cycleType_eq.2 (hg.trans h1.symm))
      rw [len_conj, hcen, (hchar μ hμ).2.2] at h3
      exact mem_filter.2 ⟨hμ, h3⟩
    · have h1 : (K * e * r ^ len g) ^ 2 * ∑ μ ∈ p.support.filter
          (fun μ => K * e * r ^ len g < ‖normChar μ g - ψ g‖), p μ ≤
            (1 + B) * e ^ 4 * r ^ (2 * len g) := by
        refine le_trans ?_ (hvar g hgn)
        rw [mul_sum]
        refine (sum_le_sum fun μ hμ => ?_).trans
          (sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun μ _ _ =>
            mul_nonneg (hp0 μ) (Complex.normSq_nonneg _))
        rw [mul_comm, Complex.normSq_eq_norm_sq]
        refine mul_le_mul_of_nonneg_left ?_ (hp0 μ)
        exact pow_le_pow_left₀ (mul_nonneg (mul_nonneg (by linarith) he.le) (pow_nonneg hr.le _)) (mem_filter.1 hμ).2.le 2
      have h2 : 0 < e ^ 2 * r ^ (2 * len g) := by positivity
      refine le_of_mul_le_mul_left ?_ h2
      calc _ = (K * e * r ^ len g) ^ 2 * ∑ μ ∈ p.support.filter
            (fun μ => K * e * r ^ len g < ‖normChar μ g - ψ g‖), p μ := by ring
        _ ≤ _ := h1
        _ = _ := by ring
  choose S hS hSm using hbad
  have hT : ∀ ρ : Perm (Fin q), 2 * len ρ ≤ n → ρ.cycleType ∈ T := fun ρ hρ => by
    refine mem_biUnion.2 ⟨ρ.cycleType.sum, mem_range.2 ?_, mem_image.2
      ⟨⟨ρ.cycleType, fun hi => (Nat.zero_lt_two.trans_le (Perm.two_le_of_mem_cycleType hi)), rfl⟩,
        mem_univ _, rfl⟩⟩
    have := support_card_le ρ
    rw [Perm.sum_cycleType]; omega
  -- adding up
  have hsplit := sum_filter_add_sum_filter_not p.support
    (fun μ => ∀ ρ : Perm (Fin q), cycleLength ρ ≤ n / 2 →
      ‖normChar μ ρ - ψ ρ‖ ≤ K * ε ^ (1 / 4 : ℝ) * (q : ℝ) ^ (-(cycleLength ρ : ℝ) / 2)) p
  have hbadsum : ∑ μ ∈ p.support.filter (fun μ => ¬ ∀ ρ : Perm (Fin q), cycleLength ρ ≤ n / 2 →
      ‖normChar μ ρ - ψ ρ‖ ≤ K * ε ^ (1 / 4 : ℝ) * (q : ℝ) ^ (-(cycleLength ρ : ℝ) / 2)), p μ ≤
        ∑ t ∈ T, ∑ μ ∈ S t, p μ := by
    refine (sum_le_sum (g := fun μ => ∑ t ∈ T, if μ ∈ S t then p μ else 0) fun μ hμ => ?_).trans ?_
    · obtain ⟨hμ, hn⟩ := mem_filter.1 hμ
      push_neg at hn
      obtain ⟨ρ, hρ, hlt⟩ := hn
      have hρ' : 2 * len ρ ≤ n := by
        have : len ρ ≤ n / 2 := hρ
        omega
      rw [hrl] at hlt
      have hmem : μ ∈ S ρ.cycleType := hS _ μ hμ ⟨ρ, rfl, hρ', hlt⟩
      refine le_trans (le_of_eq (if_pos hmem).symm) (single_le_sum
        (f := fun t => if μ ∈ S t then p μ else 0) (fun t _ => ?_) (hT ρ hρ'))
      (try dsimp only)
      split_ifs
      · exact hp0 μ
      · exact le_rfl
    · rw [sum_comm]
      refine sum_le_sum fun t _ => ?_
      rw [sum_ite_mem]
      exact sum_le_sum_of_subset_of_nonneg inter_subset_right fun μ _ _ => hp0 μ
  have hstrict : ∑ t ∈ T, ∑ μ ∈ S t, p μ < e ^ 2 := by
    have h1 : K ^ 2 * ∑ t ∈ T, ∑ μ ∈ S t, p μ ≤ T.card * ((1 + B) * e ^ 2) := by
      rw [mul_sum, ← nsmul_eq_mul]
      exact sum_le_card_nsmul _ _ _ fun t _ => hSm t
    have h2 : (T.card : ℝ) * ((1 + B) * e ^ 2) < K ^ 2 * e ^ 2 := by
      have h3 : (T.card : ℝ) * (1 + B) < K := lt_add_one _
      have h4 : K ≤ K ^ 2 := by nlinarith
      have h5 : 0 < e ^ 2 := by positivity
      nlinarith
    exact lt_of_mul_lt_mul_left (h1.trans_lt h2) (sq_nonneg K)
  have htot : ∑ μ ∈ p.support, p μ = 1 := hp1
  rw [htot] at hsplit
  rw [planchMass, he2]
  have hfinal := hbadsum.trans_lt hstrict
  linarith

end QOU.Observations.BianeConcentration
