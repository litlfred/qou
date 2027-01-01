import Mathlib.Analysis.Complex.Polynomial.Basic
import QCalculus.VanDerPutReversatClassification
import QOU.Transcendental.MathlibExt.VanDerPutReversatPureModules.Prop13PartTwo

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `VanDerPutReversatPureModules`: Prop. 1.3 (3) proved

The algebra is in `QCalculus.VanDerPutReversatClassification`, over an algebraically closed field.
The norm of `ℂ` is used three times: `q` is not a root of unity; among finitely many nonzero
scalars one of least norm has no `ρ p^m`, `m ≥ 1`, among them; and each `cⁿ q^ℤ` meets the annulus
`|q| < |·| ≤ 1` exactly once.

Archimedean step: T2 prop1_3_part3
-/

set_option autoImplicit false

namespace VanDerPutReversat

/-- **van der Put–Reversat, Prop. 1.3 (3)**: every irreducible difference module over `ℂ((z))`
is `Res E(c z^{t/n})` with `gcd(t, n) = 1` and `|q| < |cⁿ| ≤ 1`, and `(t, n, cⁿ)` is unique.

Cited result: afst-2007-6-16-3-665-0#proposition:1.3 -/
theorem prop1_3_part3 : Prop1_3_part3 := by
  intro q hq hq1 p hp hpq M _ _ _ _ D hirr
  have hqpos : 0 < ‖q‖ := norm_pos_iff.mpr hq
  have hinj := zpow_right_injective₀ hqpos hq1.ne
  have hu : ∀ m : ℤ, m ≠ 0 → (Units.mk0 q hq) ^ m ≠ 1 := by
    intro m hm h
    have h1 := congrArg (fun u : ℂˣ => ‖(u : ℂ)‖) h
    simp only [Units.val_zpow_eq_zpow_val, Units.val_mk0, norm_zpow, Units.val_one,
      norm_one] at h1
    exact hm (hinj (by simpa using h1))
  have hp' : ∀ n, n ≠ 0 → (Units.mk0 (p n) (hp n)) ^ n = Units.mk0 q hq := fun n hn =>
    Units.ext (by simpa using hpq n hn)
  have hroot : ∀ n, n ≠ 0 → ∀ S : Finset ℂˣ, S.Nonempty → ∃ ρ ∈ S, ∀ m : ℕ, m ≠ 0 →
      ρ * (Units.mk0 (p n) (hp n)) ^ m ∉ S := by
    intro n hn S hS
    obtain ⟨ρ, hρ, hmin⟩ := S.exists_min_image (fun u => ‖(u : ℂ)‖) hS
    refine ⟨ρ, hρ, fun m hm h => absurd (hmin _ h) (not_le.mpr ?_)⟩
    have hp1 : ‖p n‖ < 1 := by
      have h1 : ‖p n‖ ^ n < 1 := by rw [← norm_pow, hpq n hn]; exact hq1
      exact (pow_lt_one_iff_of_nonneg (norm_nonneg _) hn).mp h1
    have h2 : ‖p n‖ ^ m < 1 := pow_lt_one₀ (norm_nonneg _) hp1 hm
    simp only [Units.val_mul, Units.val_pow_eq_pow_val, Units.val_mk0, norm_mul, norm_pow]
    exact mul_lt_of_lt_one_right (norm_pos_iff.mpr ρ.ne_zero) h2
  have := hirr.1
  constructor
  · obtain ⟨n, hn, t, c, hg, hiso⟩ := QCalculus.VanDerPutReversat.exists_iso D hirr.2 hu
      (fun n => Units.mk0 (p n) (hp n)) hp' hroot
    obtain ⟨k, hk1, hk2⟩ := exists_mem_Ioc_zpow (x := ‖(c : ℂ) ^ n‖) (y := ‖q‖⁻¹)
      (norm_pos_iff.mpr (pow_ne_zero n c.ne_zero)) ((one_lt_inv₀ hqpos).mpr hq1)
    obtain ⟨e⟩ := hiso (k + 1)
    have hnorm : ‖(((c * Units.mk0 (p n) (hp n) ^ (k + 1) : ℂˣ)) : ℂ) ^ n‖ =
        ‖(c : ℂ) ^ n‖ * ‖q‖ ^ (k + 1) := by
      rw [← Units.val_pow_eq_pow_val, mul_pow, ← zpow_natCast (_ ^ (k + 1)), ← zpow_mul,
        mul_comm (k + 1), zpow_mul, zpow_natCast, hp' n hn]
      simp
    have hqk : 0 < ‖q‖ ^ (k + 1) := zpow_pos hqpos _
    refine ⟨n, hn, t, ((c * Units.mk0 (p n) (hp n) ^ (k + 1) : ℂˣ) : ℂ), Units.ne_zero _, hg,
      ?_, ?_, ⟨by rw [resE, Units.mk0_val]; exact e⟩⟩
    · rw [hnorm]
      have h1 := mul_lt_mul_of_pos_right hk1 hqk
      rwa [inv_zpow, zpow_add_one₀ hqpos.ne', ← mul_assoc,
        inv_mul_cancel₀ (zpow_pos hqpos k).ne', one_mul, ← zpow_add_one₀ hqpos.ne'] at h1
    · rw [hnorm]
      have h1 := mul_le_mul_of_nonneg_right hk2 hqk.le
      rwa [inv_zpow, inv_mul_cancel₀ hqk.ne'] at h1
  · rintro n hn t c hc n' hn' t' c' hc' - h1 h2 - h1' h2' ⟨e⟩ ⟨e'⟩
    have f := QCalculus.VanDerPutReversat.DiffIso.symmTrans (φ := phiR (Units.mk0 q hq))
      (DM := D) (DN := resER (Units.mk0 q hq) n hn t (Units.mk0 (p n) (hp n)) (Units.mk0 c hc))
      (DP := resER (Units.mk0 q hq) n' hn' t' (Units.mk0 (p n') (hp n')) (Units.mk0 c' hc')) e e'
    obtain rfl := QCalculus.VanDerPutReversat.dim_of_iso hn hn' f
    obtain ⟨rfl, N, hN⟩ := QCalculus.VanDerPutReversat.unique_of_iso hn (hp' n hn) f
    have hN' : c ^ n = c' ^ n * q ^ N := by simpa using congrArg Units.val hN
    have hN0 : N = 0 := by
      have h3 : ‖c ^ n‖ = ‖c' ^ n‖ * ‖q‖ ^ N := by rw [hN', norm_mul, norm_zpow]
      have hanti := zpow_right_strictAnti₀ hqpos hq1
      rcases lt_trichotomy N 0 with h | h | h
      · exfalso
        have h4 : ‖q‖ ^ (-1 : ℤ) ≤ ‖q‖ ^ N := hanti.antitone (by omega)
        rw [zpow_neg_one] at h4
        have h5 := mul_lt_mul_of_pos_right h1' (inv_pos.mpr hqpos)
        rw [mul_inv_cancel₀ hqpos.ne'] at h5
        have h6 := mul_le_mul_of_nonneg_left h4 (norm_nonneg (c' ^ n))
        linarith
      · exact h
      · exfalso
        have h4 : ‖q‖ ^ N ≤ ‖q‖ ^ (1 : ℤ) := hanti.antitone (by omega)
        rw [zpow_one] at h4
        have h6 := mul_le_mul h2' h4 (zpow_pos hqpos N).le zero_le_one
        linarith
    exact ⟨rfl, rfl, by rw [hN', hN0, zpow_zero, mul_one]⟩

end VanDerPutReversat
