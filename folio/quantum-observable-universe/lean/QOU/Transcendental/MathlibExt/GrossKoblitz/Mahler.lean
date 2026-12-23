import MathlibExt.MoritaGamma
import Mathlib.NumberTheory.Padics.MahlerBasis

/-!
# Mahler coefficients of Morita's `Γ_p`

Morita's `Γ_p` as a function on `ℤ_p`: it is `1`-Lipschitz, it satisfies the functional equation
at the negative integers, and `n! Γ_p(-n) = (-p)^⌊n/p⌋ ⌊n/p⌋!` (`factorial_mul_gammaZp_neg`). For
`a < p` the function `z ↦ Γ_p(-a - p z)` has Mahler coefficients `b_k` (`gammaCoeff`) with
`‖b_k‖ ≤ 1/p` for `k ≥ 1` (`norm_gammaCoeff_lt`), and `Γ_p(-a - p m) = Σ_k C(m, k) b_k`.
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- `Γ_p(x)` modulo `p^k` is `Γ_p(n)` for every natural number `n ≡ x`. -/
theorem toZModPow_gammaZp_of_eq (hp2 : p ≠ 2) {x : ℤ_[p]} {k n : ℕ}
    (h : toZModPow k x = (n : ZMod (p ^ k))) :
    toZModPow k (gammaZp hp2 x) = (gammaNat p n : ZMod (p ^ k)) := by
  have h1 : toZModPow k (gammaZp hp2 (n : ℤ_[p])) = toZModPow k (gammaZp hp2 x) := by
    rw [toZModPow_gammaZp, toZModPow_gammaZp, h, map_natCast]
  rw [← h1, gammaZp_natCast, map_intCast]

/-- `Γ_p` does not increase distances. -/
theorem norm_gammaZp_sub_le (hp2 : p ≠ 2) (x y : ℤ_[p]) :
    ‖gammaZp hp2 x - gammaZp hp2 y‖ ≤ ‖x - y‖ := by
  rcases eq_or_ne x y with rfl | hxy
  · simp
  have h0 : x - y ≠ 0 := sub_ne_zero.mpr hxy
  have h1 := norm_eq_zpow_neg_valuation h0
  rw [h1, norm_le_pow_iff_mem_span_pow, ← ker_toZModPow, RingHom.mem_ker, map_sub, sub_eq_zero,
    toZModPow_gammaZp, toZModPow_gammaZp]
  have h2 : x - y ∈ RingHom.ker (toZModPow (p := p) (x - y).valuation) := by
    rw [ker_toZModPow, ← norm_le_pow_iff_mem_span_pow, h1]
  rw [RingHom.mem_ker, map_sub, sub_eq_zero] at h2
  rw [h2]

theorem continuous_gammaZp (hp2 : p ≠ 2) : Continuous (gammaZp (p := p) hp2) :=
  (LipschitzWith.of_dist_le' (K := 1) fun x y => by
    rw [dist_eq_norm, dist_eq_norm, one_mul]; exact norm_gammaZp_sub_le hp2 x y).continuous

theorem gammaZp_zero (hp2 : p ≠ 2) : gammaZp (p := p) hp2 0 = 1 := by
  have := gammaZp_natCast (p := p) hp2 0
  rwa [Nat.cast_zero, gammaNat_zero, Int.cast_one] at this

