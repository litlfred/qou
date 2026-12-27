import QOU.Transcendental.MassTheory.CrewPartialTheta.Resurgent.ContinuesAlongPow

/-!
# Resurgence of partial theta series: continuation of the Borel transform along paths

A step of `Theorem12`.

Archimedean step: T2 isResurgentGerm_borelFn
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The singular points of the Borel transform. -/
def singularSet (N b : ℕ) (g : ℤ → ℂ) : Set ℂ :=
  {p | ∃ l : ℕ, 0 < l ∧ four N g l ≠ 0 ∧ p = pole N b l}

/-- **The Borel transform is resurgent**, with singular points `b π² ℓ² / N²`. -/
theorem isResurgentGerm_borelFn {b : ℕ} (hN : 0 < N) (hb : 0 < b) (g : ℤ → ℂ) :
    IsResurgentGerm (borelFn N b g) (singularSet N b g) := by
  have hs := step_pos hN hb
  have hsc : (step N b : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
  -- only finitely many singular points in a disc
  have hlarge : ∀ R : ℝ, ∃ K : ℕ, ∀ l : ℕ, K ≤ l → 0 < l ∧ 2 * R < pole N b l := fun R => by
    obtain ⟨K, hK⟩ := exists_nat_gt (2 * R / step N b)
    refine ⟨K + 1, fun l hl => ⟨by omega, ?_⟩⟩
    rw [div_lt_iff₀ hs] at hK
    rw [pole_eq]
    have h1 : (K : ℝ) ≤ (l * l : ℕ) := by
      exact_mod_cast (show K ≤ l by omega).trans (Nat.le_mul_self l)
    nlinarith
  refine ⟨fun R => ?_, fun γ hγ h0 hav => ?_⟩
  · obtain ⟨K, hK⟩ := hlarge |R|
    refine ((Finset.range K).image fun l : ℕ => (pole N b l : ℂ)).finite_toSet.subset ?_
    rintro p ⟨⟨l, hl, -, rfl⟩, hp⟩
    refine Finset.mem_coe.2 (Finset.mem_image.2 ⟨l, Finset.mem_range.2 ?_, rfl⟩)
    by_contra h
    have h1 := (hK l (not_lt.1 h)).2
    rw [mem_closedBall_zero_iff, Complex.norm_real, Real.norm_of_nonneg (pole_pos hN hb hl).le]
      at hp
    linarith [le_abs_self R, abs_nonneg R]
  · obtain ⟨R, hR⟩ := (isCompact_Icc.image hγ (s := Icc (0 : ℝ) 1)).isBounded.exists_norm_le
    obtain ⟨K, hK⟩ := hlarge R
    set c : ℕ → ℂ := fun m => if m < K * K then 0 else kerCoeff N g m with hc
    set d : ℕ → ℂ := fun m => if m < K * K then kerCoeff N g m else 0 with hd
    set ker : ℂ → ℂ := fun x => (1 - x) ^ ((-(5 / 2) : ℝ) : ℂ) with hker
    have hcs : Summable fun m : ℕ => ‖c m‖ / (m : ℝ) ^ (0 + 1) := by
      refine (summable_kerCoeff N g).of_nonneg_of_le (fun _ => by positivity) fun m => ?_
      gcongr
      simp only [hc]; split_ifs <;> simp
    -- the tail is analytic along the whole path
    have htail : ContinuesAlong (kerSum c (step N b) ker) γ := by
      refine continuesAlong_of_analytic fun t ht => ?_
      refine analyticAt_kerSum (by simp [hc, kerCoeff_zero]) hsc
        (kernel_bound (5 / 2) (by norm_num)) (fun x hx => kernel_analytic _
          (QOU.MassTheory.McSpiritRolenModularResurgence.one_sub_mem hx)) hcs fun m hm h1 => ?_
      refine kernel_analytic _ (QOU.MassTheory.McSpiritRolenModularResurgence.one_sub_mem ?_)
      have h2 : K * K ≤ m := by
        by_contra h; exact h1 (by simp only [hc]; rw [if_pos (not_le.1 h)])
      have h3 := (hK K le_rfl).2
      rw [pole_eq] at h3
      have h4 : ((K * K : ℕ) : ℝ) ≤ m := by exact_mod_cast h2
      have h5 : ‖γ t‖ ≤ R := hR _ (mem_image_of_mem γ ht)
      have h6 : (0 : ℝ) < m := by exact_mod_cast hm
      have h7 : ‖(step N b * m : ℂ)‖ = step N b * m := by
        rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hs.le, Complex.norm_natCast]
      rw [norm_div, h7, div_lt_one (by positivity)]
      nlinarith [norm_nonneg (γ t)]
    -- the finitely many other terms
    have hhead : ContinuesAlong (fun p => ∑ m ∈ Finset.range (K * K),
        kerCoeff N g m / (step N b * m) * ker (p / (step N b * m))) γ := by
      refine continuesAlong_sum _ fun m _ => ?_
      rcases eq_or_ne (kerCoeff N g m) 0 with h1 | h1
      · simp only [h1, zero_div, zero_mul]
        exact continuesAlong_of_analytic fun _ _ => analyticAt_const
      · refine ContinuesAlong.const_mul (continuesAlong_pow _ _ hγ h0 fun t ht h2 => ?_) _
        have h3 : sq (four N g) m ≠ 0 := fun h => h1 (by simp [kerCoeff, h])
        rw [sq] at h3
        split_ifs at h3 with h4
        · have hm : 0 < m.sqrt := Nat.pos_of_ne_zero fun h5 => h1 (by
            rw [← h4, h5]; exact kerCoeff_zero N g)
          refine hav t ht ⟨m.sqrt, hm, h3, ?_⟩
          rw [pole_eq, h4, ofReal_mul, ofReal_natCast]
          have h5 : (step N b * m : ℂ) ≠ 0 := by
            refine mul_ne_zero hsc ?_
            have : 0 < m := by rw [← h4]; exact Nat.mul_pos hm hm
            exact_mod_cast this.ne'
          have h6 := sub_eq_zero.1 h2
          rw [eq_comm, div_eq_one_iff_eq h5] at h6
          exact h6
        · exact h3 rfl
    refine (hhead.add htail).congr (.of_forall fun p => ?_)
    have hsum := summable_kerSum (kerCoeff_zero N g) hsc (R := ker)
      (kernel_bound (5 / 2) (by norm_num)) (summable_kerCoeff N g) p
    have hsumc := summable_kerSum (b := c) (by simp [hc, kerCoeff_zero]) hsc (R := ker)
      (kernel_bound (5 / 2) (by norm_num)) hcs p
    beta_reduce
    rw [borelFn, kerSum, kerSum]
    have h1 : ∑ m ∈ Finset.range (K * K), kerCoeff N g m / (step N b * m) *
        ker (p / (step N b * m)) = ∑' m : ℕ, d m / (step N b * m) * ker (p / (step N b * m)) := by
      rw [tsum_eq_sum (s := Finset.range (K * K)) fun m hm => by
        simp only [hd]; rw [if_neg (by simpa using hm)]; simp]
      exact Finset.sum_congr rfl fun m hm => by
        simp only [hd]; rw [if_pos (Finset.mem_range.1 hm)]
    have hsumd : Summable fun m : ℕ => d m / (step N b * m) * ker (p / (step N b * m)) := by
      refine summable_of_ne_finset_zero (s := Finset.range (K * K)) fun m hm => ?_
      simp only [hd]; rw [if_neg (by simpa using hm)]; simp
    rw [h1, ← hsumd.tsum_add hsumc]
    refine tsum_congr fun m => ?_
    simp only [hc, hd]; split_ifs <;> simp [hker]

end MathlibExt.PartialTheta
