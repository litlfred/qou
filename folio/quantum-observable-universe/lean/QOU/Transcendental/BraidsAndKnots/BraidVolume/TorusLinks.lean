import MathlibExt.TorusBraidChains
import QOU.Transcendental.BraidsAndKnots.BraidVolume.Values

/-!
# Torus links have volume zero

The closure of `(σ₀ σ₁ ⋯ σₘ₋₁)ᵏ` on `m + 1` strands is the torus link `T(m + 1, k)`; every torus link is
of this form, with `k` any integer. Its volume class is killed by `(m + 1) |k|`
(`smul_vol_torus_mem`), so over the reals it is zero, and so is the simplicial volume. No theorem on
Seifert fibrations is cited.

Archimedean step: T3 volume_torus
-/

set_option autoImplicit false

noncomputable section

namespace QOU.LinkCarrier

open MathlibExt.CrossingChains MathlibExt.LinkVolumeClass MathlibExt.LinkVolume
open GromovNorm (l1 l1_nonneg)

/-- **The simplicial volume of every torus link is zero.** The braid `spell m (delta m)` is
`σ₀ σ₁ ⋯ σₘ₋₁`. -/
theorem volume_torus (m : ℕ) (k : ℤ) : volume (close ⟨m, spell m (delta m) ^ k⟩) = 0 := by
  have key : ∀ {w : Word} (hw : Valid m w) {n : ℕ}, n ≠ 0 → n • volChain ℝ m w ∈
      MathlibExt.OrbitChains.bd ℝ (LinkGroup m w) (mer m w).Pts 4 →
      volume (close ⟨m, spell m w⟩) = 0 := fun {w} hw {n} hn h => by
    have h2 := Submodule.smul_mem _ (n : ℝ)⁻¹ h
    rw [← Nat.cast_smul_eq_nsmul ℝ, smul_smul, inv_mul_cancel₀ (Nat.cast_ne_zero.2 hn),
      one_smul] at h2
    have hr : IsRep (R := ℝ) m w 0 := by
      rw [IsRep, zero_sub]
      exact Submodule.neg_mem _ h2
    rw [volume_values.1 m w hw]
    refine le_antisymm ?_ (Real.iInf_nonneg fun c => l1_nonneg _)
    exact (ciInf_le ⟨0, by rintro _ ⟨x, rfl⟩; exact l1_nonneg _⟩ ⟨0, hr⟩).trans (by simp [l1])
  have hpow : ∀ n, spell m (torusWord m n) = spell m (delta m) ^ n := fun n => by
    induction n with
    | zero => rw [pow_zero]; rfl
    | succ n ih => rw [torusWord_succ, spell_append, ih, pow_succ]
  have hinv : ∀ w : Word, spell m (invWord w) = (spell m w)⁻¹ := fun w => by
    induction w with
    | nil => rw [invWord]; exact inv_one.symm
    | cons l w ih =>
      have e1 : invWord (l :: w) = invWord w ++ [(l.1, !l.2)] := by simp [invWord]
      have e2 : spell m [(l.1, !l.2)] = (spell m [l])⁻¹ := by
        obtain ⟨i, b⟩ := l
        simp only [spell, List.map_singleton, List.prod_singleton, letter]
        by_cases hi : i < m <;> cases b <;> simp [hi]
      rw [e1, spell_append, ih, e2, show l :: w = [l] ++ w from rfl, spell_append, mul_inv_rev]
  obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
  · rw [zpow_natCast]
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · rw [pow_zero]; exact volume_values.2.1 m
    rw [← hpow]
    exact key (valid_torusWord m n) (Nat.mul_ne_zero m.succ_ne_zero hn.ne')
      (smul_vol_torus_mem (col_closed m _))
  · rw [zpow_neg, zpow_natCast]
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · rw [pow_zero, inv_one]; exact volume_values.2.1 m
    rw [← hpow, ← hinv]
    exact key (valid_invWord (valid_torusWord m n)) (Nat.mul_ne_zero m.succ_ne_zero hn.ne')
      (smul_vol_invWord_mem (valid_torusWord m n) (fun c hc => smul_vol_torus_mem hc)
        (col_closed m _))

end QOU.LinkCarrier
