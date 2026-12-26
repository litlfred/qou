import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.KptNeZero
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.KptPowSelf
import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.KptZpowEqOneIff

/-!
# Whitehead chains: `belt_kpt`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 belt_kpt
-/

namespace QOU.Knot.WhiteheadChain

open Real Complex QOU.Knot.FigureEightVolume

/-- The belt at the Kashaev point: `N` if `2n + 1 = N`, and `0` for the other `n < N`. -/
theorem belt_kpt {N n : ℕ} (hN : 1 ≤ N) (hn : n < N) :
    belt (rootPoint N) N n = if 2 * n + 1 = N then (N : ℂ) else 0 := by
  have hk := kpt_ne_zero N
  split_ifs with h
  · unfold belt
    rw [h, kpt_pow_self hN]
    have : ∀ j ∈ Finset.range N, (-1 : ℂ) ^ ((N : ℤ) - 1 - 2 * j) = 1 := fun j _ => by
      rw [show (N : ℤ) - 1 - 2 * j = 2 * ((n : ℤ) - j) by omega, zpow_mul]; norm_num
    rw [Finset.sum_congr rfl this]; simp
  · have hs := belt_spec hk N n
    have hnum : vdvQnum (rootPoint N) ((N : ℤ) * (2 * n + 1)) = 0 := by
      unfold vdvQnum
      rw [zpow_neg, zpow_mul, kpt_pow_self hN,
        show (2 * (n : ℤ) + 1) = ((2 * n + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
        (show Odd (2 * n + 1) from ⟨n, rfl⟩).neg_one_pow]
      norm_num
    rw [hnum] at hs
    refine (mul_eq_zero.mp hs).resolve_left ?_
    unfold vdvQnum
    have key : ∀ m : ℤ, ¬ (N : ℤ) ∣ m → rootPoint N ^ m - rootPoint N ^ (-m) ≠ 0 := fun m hm h0 => by
      apply hm
      rw [← kpt_zpow_eq_one_iff hN, two_mul, zpow_add₀ hk]
      nth_rewrite 2 [sub_eq_zero.mp h0]
      rw [← zpow_add₀ hk]; simp
    refine div_ne_zero (key _ ?_) ?_
    · rintro ⟨e, he⟩
      have h1 : 0 < e := by
        by_contra h'; push_neg at h'
        have := mul_nonpos_of_nonneg_of_nonpos (Int.natCast_nonneg N) h'
        omega
      have h2 : e < 2 := by
        by_contra h'; push_neg at h'
        have : (N : ℤ) * 2 ≤ N * e := mul_le_mul_of_nonneg_left h' (by positivity)
        omega
      have h3 : e = 1 := by omega
      subst h3; omega
    · have h1 : ¬ (N : ℤ) ∣ 1 := fun h' => by
        have := Int.le_of_dvd one_pos h'
        omega
      have := key 1 h1
      simpa [zpow_neg] using this

end QOU.Knot.WhiteheadChain
