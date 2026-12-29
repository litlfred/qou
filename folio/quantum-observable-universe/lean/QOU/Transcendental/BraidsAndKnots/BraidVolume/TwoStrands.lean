import MathlibExt.CrossingChainsTwist
import QOU.Transcendental.BraidsAndKnots.BraidVolume.Step

/-!
# Closed two-strand braids have volume zero

The simplicial volume of the closure of each braid on two strands is zero. These closures are the
`(2, k)` torus links, among them the Hopf link and the trefoil. The volume class of `σ₀ᵏ` is killed by
`k` (`smul_vol_twist_mem`), so over the reals it is zero.

Archimedean step: T3 braidVol_two_strands
-/

set_option autoImplicit false

noncomputable section

namespace QOU.LinkCarrier

open MathlibExt.CrossingChains MathlibExt.LinkVolumeClass MathlibExt.LinkVolume
open GromovNorm (l1 l1_nonneg)

/-- **The volume of a closed two-strand braid is zero.** -/
theorem braidVol_two_strands (β : Braid 1) : braidVol ⟨1, β⟩ = 0 := by
  have hv : ∀ (b : Bool) (k : ℕ), Valid 1 (List.replicate k ((0 : ℕ), b)) := fun b k l hl => by
    rw [List.eq_of_mem_replicate hl]; exact Nat.one_pos
  have hrep : ∀ (b : Bool) (k : ℕ), IsRep (R := ℝ) 1 (List.replicate k (0, b)) 0 := fun b k => by
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · exact isRep_zero_nil 1
    have h : k • volChain ℝ 1 (List.replicate k (0, b)) ∈
        MathlibExt.OrbitChains.bd ℝ (LinkGroup 1 (List.replicate k (0, b)))
          (mer 1 (List.replicate k (0, b))).Pts 4 := by
      cases b
      · exact smul_vol_twist_inv_mem (col_closed 1 _) _
      · exact smul_vol_twist_mem (col_closed 1 _) _
    have h2 := Submodule.smul_mem _ (k : ℝ)⁻¹ h
    rw [← Nat.cast_smul_eq_nsmul ℝ, smul_smul, inv_mul_cancel₀ (Nat.cast_ne_zero.2 hk.ne'),
      one_smul] at h2
    rw [IsRep, zero_sub]
    exact Submodule.neg_mem _ h2
  have hzero : ∀ (b : Bool) (k : ℕ), braidVol ⟨1, spell 1 (List.replicate k (0, b))⟩ = 0 :=
    fun b k => by
      rw [braidVol_markov.1 1 _ (hv b k)]
      refine le_antisymm ?_ (Real.iInf_nonneg fun c => l1_nonneg _)
      exact (ciInf_le ⟨0, by rintro _ ⟨x, rfl⟩; exact l1_nonneg _⟩ ⟨0, hrep b k⟩).trans
        (by simp [l1])
  have hσ : ∀ (b : Bool) (k : ℕ), spell 1 (List.replicate k (0, b)) =
      (if b then σ 0 else (σ 0)⁻¹) ^ k := fun b k => by
    rw [spell, List.map_replicate, List.prod_replicate, letter, dif_pos Nat.one_pos]; rfl
  have hpow : ∃ n : ℤ, β = σ 0 ^ n := by
    induction β using PresentedGroup.induction_on with
    | _ x =>
      induction x using FreeGroup.induction_on with
      | one => exact ⟨0, rfl⟩
      | of i => exact ⟨1, by rw [zpow_one, Subsingleton.elim i 0]; rfl⟩
      | inv_of i _ => exact ⟨-1, by rw [zpow_neg_one, Subsingleton.elim i 0]; rfl⟩
      | mul x y hx hy =>
        obtain ⟨m, hm⟩ := hx
        obtain ⟨n, hn⟩ := hy
        exact ⟨m + n, by rw [map_mul, hm, hn, zpow_add]⟩
  obtain ⟨n, rfl⟩ := hpow
  obtain ⟨k, rfl | rfl⟩ := n.eq_nat_or_neg
  · have := hzero true k
    rwa [hσ, if_pos rfl, ← zpow_natCast] at this
  · have := hzero false k
    rwa [hσ, if_neg (by simp), inv_pow, ← zpow_natCast, ← zpow_neg] at this

end QOU.LinkCarrier
