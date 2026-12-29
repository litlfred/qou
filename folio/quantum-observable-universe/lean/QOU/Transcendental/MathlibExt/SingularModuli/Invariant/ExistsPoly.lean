import QOU.Transcendental.MathlibExt.SingularModuli.Invariant.DvdOfExp

/-!
# Invariant functions are polynomials in `j`: `exists_poly`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `exists_poly`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology ModularForm ModularGroup CongruenceSubgroup Polynomial
open scoped Real MatrixGroups Manifold

namespace MathlibExt.SingularModuli

noncomputable section

variable {f g : ℂ → ℂ}

/-- **An invariant function with a series is a polynomial in `j`**, with coefficients in the ring
of the series and with the constant term of the series as leading coefficient. -/
theorem exists_poly {n : ℕ} (hn : 0 < n) {A : Subring ℂ} {j J : ℂ → ℂ} (hj : IsInv j)
    (hJ : IsSer A J) (hJ0 : J 0 = 1) (hjJ : ∀ τ : ℂ, 0 < τ.im → j τ * par 1 τ ^ 2 = J (par 1 τ)) :
    ∀ (N : ℕ) (f S : ℂ → ℂ), IsInv f → IsSer A S →
      (∀ τ : ℂ, 0 < τ.im → f τ * par n τ ^ N = S (par n τ)) →
      ∃ P : ℂ[X], (∀ i, P.coeff i ∈ A) ∧ (∀ τ : ℂ, 0 < τ.im → f τ = P.eval (j τ)) ∧
        2 * n * P.natDegree ≤ N ∧ (S 0 ≠ 0 → P.leadingCoeff = S 0) := by
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
  intro f S hf hS h
  -- division by the parameter when the constant term is zero
  have low : ∀ (f' S' : ℂ → ℂ), IsInv f' → IsSer A S' → S' 0 = 0 → 0 < N →
      (∀ τ : ℂ, 0 < τ.im → f' τ * par n τ ^ N = S' (par n τ)) →
      ∃ P : ℂ[X], (∀ i, P.coeff i ∈ A) ∧ (∀ τ : ℂ, 0 < τ.im → f' τ = P.eval (j τ)) ∧
        2 * n * P.natDegree < N := by
    intro f' S' hf' hS' h0 hN h'
    obtain ⟨T, hT, hST⟩ := hS'.exists_mul h0
    obtain ⟨P, h1, h2, h3, -⟩ := ih (N - 1) (by omega) f' T hf' hT fun τ hτ => by
      refine mul_left_cancel₀ (show par n τ ≠ 0 from exp_ne_zero _) ?_
      rw [← hST _ (norm_par_lt hn hτ), ← h' τ hτ]
      obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
      rw [Nat.add_sub_cancel, pow_succ]; ring
    exact ⟨P, h1, h2, by omega⟩
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · obtain ⟨c, hc⟩ := hf.const (by
      have hc := hS.continuousAt.norm
      obtain ⟨δ, hδ, hb⟩ := Metric.eventually_nhds_iff.1
        (hc.eventually (gt_mem_nhds (lt_add_one ‖S 0‖)))
      have hn' : (0 : ℝ) < n := by exact_mod_cast hn
      refine ⟨‖S 0‖ + 1, n * (1 - Real.log δ) / π, fun τ hτ hR => ?_⟩
      have := h τ hτ
      rw [pow_zero, mul_one] at this
      rw [this]
      refine (hb ?_).le
      rw [dist_zero_right, norm_par, ← Real.lt_log_iff_exp_lt hδ]
      rw [div_le_iff₀ Real.pi_pos] at hR
      have : 1 - Real.log δ ≤ π * τ.im / n := by rw [le_div_iff₀ hn']; linarith
      linarith)
    have e : S 0 = c := by
      by_cases hcA : c ∈ A
      · exact tendsto_par hn hS (isSer_const hcA) fun τ hτ => by
          rw [← h τ hτ, pow_zero, mul_one, hc τ hτ]
      · refine tendsto_nhds_unique
          (hS.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds (s := {0}ᶜ)))
          (tendsto_const_nhds.congr' ?_)
        filter_upwards [self_mem_nhdsWithin,
          nhdsWithin_le_nhds (Metric.ball_mem_nhds 0 one_pos)] with z hz hz'
        obtain ⟨τ, hτ, rfl⟩ := par_surj hn hz (by simpa using hz')
        rw [← h τ hτ, pow_zero, mul_one, hc τ hτ]
    refine ⟨C c, fun i => ?_, fun τ hτ => by rw [hc τ hτ, eval_C], by simp, fun _ => by simp [e]⟩
    rw [coeff_C]
    split
    · exact e ▸ hS.zero_mem
    · exact A.zero_mem
  · by_cases h0 : S 0 = 0
    · obtain ⟨P, h1, h2, h3⟩ := low f S hf hS h0 hN h
      exact ⟨P, h1, h2, h3.le, fun h => (h h0).elim⟩
    · -- the order of the pole is a multiple of `2 n`
      obtain ⟨k, hk⟩ : 2 * n ∣ N := by
        refine dvd_of_exp hn ?_
        have hc := hS.continuousAt.tendsto
        have h1 : Tendsto (fun z => S (cexp (π * I / n) * z)) (𝓝[≠] 0) (𝓝 (S 0)) := by
          refine Tendsto.comp (y := 𝓝 0) hc ?_
          have : Tendsto (fun z => cexp (π * I / n) * z) (𝓝 0) (𝓝 (cexp (π * I / n) * 0)) :=
            (continuous_const.mul continuous_id).tendsto 0
          rw [mul_zero] at this
          exact this.mono_left nhdsWithin_le_nhds
        have h2 : Tendsto (fun z => cexp (π * I / n) ^ N * S z) (𝓝[≠] 0)
            (𝓝 (cexp (π * I / n) ^ N * S 0)) := (hc.mono_left nhdsWithin_le_nhds).const_mul _
        have h3 := tendsto_nhds_unique h2 (h1.congr' (by
          filter_upwards [self_mem_nhdsWithin,
            nhdsWithin_le_nhds (Metric.ball_mem_nhds 0 one_pos)] with z hz hz'
          obtain ⟨τ, hτ, rfl⟩ := par_surj hn hz (by simpa using hz')
          have hτ' : 0 < (τ + 1).im := by simpa using hτ
          rw [← (par_rules hn τ).1, ← h _ hτ', ← h _ hτ, hf.add_one τ hτ, (par_rules hn τ).1,
            mul_pow]
          ring))
        exact mul_right_cancel₀ h0 (h3.trans (one_mul _).symm)
      have hk0 : 0 < k := Nat.pos_of_ne_zero fun h => by simp [h] at hk; omega
      have hSk : IsSer A fun z => S z - S 0 * J (1 * z ^ n) ^ k :=
        hS.sub ((isSer_const hS.zero_mem).mul ((hJ.comp A.one_mem (by simp) hn).pow k))
      obtain ⟨P, h1, h2, h3⟩ := low (fun τ => f τ - S 0 * j τ ^ k) _
        (hf.sub (hj.const_mul_pow (S 0) k)) hSk (by simp [hn.ne', hJ0]) hN fun τ hτ => by
          have e1 : par n τ ^ N = (par 1 τ ^ 2) ^ k := by
            rw [hk, ← (par_rules hn _).2, ← pow_mul, ← pow_mul]; congr 1; ring
          rw [sub_mul, h τ hτ, one_mul, (par_rules hn _).2, ← hjJ τ hτ, e1, mul_pow]; ring
      have hd : P.degree < (C (S 0) * X ^ k).degree := by
        rw [degree_C_mul_X_pow k h0]
        refine lt_of_le_of_lt degree_le_natDegree ?_
        rw [hk] at h3
        exact_mod_cast Nat.lt_of_mul_lt_mul_left h3
      refine ⟨P + C (S 0) * X ^ k, fun i => ?_, fun τ hτ => ?_, ?_, fun _ => ?_⟩
      · rw [coeff_add, coeff_C_mul_X_pow]
        refine A.add_mem (h1 i) ?_
        split
        · exact hS.zero_mem
        · exact A.zero_mem
      · rw [eval_add, ← h2 τ hτ]; simp
      · rw [natDegree_add_eq_right_of_degree_lt hd, natDegree_C_mul_X_pow k _ h0, hk]
      · rw [leadingCoeff_add_of_degree_lt hd, leadingCoeff_C_mul_X_pow]

end

end MathlibExt.SingularModuli
