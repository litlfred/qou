import QOU.Transcendental.MassTheory.FiveTwoVolume.BottomBound
import QOU.Transcendental.MassTheory.FiveTwoVolume.ContourFormula
import QOU.Transcendental.MassTheory.FiveTwoVolume.TopLimit

/-!
# The asymptotics of the single sum of `5₂`

Archimedean step: T3 single_sum_limit
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Filter Topology ComplexConjugate

/-- **The single sum**: `poly N 0 = (K + o(1)) c³ √N e^{N Ψ τ₀}` with `K ≠ 0` and `|c|² = N`, where `τ₀` is the critical point of the phase. The
vertical sides and the lower side are exponentially smaller. -/
theorem single_sum_limit {t₀ η : ℝ} (h1 : 1 / 2 < t₀) (h2 : t₀ < 1) (hη : 0 < η) (hX : (cexp (2 * Real.pi * I * (t₀ + η * I))).im < 0)
    (hs : Real.pi * I * (1 - 2 * (t₀ + η * I)) + 3 * log (1 - cexp (2 * Real.pi * I * (t₀ + η * I))) = 0) :
    ∃ K : ℂ, K ≠ 0 ∧ ∃ c : ℕ → ℂ, (∀ N, N ≠ 0 → ‖c N‖ ^ 2 = N) ∧
      Tendsto (fun N : ℕ => poly N 0 / (c N ^ 3 * (√N : ℝ) * cexp (N * phase (t₀ + η * I)))) atTop (𝓝 K) := by
  obtain ⟨v, hv⟩ : ∃ v : ℝ, v = (phase (t₀ + η * I)).re := ⟨_, rfl⟩
  have hηv : Real.pi * η < v := by
    have h := re_phase_lt h1 h2 hη hs (t := 1) ⟨by norm_num, le_rfl⟩ h2.ne'
    rw [ofReal_one] at h
    rw [hv, ← h.2]; exact h.1
  have hv0 : 0 < v := (mul_pos Real.pi_pos hη).trans hηv
  obtain ⟨K, hK, hT⟩ := top_limit h1 h2 hη hX hs
  obtain ⟨β, C, hβ, hC, hB⟩ := exists_bottom_bound (half_pos hv0)
  have H : ∀ N : ℕ, ∃ c : ℂ, N ≠ 0 → ‖c‖ ^ 2 = N ∧ ∀ a b : ℝ, 0 < a → 0 < b → ∃ R : ℂ,
      ‖R‖ ≤ 3 * N ^ 2 * (a + b) * Real.exp (Real.pi * a) ∧
      poly N 0 = conj c ^ 3 * (∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), lower N (x + ((-b : ℝ) : ℂ) * I) / (cexp (2 * Real.pi * I * (x + ((-b : ℝ) : ℂ) * I)) - 1)) -
        c ^ 3 * (∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), upper N (x + (a : ℂ) * I) / (cexp (2 * Real.pi * I * (x + (a : ℂ) * I)) - 1)) + R := fun N => by
    rcases eq_or_ne N 0 with rfl | hN
    · exact ⟨0, fun h => absurd rfl h⟩
    · obtain ⟨c, hc⟩ := contour_formula hN; exact ⟨c, fun _ => hc⟩
  choose c hc using H
  refine ⟨-K, neg_ne_zero.2 hK, c, fun N hN => (hc N hN).1, ?_⟩
  -- the error terms
  have small : ∀ A w : ℝ, 0 < w → Tendsto (fun N : ℕ => A * ((N : ℝ) * Real.exp (-(w * N)))) atTop (𝓝 0) := fun A w hw => by
    have a := ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp (tendsto_natCast_atTop_atTop.const_mul_atTop hw)).const_mul (A * w⁻¹)
    rw [mul_zero] at a
    refine a.congr fun N => ?_
    simp only [Function.comp, pow_one]
    field_simp
  let Er : ℕ → ℂ := fun N => poly N 0 / (c N ^ 3 * (√N : ℝ) * cexp (N * phase (t₀ + η * I))) + ((√N : ℝ) : ℂ) * ((N : ℂ)⁻¹ * cexp (-(N * phase (t₀ + η * I))) *
      ∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), upper N (x + ((η * N : ℝ) : ℂ) * I) / (cexp (2 * Real.pi * I * (x + ((η * N : ℝ) : ℂ) * I)) - 1))
  have hE : Tendsto Er atTop (𝓝 0) := by
    refine squeeze_zero_norm' ?_ (by simpa using (small C (v / 2) (by linarith)).add (small (3 * (η + β)) (v - Real.pi * η) (by linarith)))
    filter_upwards [eventually_ne_atTop 0] with N hN
    have hNr : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
    have hN0 : (0 : ℝ) < N := by linarith
    obtain ⟨hc1, hc2⟩ := hc N hN
    obtain ⟨R, hR1, hR2⟩ := hc2 (η * N) (β * N) (by positivity) (by positivity)
    set T := ∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), upper N (x + ((η * N : ℝ) : ℂ) * I) / (cexp (2 * Real.pi * I * (x + ((η * N : ℝ) : ℂ) * I)) - 1)
    set L := ∫ x : ℝ in (-(1 / 2))..(N - 1 / 2), lower N (x + ((-(β * N) : ℝ) : ℂ) * I) / (cexp (2 * Real.pi * I * (x + ((-(β * N) : ℝ) : ℂ) * I)) - 1)
    have hL : ‖L‖ ≤ C * N * Real.exp (v / 2 * N) := hB N hN
    have cn : 0 < ‖c N‖ := by
      rcases (norm_nonneg (c N)).eq_or_lt with h | h
      · rw [← h] at hc1; norm_num at hc1; exact absurd hc1.symm (by exact_mod_cast hN)
      · exact h
    have hc0 : c N ≠ 0 := norm_pos_iff.1 cn
    have hsq : 0 < √(N : ℝ) := Real.sqrt_pos.2 hN0
    have hcs : ‖c N‖ = √(N : ℝ) := by rw [← hc1, Real.sqrt_sq cn.le]
    have hs0 : ((√(N : ℝ) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hsq.ne'
    have hs2 : ((√(N : ℝ) : ℝ) : ℂ) ^ 2 = N := by rw [← ofReal_pow, Real.sq_sqrt hN0.le, ofReal_natCast]
    have e1 : Er N = (conj (c N) ^ 3 * L + R) / (c N ^ 3 * (√N : ℝ) * cexp (N * phase (t₀ + η * I))) := by
      have e0 : Er N = poly N 0 / (c N ^ 3 * (√N : ℝ) * cexp (N * phase (t₀ + η * I))) +
          ((√N : ℝ) : ℂ) * ((N : ℂ)⁻¹ * cexp (-(N * phase (t₀ + η * I))) * T) := rfl
      rw [e0, hR2, exp_neg, ← hs2]
      have := exp_ne_zero (N * phase (t₀ + η * I))
      field_simp; ring
    have e2 : ‖c N ^ 3 * ((√N : ℝ) : ℂ) * cexp (N * phase (t₀ + η * I))‖ = N ^ 2 * Real.exp (v * N) := by
      rw [norm_mul, norm_mul, norm_pow, hcs, norm_real, Real.norm_of_nonneg hsq.le, norm_exp, ← ofReal_natCast, re_ofReal_mul, ← hv, mul_comm (N : ℝ) v,
        ← pow_succ, show 3 + 1 = 2 * 2 by norm_num, pow_mul, Real.sq_sqrt hN0.le]
    rw [e1, norm_div, e2, div_le_iff₀ (by positivity)]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_pow, RCLike.norm_conj, hcs]
    have e3 : √(N : ℝ) ^ 3 ≤ N ^ 2 := by
      have : √(N : ℝ) ≤ N := Real.sqrt_le_iff.2 ⟨by linarith, by nlinarith⟩
      calc √(N : ℝ) ^ 3 = √(N : ℝ) ^ 2 * √N := by ring
        _ = N * √N := by rw [Real.sq_sqrt hN0.le]
        _ ≤ N * N := by gcongr
        _ = _ := by ring
    have x1 : Real.exp (-(v / 2 * N)) * Real.exp (v * N) = Real.exp (v / 2 * N) := by rw [← Real.exp_add]; congr 1; ring
    have x2 : Real.exp (-((v - Real.pi * η) * N)) * Real.exp (v * N) = Real.exp (Real.pi * (η * N)) := by rw [← Real.exp_add]; congr 1; ring
    calc √(N : ℝ) ^ 3 * ‖L‖ + ‖R‖ ≤ N ^ 2 * (C * N * Real.exp (v / 2 * N)) + 3 * N ^ 2 * (η * N + β * N) * Real.exp (Real.pi * (η * N)) := by gcongr
      _ = _ := by rw [← x1, ← x2]; ring
  have h3 := hE.sub hT
  rw [zero_sub] at h3
  exact h3.congr fun N => by simp only [Er]; ring

end QOU.Mass.FiveTwoVolume
