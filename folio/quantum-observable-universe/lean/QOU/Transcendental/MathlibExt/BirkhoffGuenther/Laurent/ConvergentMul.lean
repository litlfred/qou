import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Laurent.ConvergentCoeff

/-!
# The ring of convergent Laurent series and its `q`-shift: `convergent_mul`

A step of `Laurent`.

Archimedean step: T2 convergent_mul
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {R : Type*} [NormedCommRing R]

theorem convergent_mul {f g : HahnSeries ℤ R} (hf : Convergent f.coeff) (hg : Convergent g.coeff) :
    Convergent (f * g).coeff := by
  obtain ⟨a, a0, ha⟩ := hf.bound
  obtain ⟨b, -, hb⟩ := hg.bound
  obtain ⟨C, C0, hC⟩ := ha (max a b) (le_max_left _ _)
  obtain ⟨D, D0, hD⟩ := hb (max a b) (le_max_right _ _)
  obtain ⟨⟨N, hN⟩, -⟩ := hf
  obtain ⟨⟨M, hM⟩, -⟩ := hg
  set r := max a b
  have hr : 0 < r := a0.trans_le (le_max_left _ _)
  refine convergent_coeff (C := C * D * 2 ^ (-(N + M))) (r := 2 * r) (by positivity) fun n => ?_
  rw [coeff_mul_eq_sum hN hM]
  rcases lt_or_ge n (N + M) with hn | hn
  · rw [Finset.Icc_eq_empty (by omega), Finset.sum_empty, norm_zero]; positivity
  have h1 : ∀ i ∈ Finset.Icc N (n - M), ‖f.coeff i * g.coeff (n - i)‖ ≤ C * D * r ^ n :=
      fun i _ => by
    refine (norm_mul_le _ _).trans
        ((mul_le_mul (hC i) (hD _) (norm_nonneg _) (by positivity)).trans (le_of_eq ?_))
    rw [zpow_sub₀ hr.ne']; field_simp
  refine (norm_sum_le_of_le _ h1).trans ?_
  rw [Finset.sum_const, Int.card_Icc, nsmul_eq_mul]
  have h2 : (((n - M + 1 - N).toNat : ℕ) : ℝ) ≤ 2 ^ (n - (N + M)) := by
    obtain ⟨s, hs⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ n - (N + M) by omega)
    rw [hs, zpow_natCast, show (n - M + 1 - N).toNat = s + 1 by omega]
    exact_mod_cast Nat.succ_le_of_lt (Nat.lt_two_pow_self)
  calc _ ≤ 2 ^ (n - (N + M)) * (C * D * r ^ n) := by gcongr
    _ = _ := by rw [sub_eq_add_neg, zpow_add₀ two_ne_zero, mul_zpow]; ring

end MathlibExt.BirkhoffGuenther