/-- The functional equation at the negative integers. -/
theorem gammaZp_neg_natCast (hp2 : p ≠ 2) (n : ℕ) :
    gammaZp hp2 (-(n : ℤ_[p]))
      = (if p ∣ n + 1 then -1 else ((n + 1 : ℕ) : ℤ_[p])) * gammaZp hp2 (-((n + 1 : ℕ) : ℤ_[p])) := by
  rw [← ext_of_toZModPow]; intro k
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · haveI : Subsingleton (ZMod (p ^ 0)) := by rw [pow_zero]; infer_instance
    exact Subsingleton.elim _ _
  have hpk : p ∣ p ^ k := dvd_pow_self p hk.ne'
  obtain ⟨N, hN⟩ : ∃ N, N + (n + 1) = p ^ k * (n + 1) :=
    ⟨p ^ k * (n + 1) - (n + 1), Nat.sub_add_cancel (Nat.le_mul_of_pos_left _ (pow_pos hp.out.pos k))⟩
  have hN' : (N : ZMod (p ^ k)) = -((n + 1 : ℕ) : ZMod (p ^ k)) := by
    have := congrArg (fun m : ℕ => (m : ZMod (p ^ k))) hN
    simp only [Nat.cast_add N, Nat.cast_mul, ZMod.natCast_self, zero_mul] at this
    exact eq_neg_of_add_eq_zero_left this
  have hdvd : p ∣ N ↔ p ∣ n + 1 := by
    have h1 : p ∣ N + (n + 1) := hN ▸ hpk.mul_right _
    exact ⟨fun h => (Nat.dvd_add_right h).mp h1, fun h => (Nat.dvd_add_left h).mp h1⟩
  rw [map_mul, toZModPow_gammaZp_of_eq hp2 (x := -((n + 1 : ℕ) : ℤ_[p])) (n := N)
      (by rw [map_neg, map_natCast, hN']),
    toZModPow_gammaZp_of_eq hp2 (x := -(n : ℤ_[p])) (n := N + 1)
      (by rw [map_neg, map_natCast, Nat.cast_succ, hN', Nat.cast_succ]; ring),
    gammaNat_succ, unitPart, Int.cast_mul, Int.cast_neg]
  congr 1
  by_cases h : p ∣ n + 1
  · rw [if_pos h, if_pos (hdvd.mpr h), map_neg, map_one, Int.cast_one]
  · rw [if_neg h, if_neg (mt hdvd.mp h), Int.cast_natCast, hN', neg_neg, map_natCast]

/-- `n! Γ_p(-n) = (-p)^m m!` with `m = ⌊n/p⌋`. -/
theorem factorial_mul_gammaZp_neg (hp2 : p ≠ 2) (n : ℕ) :
    (n.factorial : ℤ_[p]) * gammaZp hp2 (-(n : ℤ_[p]))
      = (-(p : ℤ_[p])) ^ (n / p) * ((n / p).factorial : ℤ_[p]) := by
  induction n with
  | zero => simp [gammaZp_zero]
  | succ n ih =>
    rw [gammaZp_neg_natCast] at ih
    rw [Nat.succ_div, Nat.factorial_succ]
    by_cases h : p ∣ n + 1
    · rw [if_pos h] at ih ⊢
      have h1 : n / p + 1 = (n + 1) / p := by rw [Nat.succ_div, if_pos h]
      have h2 : (((n + 1 : ℕ) : ℤ_[p])) = p * ((n / p + 1 : ℕ) : ℤ_[p]) := by
        rw [h1, ← Nat.cast_mul, Nat.mul_div_cancel' h]
      rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_mul (n / p + 1), pow_succ]
      linear_combination (-(p : ℤ_[p]) * ((n / p + 1 : ℕ) : ℤ_[p])) * ih
        + (n.factorial : ℤ_[p]) * gammaZp hp2 (-((n + 1 : ℕ) : ℤ_[p])) * h2
    · rw [if_neg h] at ih ⊢
      rw [add_zero, ← ih, Nat.cast_mul]; ring

/-- The function `z ↦ Γ_p(-a - p z)`. -/
noncomputable def gammaShift (hp2 : p ≠ 2) (a : ℕ) : C(ℤ_[p], ℤ_[p]) :=
  ⟨fun z => gammaZp hp2 (-(a : ℤ_[p]) - p * z), (continuous_gammaZp hp2).comp (by fun_prop)⟩

/-- The Mahler coefficients of `z ↦ Γ_p(-a - p z)`. -/
noncomputable def gammaCoeff (hp2 : p ≠ 2) (a k : ℕ) : ℤ_[p] :=
  Δ_[1]^[k] (gammaShift hp2 a) 0

theorem hasSum_gammaCoeff (hp2 : p ≠ 2) (a : ℕ) (z : ℤ_[p]) :
    HasSum (fun k => mahler k z * gammaCoeff hp2 a k) (gammaZp hp2 (-(a : ℤ_[p]) - p * z)) := by
  have h := ContinuousMap.hasSum_apply (PadicInt.hasSum_mahler (gammaShift hp2 a)) z
  simpa only [mahlerTerm_apply, smul_eq_mul] using h

theorem tendsto_gammaCoeff (hp2 : p ≠ 2) (a : ℕ) :
    Tendsto (gammaCoeff (p := p) hp2 a) atTop (𝓝 0) := by
  exact PadicInt.fwdDiff_tendsto_zero (gammaShift hp2 a)

/-- All Mahler coefficients but the first are divisible by `p`. -/
theorem norm_gammaCoeff_lt (hp2 : p ≠ 2) (a : ℕ) {k : ℕ} (hk : k ≠ 0) :
    ‖gammaCoeff (p := p) hp2 a k‖ ≤ (p : ℝ)⁻¹ := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk
  let g : C(ℤ_[p], ℤ_[p]) :=
    (gammaShift hp2 a).comp ⟨fun z => z + 1, continuous_add_right 1⟩ - gammaShift hp2 a
  have hg : (Δ_[1] (gammaShift hp2 a) : ℤ_[p] → ℤ_[p]) = g := rfl
  rw [gammaCoeff, Function.iterate_succ_apply, hg]
  refine (IsUltrametricDist.norm_fwdDiff_iter_apply_le 1 g 0 k).trans
    ((ContinuousMap.norm_le _ (by positivity)).mpr fun z => (norm_gammaZp_sub_le hp2 _ _).trans ?_)
  change ‖(-(a : ℤ_[p]) - p * (z + 1)) - (-a - p * z)‖ ≤ _
  rw [show (-(a : ℤ_[p]) - p * (z + 1)) - (-a - p * z) = -p by ring, norm_neg, norm_p]

/-- `Γ_p(-a - p m) = Σ_k C(m, k) b_k`. -/
theorem gammaZp_eq_sum_choose (hp2 : p ≠ 2) (a m : ℕ) :
    gammaZp hp2 (-((a + p * m : ℕ) : ℤ_[p]))
      = ∑ k ∈ range (m + 1), (m.choose k : ℤ_[p]) * gammaCoeff hp2 a k := by
  have h := shift_eq_sum_fwdDiff_iter (1 : ℤ_[p]) (gammaShift hp2 a) m 0
  simp only [nsmul_eq_mul, mul_one, zero_add] at h
  refine Eq.trans ?_ h
  change _ = gammaZp hp2 _
  congr 1; push_cast; ring
end MoritaGamma
