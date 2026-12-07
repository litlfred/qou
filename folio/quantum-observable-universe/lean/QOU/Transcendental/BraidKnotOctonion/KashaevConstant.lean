import QOU.Core.KashaevSaddleFloor
import QOU.Core.KashaevWindow
import QOU.Transcendental.BraidKnotOctonion.KashaevFullSum
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand

/-!
# The 4₁ constant `3^{−1/4}`: `⟨4₁⟩_N ∼ 3^{−1/4} N^{3/2} e^{N·Vol(4₁)/2π}`

Closes the item left open in `KashaevSharpBand`. `KashaevFullSum.abs_kashaev_sub_model_le` is
instantiated at the window `W = ⌊N^{5/8}⌋`, the lower split `w = ⌊(2N+2)/3⌋`, `M = 16`, `K = 4`
(`eventually_abs_kashaev_sub_model`), and every error is sent to `0` relative to the Gaussian
model `g_{k*}·e^{L²/a}·√(π/a)` (`eventually_abs_kashaev_div_sub_one`, `tendsto_winU`).

The model then gives the constant, piece by piece:

* `g_{k*} / (N·e^{N·Vol/2π}) → 1` (`tendsto_peak_ratio`, from `abs_log_peak_sub_vol_le`);
* `e^{L²/a} → 1`, since `L = log(2 sin θ*) = O(1/N)` and `a ∼ π√3/N`
  (`tendsto_tilt_sq_div_gaussCoeff`);
* `√(π/a)/√N → 3^{−1/4}`, since `N·a → −π·cot(5π/6) = π√3` (`tendsto_sqrt_pi_div_gaussCoeff`).

**Main results.**

* `tendsto_kashaev_constant`: `⟨4₁⟩_N / (N·√N·e^{N·Vol(4₁)/2π}) → 3^{−1/4}`.
* `tendsto_log_kashaev_constant`: `log⟨4₁⟩_N − N·Vol/2π − (3/2)·log N → −¼·log 3`.

Sorry-free, standard axioms only. The exponent `5/8` is any choice in `(1/2, 2/3)`: the tails need
`W²/N → ∞` (here `≥ N^{1/4}/2`), the window cubic error needs `W³/N² → 0` (here `≤ N^{−1/8}`).

-- Ref: [andersen-hansen2006] https://doi.org/10.1142/S0218216506004555

Archimedean step: T2 tendsto_kashaev_constant
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology

/-! ## The saddle angle -/

theorem tendsto_saddleAngle : Tendsto saddleAngle atTop (𝓝 (5 * π / 6)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun N => norm_nonneg _) ?_
    ((tendsto_const_div_atTop_nhds_zero_nat π))
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hθ_ : |saddleAngle N - 5 * π / 6| ≤ π / N := by
    have hNR_ : (0 : ℝ) < N := by exact_mod_cast hN
    have h_ := QOU.Core.saddleAngle_abs_le_inv (R := ℝ) N (θ := saddleAngle N)
      (iN := (N : ℝ)⁻¹) (s := 1 / 6) Real.pi_pos.le
      (by unfold saddleAngle; rw [div_eq_mul_inv]) (inv_mul_cancel₀ hNR_.ne')
      (by positivity) (by norm_num) (by norm_num)
    rwa [show 5 * π * (1 / 6) = 5 * π / 6 by ring, show π * (N : ℝ)⁻¹ = π / N by ring] at h_
  exact hθ_

/-- `N·a_N → π√3`, `a_N` the Gaussian coefficient at the saddle. -/
theorem tendsto_N_mul_gaussCoeff :
    Tendsto (fun N : ℕ => (N : ℝ) * kashaevGaussCoeff N (5 * N / 6)) atTop
      (𝓝 (π * Real.sqrt 3)) := by
  have hc := (Real.continuous_cos.tendsto _).comp tendsto_saddleAngle
  have hs := (Real.continuous_sin.tendsto _).comp tendsto_saddleAngle
  rw [cos_five_pi_div_six] at hc
  rw [sin_five_pi_div_six] at hs
  have h := ((hc.div hs (by norm_num)).const_mul π).neg
  have hv : -(π * (-(Real.sqrt 3 / 2) / (1 / 2))) = π * Real.sqrt 3 := by ring
  rw [hv] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  simp only [Pi.div_apply, Function.comp_apply, kashaevGaussCoeff, saddleAngle]
  field_simp

/-- `a_N > 0` once `N ≥ 6`. -/
theorem gaussCoeff_pos {N : ℕ} (hN : 6 ≤ N) : 0 < kashaevGaussCoeff N (5 * N / 6) := by
  have hpi := Real.pi_pos
  have hNR : (6 : ℝ) ≤ N := by exact_mod_cast hN
  have hθ_ : |saddleAngle N - 5 * π / 6| ≤ π / N := by
    have hNR_ : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h_ := QOU.Core.saddleAngle_abs_le_inv (R := ℝ) N (θ := saddleAngle N)
      (iN := (N : ℝ)⁻¹) (s := 1 / 6) Real.pi_pos.le
      (by unfold saddleAngle; rw [div_eq_mul_inv]) (inv_mul_cancel₀ hNR_.ne')
      (by positivity) (by norm_num) (by norm_num)
    rwa [show 5 * π * (1 / 6) = 5 * π / 6 by ring, show π * (N : ℝ)⁻¹ = π / N by ring] at h_
  have h := abs_le.mp hθ_
  have hπN : π / N ≤ π / 6 := div_le_div_of_nonneg_left hpi.le (by norm_num) hNR
  apply kashaevGaussCoeff_pos (by omega)
  · have := h.1; unfold saddleAngle at this; linarith
  · obtain ⟨_, h2⟩ := argmax_angle_mem hN; linarith

theorem tendsto_gaussCoeff_zero :
    Tendsto (fun N : ℕ => kashaevGaussCoeff N (5 * N / 6)) atTop (𝓝 0) := by
  have h := tendsto_N_mul_gaussCoeff.mul (tendsto_const_div_atTop_nhds_zero_nat 1)
  rw [mul_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  field_simp

/-- `π²/a_N → ∞`. -/
theorem tendsto_pi_sq_div_gaussCoeff :
    Tendsto (fun N : ℕ => π ^ 2 / kashaevGaussCoeff N (5 * N / 6)) atTop atTop := by
  have hpos : ∀ᶠ N : ℕ in atTop, 0 < kashaevGaussCoeff N (5 * N / 6) := by
    filter_upwards [eventually_ge_atTop 6] with N hN; exact gaussCoeff_pos hN
  have h := (tendsto_inv_nhdsGT_zero.comp
    (tendsto_nhdsWithin_iff.mpr ⟨tendsto_gaussCoeff_zero, hpos⟩))
  exact (h.const_mul_atTop (by positivity : (0 : ℝ) < π ^ 2)).congr fun N => by
    simp [Function.comp, div_eq_mul_inv]

theorem abs_sin_sub_sin_le' (x y : ℝ) : |Real.sin x - Real.sin y| ≤ |x - y| := by
  rw [Real.sin_sub_sin, abs_mul, abs_mul, abs_two]
  have h1 := Real.abs_sin_le_abs (x := (x - y) / 2)
  have h2 := Real.abs_cos_le_one ((x + y) / 2)
  rw [abs_div, abs_two] at h1
  have h0 := abs_nonneg (Real.sin ((x - y) / 2))
  nlinarith [abs_nonneg (Real.cos ((x + y) / 2))]

/-- The tilt `L_N = log(2 sin θ*)` is `O(1/N)`. -/
theorem abs_gaussTilt_le {N : ℕ} (hN : 12 ≤ N) :
    |kashaevTilt N (5 * N / 6)| ≤ 8 * π / N := by
  have hpi := Real.pi_pos
  have hNR : (12 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  have hθ_ : |saddleAngle N - 5 * π / 6| ≤ π / N := by
    have hNR_ : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h_ := QOU.Core.saddleAngle_abs_le_inv (R := ℝ) N (θ := saddleAngle N)
      (iN := (N : ℝ)⁻¹) (s := 1 / 6) Real.pi_pos.le
      (by unfold saddleAngle; rw [div_eq_mul_inv]) (inv_mul_cancel₀ hNR_.ne')
      (by positivity) (by norm_num) (by norm_num)
    rwa [show 5 * π * (1 / 6) = 5 * π / 6 by ring, show π * (N : ℝ)⁻¹ = π / N by ring] at h_
  have hθ := hθ_
  have hs : |Real.sin (saddleAngle N) - 1 / 2| ≤ π / N := by
    rw [← sin_five_pi_div_six]
    exact (abs_sin_sub_sin_le' _ _).trans hθ
  have hπN : π / N ≤ π / 12 := div_le_div_of_nonneg_left hpi.le (by norm_num) hNR
  set y := 2 * Real.sin (saddleAngle N) with hy
  have hy1 : |y - 1| ≤ 2 * π / N := by
    rw [hy, show 2 * Real.sin (saddleAngle N) - 1 = 2 * (Real.sin (saddleAngle N) - 1 / 2) by ring,
      abs_mul, abs_two]
    rw [mul_div_assoc]; linarith
  have hpi4 := Real.pi_lt_d2
  have hyh : 1 / 4 ≤ y := by
    have := (abs_le.mp hy1).1
    have : 2 * π / N ≤ 2 * π / 12 := div_le_div_of_nonneg_left (by positivity) (by norm_num) hNR
    linarith
  have hy0 : 0 < y := by linarith
  have hup := Real.log_le_sub_one_of_pos hy0
  have hlo := Real.one_sub_inv_le_log_of_pos hy0
  have hL : kashaevTilt N (5 * N / 6) = Real.log y := by
    simp only [kashaevTilt, hy, saddleAngle]
  rw [hL, abs_le]
  have h1 := abs_le.mp hy1
  constructor
  · have : 1 - y⁻¹ = (y - 1) / y := by field_simp
    rw [this] at hlo
    have hz : 0 ≤ 2 * π / N := by positivity
    have : -(4 * (2 * π / N)) ≤ (y - 1) / y := by
      rw [le_div_iff₀ hy0]; nlinarith [h1.1, h1.2]
    have e : 8 * π / N = 4 * (2 * π / N) := by ring
    rw [e]; linarith
  · have e : 8 * π / N = 4 * (2 * π / N) := by ring
    have : 0 ≤ 2 * π / N := by positivity
    rw [e]; linarith [h1.2]

/-- `L_N²/a_N → 0`. -/
theorem tendsto_tilt_sq_div_gaussCoeff :
    Tendsto (fun N : ℕ => kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
      atTop (𝓝 0) := by
  have hpi := Real.pi_pos
  -- bound: L²/a ≤ (8π)²/N² / a = (4π)² / (N · (N a))
  have hNa := tendsto_N_mul_gaussCoeff
  have hlim : Tendsto (fun N : ℕ => (8 * π) ^ 2 / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6))
      * (1 / (N : ℝ))) atTop (𝓝 0) := by
    have := (hNa.inv₀ (by positivity)).const_mul ((8 * π) ^ 2)
    have h2 := this.mul (tendsto_const_div_atTop_nhds_zero_nat 1)
    rw [mul_zero] at h2
    exact h2.congr fun N => by simp [div_eq_mul_inv]
  refine squeeze_zero' ?_ ?_ hlim
  · filter_upwards [eventually_ge_atTop 6] with N hN
    exact div_nonneg (sq_nonneg _) (gaussCoeff_pos hN).le
  · filter_upwards [eventually_ge_atTop 12] with N hN
    have ha := gaussCoeff_pos (N := N) (by omega)
    have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have hL := abs_gaussTilt_le hN
    have hsq : kashaevTilt N (5 * N / 6) ^ 2 ≤ (8 * π / N) ^ 2 := by
      rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hL 2
    calc kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6)
        ≤ (8 * π / N) ^ 2 / kashaevGaussCoeff N (5 * N / 6) :=
          div_le_div_of_nonneg_right hsq ha.le
      _ = (8 * π) ^ 2 / ((N : ℝ) * kashaevGaussCoeff N (5 * N / 6)) * (1 / (N : ℝ)) := by
          field_simp

/-- `√(π/a_N)/√N → 3^{−1/4}` (written `1/√√3`). -/
theorem tendsto_sqrt_pi_div_gaussCoeff :
    Tendsto (fun N : ℕ => Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6)) / Real.sqrt N)
      atTop (𝓝 (1 / Real.sqrt (Real.sqrt 3))) := by
  have hpi := Real.pi_pos
  have h3 : 0 < Real.sqrt 3 := by positivity
  have h := ((tendsto_N_mul_gaussCoeff.inv₀ (by positivity)).const_mul π).sqrt
  have hv : Real.sqrt (π * (π * Real.sqrt 3)⁻¹) = 1 / Real.sqrt (Real.sqrt 3) := by
    rw [show π * (π * Real.sqrt 3)⁻¹ = 1 / Real.sqrt 3 by field_simp, Real.sqrt_div' 1 h3.le,
      Real.sqrt_one]
  rw [hv] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 6] with N hN
  have ha := gaussCoeff_pos hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  rw [← Real.sqrt_div' _ hNR.le]
  congr 1
  field_simp

/-! ## The peak term -/

theorem tendsto_sin_saddleAngle :
    Tendsto (fun N : ℕ => Real.sin (saddleAngle N)) atTop (𝓝 (1 / 2)) := by
  have := (Real.continuous_sin.tendsto _).comp tendsto_saddleAngle
  rwa [sin_five_pi_div_six] at this

theorem tendsto_cos_saddleAngle :
    Tendsto (fun N : ℕ => Real.cos (saddleAngle N)) atTop (𝓝 (-(Real.sqrt 3 / 2))) := by
  have := (Real.continuous_cos.tendsto _).comp tendsto_saddleAngle
  rwa [cos_five_pi_div_six] at this

/-- `e_N → 0`. -/
theorem tendsto_bandPeakErr : Tendsto bandPeakErr atTop (𝓝 0) := by
  have hpi := Real.pi_pos
  have hk : Tendsto (fun N : ℕ => 1 / (144 * ((5 * N / 6 : ℕ) : ℝ) ^ 2)) atTop (𝓝 0) := by
    have h := ((tendsto_const_div_pow (1 : ℝ) 2 (by norm_num)).comp ((Nat.tendsto_div_const_atTop (n := 6) (by norm_num)).comp
          (tendsto_id.const_mul_atTop' (by norm_num : 0 < 5)))).const_mul (1 / 144)
    rw [mul_zero] at h
    exact h.congr fun N => by simp [Function.comp]; ring
  have hN1 := tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ)
  have hN2 := (tendsto_const_div_pow (1 : ℝ) 2 (by norm_num))
  have hs := tendsto_sin_saddleAngle
  have hs2 : Tendsto (fun N : ℕ => 1 / (12 * Real.sin (saddleAngle N) ^ 2)) atTop
      (𝓝 (1 / (12 * (1 / 2) ^ 2))) :=
    (tendsto_const_nhds.div ((hs.pow 2).const_mul 12) (by norm_num))
  have hsum := ((hk.add (hN2.const_mul (7 / 12 * π ^ 2))).add
      ((hN2.const_mul (π ^ 2)).mul hs2)).const_mul 2
    |>.add ((hN1.const_mul (Real.sqrt 3 * π)).add (hN2.const_mul (4 * π ^ 2 / 3)))
  simp only [mul_zero, zero_mul, add_zero] at hsum
  refine hsum.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  unfold bandPeakErr
  field_simp
  ring

/-- `c_N − log N → 0`. -/
theorem tendsto_bandCentre_sub_log :
    Tendsto (fun N : ℕ => bandCentre N - Real.log N) atTop (𝓝 0) := by
  have hpi := Real.pi_pos
  have hs := tendsto_sin_saddleAngle
  have hc := tendsto_cos_saddleAngle
  have hlog : Tendsto (fun N : ℕ => Real.log (2 * Real.sin (saddleAngle N))) atTop (𝓝 0) := by
    have := ((Real.continuousAt_log (by norm_num : (2 * (1 / 2 : ℝ)) ≠ 0)).tendsto).comp
      (hs.const_mul 2)
    simpa using this
  have hcot := ((tendsto_const_div_atTop_nhds_zero_nat (π / 6)).mul
    (hc.div hs (by norm_num)))
  rw [zero_mul] at hcot
  have h := hlog.add hcot
  rw [add_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 6] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hsin : 0 < Real.sin (saddleAngle N) := by
    obtain ⟨h1, h2⟩ := argmax_angle_mem hN
    unfold saddleAngle
    exact Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  unfold bandCentre
  rw [show 2 * (N : ℝ) * Real.sin (saddleAngle N) = (N : ℝ) * (2 * Real.sin (saddleAngle N)) by ring,
    Real.log_mul hNR.ne' (by positivity)]
  simp only [Pi.div_apply]
  rw [div_mul_div_comm, mul_comm (6 : ℝ) N]
  ring

/-- **The peak**: `g_{k*} / (N·e^{N·Vol/2π}) → 1`. -/
theorem tendsto_peak_ratio :
    Tendsto (fun N : ℕ => kashaevProd N (5 * N / 6) / ((N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))))
      atTop (𝓝 1) := by
  -- the log of the ratio tends to 0
  have hd : Tendsto (fun N : ℕ => Real.log (kashaevProd N (5 * N / 6))
      - ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N)) atTop (𝓝 0) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    have hb := tendsto_bandPeakErr.add (tendsto_bandCentre_sub_log.norm)
    rw [norm_zero, add_zero] at hb
    refine squeeze_zero' (Eventually.of_forall fun N => norm_nonneg _) ?_ hb
    filter_upwards [eventually_ge_atTop 6] with N hN
    have hp := abs_log_peak_sub_vol_le hN
    simp only [Real.norm_eq_abs, sub_zero]
    calc |Real.log (kashaevProd N (5 * N / 6)) - ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N)|
        = |(Real.log (kashaevProd N (5 * N / 6)) - ((N : ℝ) * VOL_4_1 / (2 * π) + bandCentre N))
            + (bandCentre N - Real.log N)| := by ring_nf
      _ ≤ _ := (abs_add_le _ _).trans (by linarith)
  have he := (Real.continuous_exp.tendsto 0).comp hd
  rw [Real.exp_zero] at he
  refine he.congr' ?_
  filter_upwards [eventually_ge_atTop 6] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  simp only [Function.comp_apply]
  rw [Real.exp_sub, Real.exp_log hg, Real.exp_add, Real.exp_log hNR, mul_comm (Real.exp _)]

/-! ## The window `W = ⌊N^{5/8}⌋` -/

/-- The window half-width `W_N = ⌊N^{5/8}⌋`, defined exactly over `ℕ`
(`QOU.Core.kashaevWindow`: the largest `W` with `W⁸ ≤ N⁵`). -/
def winW (N : ℕ) : ℕ := QOU.Core.kashaevWindow N

/-- If `f ≥ 0`, `f⁸ ≤ g` eventually and `g → 0`, then `f → 0`. -/
theorem tendsto_zero_of_pow_eight_le {f g : ℕ → ℝ} (hf : ∀ n, 0 ≤ f n)
    (hfg : ∀ᶠ n in atTop, f n ^ 8 ≤ g n) (hg : Tendsto g atTop (𝓝 0)) :
    Tendsto f atTop (𝓝 0) := by
  have h0 : Tendsto (fun n => g n ^ ((1 : ℝ) / 8)) atTop (𝓝 0) := by
    have := hg.rpow_const (p := (1 : ℝ) / 8) (Or.inr (by norm_num))
    simpa [Real.zero_rpow] using this
  refine squeeze_zero' (Eventually.of_forall hf) ?_ h0
  filter_upwards [hfg] with n h
  calc f n = (f n ^ 8) ^ ((1 : ℝ) / 8) := by
        rw [← Real.rpow_natCast, ← Real.rpow_mul (hf n)]; norm_num
    _ ≤ _ := Real.rpow_le_rpow (by positivity) h (by norm_num)

theorem tendsto_winW_div : Tendsto (fun N : ℕ => (winW N : ℝ) / N) atTop (𝓝 0) := by
  refine tendsto_zero_of_pow_eight_le (fun N => by positivity) ?_
    (tendsto_const_div_pow (1 : ℝ) 3 (by norm_num))
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  have h : ((QOU.Core.kashaevWindow N : ℕ) : ℝ) ^ 8 * (N : ℝ) ^ 3 ≤ (N : ℝ) ^ 8 := by
    exact_mod_cast QOU.Core.kashaevWindow_pow_mul_le N
  show ((QOU.Core.kashaevWindow N : ℝ) / N) ^ 8 ≤ 1 / (N : ℝ) ^ 3
  rw [div_pow, div_le_div_iff₀ (pow_pos hNR 8) (pow_pos hNR 3)]
  linarith

/-- Eventually `12·(W + 1) ≤ N`. -/
theorem eventually_twelve_winW : ∀ᶠ N : ℕ in atTop, 12 * (winW N + 1) ≤ N := by
  have h := tendsto_winW_div.eventually (gt_mem_nhds (by norm_num : (0 : ℝ) < 1 / 24))
  filter_upwards [h, eventually_ge_atTop 24] with N h1 hN
  have hNR : (24 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  have : (winW N : ℝ) ≤ N / 24 := by
    rw [div_lt_iff₀ hN0] at h1; linarith
  have h12 : ((12 * (winW N + 1) : ℕ) : ℝ) ≤ N := by push_cast; linarith
  exact_mod_cast h12

theorem tendsto_winW_cube_div : Tendsto (fun N : ℕ => (winW N : ℝ) ^ 3 / (N : ℝ) ^ 2) atTop (𝓝 0) := by
  refine tendsto_zero_of_pow_eight_le (fun N => by positivity) ?_
    (tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ))
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  have h8 : ((winW N : ℕ) : ℝ) ^ 8 ≤ (N : ℝ) ^ 5 := by
    exact_mod_cast QOU.Core.kashaevWindow_pow_le N
  have h24 : ((winW N : ℝ) ^ 8) ^ 3 ≤ ((N : ℝ) ^ 5) ^ 3 := pow_le_pow_left₀ (by positivity) h8 3
  have e : ((winW N : ℝ) ^ 3 / (N : ℝ) ^ 2) ^ 8 = ((winW N : ℝ) ^ 8) ^ 3 / (N : ℝ) ^ 16 := by
    rw [div_pow]; ring
  rw [e, div_le_div_iff₀ (by positivity) hNR]
  nlinarith [pow_pos hNR 16, pow_pos hNR 15]

/-- `W(W+1)/N ≥ N^{1/4}/2` eventually. -/
theorem eventually_winW_sq_ge :
    ∀ᶠ N : ℕ in atTop, (N : ℝ) ^ ((1 : ℝ) / 4) / 2 ≤ (winW N : ℝ) * (winW N + 1) / N := by
  have hbig : Tendsto (fun N : ℕ => (N : ℝ) ^ ((5 : ℝ) / 8)) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num)).comp tendsto_natCast_atTop_atTop
  filter_upwards [hbig.eventually_ge_atTop 2, eventually_gt_atTop 0] with N h2 hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  set r := (N : ℝ) ^ ((5 : ℝ) / 8) with hr
  have hr8 : r ^ 8 = (N : ℝ) ^ 5 := by
    rw [hr, ← Real.rpow_natCast, ← Real.rpow_mul hNR.le, ← Real.rpow_natCast (N : ℝ) 5]; norm_num
  have hW1 : r < winW N + 1 := by
    by_contra hcon; push_neg at hcon
    have h1 : ((winW N : ℝ) + 1) ^ 8 ≤ r ^ 8 := pow_le_pow_left₀ (by positivity) hcon 8
    have h2 : ((winW N + 1 : ℕ) : ℝ) ^ 8 > (N : ℝ) ^ 5 := by
      exact_mod_cast QOU.Core.lt_kashaevWindow_succ_pow N
    push_cast at h2; linarith
  have hW0 : r / 2 ≤ (winW N : ℝ) := by linarith
  have hsq : r * r = (N : ℝ) ^ ((1 : ℝ) / 4) * N := by
    rw [hr, ← Real.rpow_add hNR, ← Real.rpow_add_one hNR.ne']; norm_num
  rw [le_div_iff₀ hNR]
  have : r * r / 2 ≤ (winW N : ℝ) * (winW N + 1) := by
    have := mul_le_mul hW0 hW1.le (by positivity) (by positivity)
    linarith
  nlinarith

/-- `Φ_N = N·e^{−N^{1/4}/2} → 0`. -/
theorem tendsto_phi :
    Tendsto (fun N : ℕ => (N : ℝ) * Real.exp (-((N : ℝ) ^ ((1 : ℝ) / 4) / 2))) atTop (𝓝 0) := by
  have h4 := (tendsto_pow_mul_exp_neg_atTop_nhds_zero 4).comp
    ((tendsto_id.atTop_div_const (by norm_num : (0 : ℝ) < 2)).comp
      ((tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 1 / 4)).comp tendsto_natCast_atTop_atTop))
  have h := h4.const_mul 16
  rw [mul_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  simp only [Function.comp_apply, id]
  have : ((N : ℝ) ^ ((1 : ℝ) / 4)) ^ 4 = N := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hNR.le]; norm_num
  rw [div_pow, this]; ring

/-! ## The window hypotheses -/

theorem quarter_le_sin {x : ℝ} (h1 : 3 * π / 4 ≤ x) (h2 : x ≤ 11 * π / 12) :
    1 / 4 ≤ Real.sin x := by
  have hpi := Real.pi_gt_d2
  have hpi' := Real.pi_lt_d2
  have hy : Real.sin (π / 12) ≤ Real.sin (π - x) :=
    Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  rw [Real.sin_pi_sub] at hy
  have hc := Real.sin_gt_sub_cube (x := π / 12) (by positivity) (by linarith)
  have hcube : (π / 12) ^ 3 ≤ (0.27 : ℝ) ^ 3 :=
    pow_le_pow_left₀ (by positivity) (by linarith) 3
  norm_num at hcube
  linarith

/-- The window sits in `[3π/4, 11π/12]` once `12(W+1) ≤ N`. -/
theorem window_mem {N : ℕ} (hN : 12 ≤ N) (hW : 12 * (winW N + 1) ≤ N) {x : ℝ}
    (hx : x ∈ Set.Icc (((5 * N / 6 - winW N : ℕ) : ℝ) * π / N)
        (((5 * N / 6 + winW N : ℕ) : ℝ) * π / N)) :
    3 * π / 4 ≤ x ∧ x ≤ 11 * π / 12 := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hWk : winW N ≤ 5 * N / 6 := by omega
  have h1 : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
  have h2 : 5 * N < 6 * (5 * N / 6) + 6 := by omega
  have h1R : 6 * ((5 * N / 6 : ℕ) : ℝ) ≤ 5 * N := by exact_mod_cast h1
  have h2R : 5 * (N : ℝ) < 6 * ((5 * N / 6 : ℕ) : ℝ) + 6 := by exact_mod_cast h2
  have hWR : 12 * ((winW N : ℝ) + 1) ≤ N := by exact_mod_cast hW
  obtain ⟨hx1, hx2⟩ := hx
  rw [Nat.cast_sub hWk, Nat.cast_add] at *
  constructor
  · refine le_trans ?_ hx1
    rw [le_div_iff₀ hNR]; nlinarith
  · refine hx2.trans ?_
    rw [div_le_iff₀ hNR]; nlinarith

/-- The constant `B_N` of the window bound. -/
noncomputable def winB (N : ℕ) : ℝ :=
  84 / (N : ℝ) ^ 2 + 16 * π ^ 2 * (winW N : ℝ) ^ 3 / (3 * (N : ℝ) ^ 2)
    + 4 * π * (winW N : ℝ) / N + 16 * π ^ 2 * (winW N : ℝ) / (6 * (N : ℝ) ^ 2)

theorem tendsto_winB : Tendsto winB atTop (𝓝 0) := by
  have hN2 := (tendsto_const_div_pow (1 : ℝ) 2 (by norm_num))
  have hW1 := tendsto_winW_div
  have hW3 := tendsto_winW_cube_div
  have hN1 := tendsto_const_div_atTop_nhds_zero_nat (1 : ℝ)
  have h := (((hN2.const_mul 84).add (hW3.const_mul (16 * π ^ 2 / 3))).add
    (hW1.const_mul (4 * π))).add ((hW1.mul hN1).const_mul (16 * π ^ 2 / 6))
  simp only [mul_zero, add_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  unfold winB; field_simp

/-- `logKashaevErr` is `≤ 42/N²` on the window. -/
theorem logKashaevErr_le_window {N k' : ℕ} (hN : 12 ≤ N) (hW : 12 * (winW N + 1) ≤ N)
    (hk' : k' ∈ Finset.Icc (5 * N / 6 - winW N) (5 * N / 6 + winW N)) :
    logKashaevErr N k' ≤ 42 / (N : ℝ) ^ 2 := by
  have hpi := Real.pi_pos
  have hpi' := Real.pi_lt_d2
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  obtain ⟨hk1, hk2⟩ := Finset.mem_Icc.mp hk'
  have hmem : ((k' : ℕ) : ℝ) * π / N ∈ Set.Icc (((5 * N / 6 - winW N : ℕ) : ℝ) * π / N)
      (((5 * N / 6 + winW N : ℕ) : ℝ) * π / N) := by
    constructor
    · apply div_le_div_of_nonneg_right _ hNR.le
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast hk1) hpi.le
    · apply div_le_div_of_nonneg_right _ hNR.le
      exact mul_le_mul_of_nonneg_right (by exact_mod_cast hk2) hpi.le
  obtain ⟨hx1, hx2⟩ := window_mem hN hW hmem
  have hs := quarter_le_sin hx1 hx2
  have hk'N : N ≤ 2 * k' := by omega
  have hk'R : (N : ℝ) ≤ 2 * k' := by exact_mod_cast hk'N
  have hk'pos : (0 : ℝ) < k' := by linarith
  unfold logKashaevErr
  have t1 : 1 / (144 * (k' : ℝ) ^ 2) ≤ 1 / (N : ℝ) ^ 2 := by
    apply one_div_le_one_div_of_le (by positivity); nlinarith
  have hs2 : 1 / 16 ≤ Real.sin ((k' : ℝ) * π / N) ^ 2 := by nlinarith
  have t3 : (π / N) ^ 2 / (12 * Real.sin ((k' : ℝ) * π / N) ^ 2) ≤ 16 * (π / N) ^ 2 / 12 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    have : 0 ≤ (π / N) ^ 2 := sq_nonneg _
    nlinarith
  have e : (π / (N : ℝ)) ^ 2 = π ^ 2 / (N : ℝ) ^ 2 := by rw [div_pow]
  rw [e] at t3 ⊢
  have hpisq : π ^ 2 < 10 := by nlinarith
  have key : 2 * (1 / (N : ℝ) ^ 2 + 7 / 12 * (π ^ 2 / N ^ 2) + 16 * (π ^ 2 / N ^ 2) / 12)
      ≤ 42 / (N : ℝ) ^ 2 := by
    rw [show 2 * (1 / (N : ℝ) ^ 2 + 7 / 12 * (π ^ 2 / N ^ 2) + 16 * (π ^ 2 / N ^ 2) / 12)
        = (2 + 23 / 6 * π ^ 2) / (N : ℝ) ^ 2 by field_simp; ring]
    apply div_le_div_of_nonneg_right _ (by positivity); nlinarith
  linarith

/-- The lower split `w_N = ⌊(2N+2)/3⌋`. -/
def winSplit (N : ℕ) : ℕ := (2 * N + 2) / 3

/-- **The full-sum bound, instantiated.** Eventually in `N`, `abs_kashaev_sub_model_le` holds at
`W = ⌊N^{5/8}⌋`, `w = ⌊(2N+2)/3⌋`, `M = 16`, `K = 4`, `B = winB N`. -/
theorem eventually_abs_kashaev_sub_model :
    ∀ᶠ N : ℕ in atTop,
    |kashaev N
        - kashaevProd N (5 * N / 6)
          * (Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
             * Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6)))|
      ≤ kashaevProd N (5 * N / 6)
        * (((Real.exp (winB N) - 1)
              * (Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
                   * Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6))
                 + gaussWindowErr (kashaevGaussCoeff N (5 * N / 6))
                     (kashaevTilt N (5 * N / 6)) (winW N))
            + gaussWindowErr (kashaevGaussCoeff N (5 * N / 6))
                (kashaevTilt N (5 * N / 6)) (winW N))
           + ((winSplit N : ℝ) / (N : ℝ) ^ 2
              + (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ))
                / (π * ((5 * N / 6 - winSplit N : ℕ) : ℝ)
                   * (((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1)))
           + (N : ℝ) * Real.exp (-(π * ((winW N : ℝ) + 1) * (winW N : ℝ)
                                   / (Real.sqrt 3 * N)))
           + (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((winW N : ℝ) + 1) * (winW N : ℝ)
                                   / N))) := by
  filter_upwards [eventually_twelve_winW, eventually_ge_atTop 100] with N hW hN
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hθ_ : |saddleAngle N - 5 * π / 6| ≤ π / N := by
    have hNR_ : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h_ := QOU.Core.saddleAngle_abs_le_inv (R := ℝ) N (θ := saddleAngle N)
      (iN := (N : ℝ)⁻¹) (s := 1 / 6) Real.pi_pos.le
      (by unfold saddleAngle; rw [div_eq_mul_inv]) (inv_mul_cancel₀ hNR_.ne')
      (by positivity) (by norm_num) (by norm_num)
    rwa [show 5 * π * (1 / 6) = 5 * π / 6 by ring, show π * (N : ℝ)⁻¹ = π / N by ring] at h_
  have hθ := abs_le.mp hθ_
  have hπN : π / N ≤ π / 100 :=
    div_le_div_of_nonneg_left hpi.le (by norm_num) (by exact_mod_cast hN)
  obtain ⟨_, hθhi⟩ := argmax_angle_mem (N := N) (by omega)
  unfold saddleAngle at hθ
  have hmemW : ∀ x ∈ Set.Icc (((5 * N / 6 - winW N : ℕ) : ℝ) * π / N)
      (((5 * N / 6 + winW N : ℕ) : ℝ) * π / N), 3 * π / 4 ≤ x ∧ x ≤ 11 * π / 12 :=
    fun x hx => window_mem (by omega) hW hx
  refine abs_kashaev_sub_model_le (M := 16) (K := 4) (by omega) (by omega)
    (by unfold winSplit; omega) (by unfold winSplit; omega) (by unfold winSplit; omega)
    (by unfold winSplit; omega) (by unfold winSplit; omega) (by omega) (by omega) (by omega)
    (by linarith) (by linarith) ?_ ?_ ?_ ?_
  · intro x hx
    obtain ⟨h1, h2⟩ := hmemW x hx
    exact ⟨by linarith, by linarith⟩
  · intro x hx
    obtain ⟨h1, h2⟩ := hmemW x hx
    have hs := quarter_le_sin h1 h2
    rw [div_le_iff₀ (by positivity)]; nlinarith
  · intro x hx
    obtain ⟨h1, h2⟩ := hmemW x hx
    have hs := quarter_le_sin h1 h2
    rw [abs_div, abs_of_pos (by linarith : 0 < Real.sin x), div_le_iff₀ (by linarith)]
    have := Real.abs_cos_le_one x
    linarith
  · intro k' hk'
    have hkstar : 5 * N / 6 ∈ Finset.Icc (5 * N / 6 - winW N) (5 * N / 6 + winW N) :=
      Finset.mem_Icc.mpr ⟨Nat.sub_le _ _, Nat.le_add_right _ _⟩
    have e1 := logKashaevErr_le_window (by omega) hW hkstar
    have e2 := logKashaevErr_le_window (by omega) hW hk'
    obtain ⟨hk1, hk2⟩ := Finset.mem_Icc.mp hk'
    have hWk : winW N ≤ 5 * N / 6 := by omega
    have hd : |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| ≤ winW N := by
      rw [abs_le]
      have a1 : ((5 * N / 6 - winW N : ℕ) : ℝ) ≤ k' := by exact_mod_cast hk1
      have a2 : (k' : ℝ) ≤ ((5 * N / 6 + winW N : ℕ) : ℝ) := by exact_mod_cast hk2
      rw [Nat.cast_sub hWk] at a1; push_cast at a2
      constructor <;> linarith
    have hd0 := abs_nonneg ((k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ))
    have hd3 : |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| ^ 3 ≤ (winW N : ℝ) ^ 3 :=
      pow_le_pow_left₀ hd0 hd 3
    unfold winB
    have t1 : 16 * π ^ 2 * |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| ^ 3 / (3 * (N : ℝ) ^ 2)
        ≤ 16 * π ^ 2 * (winW N : ℝ) ^ 3 / (3 * (N : ℝ) ^ 2) := by gcongr
    have t2 : 4 * π * |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| / (N : ℝ)
        ≤ 4 * π * (winW N : ℝ) / N := by gcongr
    have t3 : 16 * π ^ 2 * |(k' : ℝ) - ((5 * N / 6 : ℕ) : ℝ)| / (6 * (N : ℝ) ^ 2)
        ≤ 16 * π ^ 2 * (winW N : ℝ) / (6 * (N : ℝ) ^ 2) := by gcongr
    have e3 : 42 / (N : ℝ) ^ 2 + 42 / (N : ℝ) ^ 2 = 84 / (N : ℝ) ^ 2 := by ring
    linarith

/-! ## Each relative error tends to zero -/

/-- `Φ_N = N·e^{−N^{1/4}/2}`. -/
noncomputable def winPhi (N : ℕ) : ℝ := (N : ℝ) * Real.exp (-((N : ℝ) ^ ((1 : ℝ) / 4) / 2))

theorem eventually_gaussCoeff_bounds :
    ∀ᶠ N : ℕ in atTop, 4 ≤ (N : ℝ) * kashaevGaussCoeff N (5 * N / 6)
      ∧ kashaevGaussCoeff N (5 * N / 6) ≤ 1 := by
  have h3 : (4 : ℝ) < π * Real.sqrt 3 := by
    have hs : (1.7 : ℝ) < Real.sqrt 3 := by
      rw [Real.lt_sqrt (by norm_num)]; norm_num
    nlinarith [Real.pi_gt_three]
  filter_upwards [tendsto_N_mul_gaussCoeff.eventually (eventually_ge_nhds h3),
    tendsto_gaussCoeff_zero.eventually (eventually_le_nhds (by norm_num : (0 : ℝ) < 1))]
    with N h1 h2
  exact ⟨h1, h2⟩

/-- `1 + 2e^{−x}/(1 − e^{−x}) ≤ 3 + 2/x` for `x > 0`. -/
theorem one_add_geom_le {x : ℝ} (hx : 0 < x) :
    1 + 2 * Real.exp (-x) / (1 - Real.exp (-x)) ≤ 3 + 2 / x := by
  have he := Real.add_one_le_exp x
  have hden := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 hx))
  have hm : Real.exp (-x) * Real.exp x = 1 := by rw [← Real.exp_add]; simp
  have hpos := Real.exp_pos (-x)
  have key : 2 * Real.exp (-x) / (1 - Real.exp (-x)) ≤ 2 / x := by
    rw [div_le_div_iff₀ hden hx]
    nlinarith [mul_le_mul_of_nonneg_left he hpos.le]
  linarith

theorem eventually_gaussY_le :
    ∀ᶠ N : ℕ in atTop,
      Real.exp (-kashaevGaussCoeff N (5 * N / 6) * ((winW N : ℝ) + 1) ^ 2 / 4)
        * (1 + 2 * Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)
             / (1 - Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)))
      ≤ 5 * winPhi N := by
  filter_upwards [eventually_gaussCoeff_bounds, eventually_winW_sq_ge, eventually_ge_atTop 6]
    with N ⟨h4, h1⟩ hsq hN
  set a := kashaevGaussCoeff N (5 * N / 6) with ha
  have hNR : (1 : ℝ) ≤ N := by exact_mod_cast (by omega : 1 ≤ N)
  have hapos : 0 < a := gaussCoeff_pos hN
  have hg := one_add_geom_le (x := a / 4) (by positivity)
  rw [show -(a / 4) = -a / 4 by ring] at hg
  have hg2 : 3 + 2 / (a / 4) ≤ 5 * N := by
    have e : 2 / (a / 4) = 8 / a := by field_simp; ring
    have : 8 / a ≤ 2 * N := by rw [div_le_iff₀ hapos]; nlinarith
    rw [e]; linarith
  -- exponent
  have hexp : -a * ((winW N : ℝ) + 1) ^ 2 / 4 ≤ -((N : ℝ) ^ ((1 : ℝ) / 4) / 2) := by
    have hW0 : (0 : ℝ) ≤ winW N := Nat.cast_nonneg _
    have hNpos : (0 : ℝ) < N := by linarith
    have : (N : ℝ) ^ ((1 : ℝ) / 4) / 2 ≤ a * ((winW N : ℝ) + 1) ^ 2 / 4 := by
      refine hsq.trans ?_
      rw [div_le_iff₀ hNpos]
      have : (winW N : ℝ) * (winW N + 1) ≤ ((winW N : ℝ) + 1) ^ 2 := by nlinarith
      nlinarith
    linarith
  unfold winPhi
  calc Real.exp (-a * ((winW N : ℝ) + 1) ^ 2 / 4) * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4)))
      ≤ Real.exp (-((N : ℝ) ^ ((1 : ℝ) / 4) / 2)) * (5 * N) :=
        mul_le_mul (Real.exp_le_exp.mpr hexp) (hg.trans hg2)
          (by have := Real.exp_pos (-a / 4)
              have hd : 0 < 1 - Real.exp (-a / 4) := by
                have := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 (by positivity : (0:ℝ) < a / 4)))
                rwa [show -(a / 4) = -a / 4 by ring] at this
              positivity) (Real.exp_pos _).le
    _ = 5 * ((N : ℝ) * Real.exp (-((N : ℝ) ^ ((1 : ℝ) / 4) / 2))) := by ring

theorem eventually_tails_le :
    ∀ᶠ N : ℕ in atTop,
      (N : ℝ) * Real.exp (-(π * ((winW N : ℝ) + 1) * (winW N : ℝ) / (Real.sqrt 3 * N))) ≤ winPhi N
      ∧ (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((winW N : ℝ) + 1) * (winW N : ℝ) / N))
          ≤ winPhi N := by
  filter_upwards [eventually_winW_sq_ge, eventually_gt_atTop 0] with N hsq hN
  have hNR : (0 : ℝ) < N := by exact_mod_cast hN
  have hpi := Real.pi_gt_three
  have hs3 : 1 < Real.sqrt 3 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hs3' : Real.sqrt 3 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hWW : (0 : ℝ) ≤ (winW N : ℝ) * (winW N + 1) := by positivity
  set q := (winW N : ℝ) * (winW N + 1) / N with hq
  have hq0 : 0 ≤ q := by positivity
  unfold winPhi
  constructor
  · apply mul_le_mul_of_nonneg_left _ hNR.le
    apply Real.exp_le_exp.mpr
    have : π * ((winW N : ℝ) + 1) * (winW N : ℝ) / (Real.sqrt 3 * N) = (π / Real.sqrt 3) * q := by
      rw [hq]; field_simp
    rw [this]
    have : 1 ≤ π / Real.sqrt 3 := by rw [le_div_iff₀ (by positivity)]; linarith
    nlinarith
  · apply mul_le_mul_of_nonneg_left _ hNR.le
    apply Real.exp_le_exp.mpr
    have : Real.sqrt 3 * π * ((winW N : ℝ) + 1) * (winW N : ℝ) / N = (Real.sqrt 3 * π) * q := by
      rw [hq]; field_simp
    rw [this]
    have h1' : 1 ≤ Real.sqrt 3 * π := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_right h1' hq0]

theorem eventually_below_le :
    ∀ᶠ N : ℕ in atTop,
      (winSplit N : ℝ) / (N : ℝ) ^ 2
        + (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ))
          / (π * ((5 * N / 6 - winSplit N : ℕ) : ℝ)
             * (((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1)) ≤ 57 := by
  filter_upwards [eventually_ge_atTop 100] with N hN
  have hNR : (100 : ℝ) ≤ N := by exact_mod_cast hN
  have hw : winSplit N ≤ N := by unfold winSplit; omega
  have hwR : (winSplit N : ℝ) ≤ N := by exact_mod_cast hw
  have hD7 : 7 * (5 * N / 6 - winSplit N) ≥ N := by unfold winSplit; omega
  have hD8 : 8 * (5 * N / 6 - winSplit N - 1) ≥ N := by unfold winSplit; omega
  have hD1 : 1 ≤ 5 * N / 6 - winSplit N := by unfold winSplit; omega
  set D := 5 * N / 6 - winSplit N with hDdef
  have hD7R : (N : ℝ) ≤ 7 * (D : ℝ) := by exact_mod_cast hD7
  have hD8R : (N : ℝ) ≤ 8 * ((D : ℝ) - 1) := by
    have : ((8 * (D - 1) : ℕ) : ℝ) = 8 * ((D : ℝ) - 1) := by
      rw [Nat.cast_mul, Nat.cast_sub hD1]; simp
    rw [← this]; exact_mod_cast hD8
  have hpi := Real.pi_gt_three
  have hs3 : Real.sqrt 3 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have hs0 := Real.sqrt_nonneg 3
  have hDpos : (0 : ℝ) < D := by linarith
  have hD1pos : (0 : ℝ) < (D : ℝ) - 1 := by linarith
  have t1 : (winSplit N : ℝ) / (N : ℝ) ^ 2 ≤ 1 := by
    rw [div_le_one (by positivity)]; nlinarith
  have t2 : (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ)) / (π * (D : ℝ) * ((D : ℝ) - 1)) ≤ 56 := by
    rw [div_le_iff₀ (by positivity)]
    have hw0 : (0 : ℝ) ≤ winSplit N := Nat.cast_nonneg _
    have a1 : (winSplit N : ℝ) * (Real.sqrt 3 * N) ≤ N * (2 * N) := by
      apply mul_le_mul hwR (by nlinarith) (by positivity) (by positivity)
    have a2 : (N : ℝ) * N ≤ 56 * ((D : ℝ) * ((D : ℝ) - 1)) := by nlinarith
    nlinarith
  linarith

/-! ## Assembly -/

/-- The Gaussian model factor `G_N = e^{L²/a}·√(π/a)`. -/
noncomputable def winG (N : ℕ) : ℝ :=
  Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
    * Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6))

/-- `X_N = 2e^{−π²/a}/(1 − e^{−π²/a})`. -/
noncomputable def winX (N : ℕ) : ℝ :=
  2 * Real.exp (-(π ^ 2 / kashaevGaussCoeff N (5 * N / 6)))
    / (1 - Real.exp (-(π ^ 2 / kashaevGaussCoeff N (5 * N / 6))))

/-- `s_N = √(a/π)`. -/
noncomputable def winS (N : ℕ) : ℝ := Real.sqrt (kashaevGaussCoeff N (5 * N / 6) / π)

/-- The relative-error bound `U_N`. -/
noncomputable def winU (N : ℕ) : ℝ :=
  (Real.exp (winB N) - 1)
      * (1 + winX N
          + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * (5 * winPhi N) * winS N)
    + (winX N + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
            * (5 * winPhi N) * winS N)
    + (57 + 2 * winPhi N) * winS N

theorem tendsto_winU : Tendsto winU atTop (𝓝 0) := by
  have hpi := Real.pi_pos
  have hB : Tendsto (fun N => Real.exp (winB N) - 1) atTop (𝓝 0) := by
    have := ((Real.continuous_exp.tendsto 0).comp tendsto_winB).sub_const 1
    simpa using this
  have hX : Tendsto winX atTop (𝓝 0) := by
    have he := Real.tendsto_exp_neg_atTop_nhds_zero.comp tendsto_pi_sq_div_gaussCoeff
    have := (he.const_mul 2).div ((tendsto_const_nhds (x := (1 : ℝ))).sub he)
      (by norm_num : (1 : ℝ) - 0 ≠ 0)
    simpa [winX, Function.comp] using this
  have hS : Tendsto winS atTop (𝓝 0) := by
    have := ((tendsto_gaussCoeff_zero.div_const π).sqrt)
    simpa [winS] using this
  have hP : Tendsto winPhi atTop (𝓝 0) := tendsto_phi
  have hE : Tendsto (fun N : ℕ => Real.exp (kashaevTilt N (5 * N / 6) ^ 2
      / kashaevGaussCoeff N (5 * N / 6))) atTop (𝓝 1) := by
    have := (Real.continuous_exp.tendsto 0).comp tendsto_tilt_sq_div_gaussCoeff
    simpa using this
  have hT := (hE.mul (hP.const_mul 5)).mul hS
  have h := ((hB.mul (((tendsto_const_nhds (x := (1 : ℝ))).add hX).add hT)).add (hX.add hT)).add
    (((tendsto_const_nhds (x := (57 : ℝ))).add (hP.const_mul 2)).mul hS)
  rw [show (0 : ℝ) * (1 + 0 + 1 * (5 * 0) * 0) + (0 + 1 * (5 * 0) * 0) + (57 + 2 * 0) * 0 = 0
    by ring] at h
  exact h.congr fun N => by unfold winU; ring

/-- `E/G = X + e^{L²/a}·Y·s`. -/
theorem gaussWindowErr_div_winG {N : ℕ} (hN : 6 ≤ N) :
    gaussWindowErr (kashaevGaussCoeff N (5 * N / 6)) (kashaevTilt N (5 * N / 6)) (winW N)
        / winG N
      = winX N + Real.exp (kashaevTilt N (5 * N / 6) ^ 2 / kashaevGaussCoeff N (5 * N / 6))
          * (Real.exp (-kashaevGaussCoeff N (5 * N / 6) * ((winW N : ℝ) + 1) ^ 2 / 4)
            * (1 + 2 * Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4)
                 / (1 - Real.exp (-kashaevGaussCoeff N (5 * N / 6) / 4))))
          * winS N := by
  have hpi := Real.pi_pos
  set a := kashaevGaussCoeff N (5 * N / 6) with ha
  set L := kashaevTilt N (5 * N / 6) with hL
  have hapos : 0 < a := gaussCoeff_pos hN
  have hsq : 0 < Real.sqrt (π / a) := Real.sqrt_pos.mpr (by positivity)
  have hss : Real.sqrt (π / a) * winS N = 1 := by
    rw [winS, ← ha, ← Real.sqrt_mul (by positivity)]
    rw [show π / a * (a / π) = 1 by field_simp, Real.sqrt_one]
  have haL : a * (L / a) ^ 2 = L ^ 2 / a := by field_simp
  have hG : winG N = Real.exp (L ^ 2 / a) * Real.sqrt (π / a) := rfl
  rw [hG, div_eq_iff (by positivity)]
  unfold gaussWindowErr winX
  rw [← ha, haL]
  have e1 : Real.exp (L ^ 2 / a) * (Real.sqrt (π / a) * winS N) = Real.exp (L ^ 2 / a) := by
    rw [hss, mul_one]
  first
  | linear_combination (Real.exp (-a * ((winW N : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4)))) * Real.exp (L ^ 2 / a) ^ 2 * hss
  | linear_combination (-(Real.exp (-a * ((winW N : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4))))) * Real.exp (L ^ 2 / a) ^ 2 * hss

/-- **`⟨4₁⟩_N` against its Gaussian model:** `|⟨4₁⟩_N/(g_{k*}·G_N) − 1| ≤ U_N` eventually. -/
theorem eventually_abs_kashaev_div_sub_one :
    ∀ᶠ N : ℕ in atTop,
      |kashaev N / (kashaevProd N (5 * N / 6) * winG N) - 1| ≤ winU N := by
  filter_upwards [eventually_abs_kashaev_sub_model, eventually_gaussY_le, eventually_tails_le,
    eventually_below_le, eventually_ge_atTop 100] with N hmain hY ⟨hT1, hT2⟩ hbel hN100
  have hN : 6 ≤ N := by omega
  have hpi := Real.pi_pos
  set a := kashaevGaussCoeff N (5 * N / 6) with ha
  set L := kashaevTilt N (5 * N / 6) with hL
  have hapos : 0 < a := gaussCoeff_pos hN
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have hsq : 0 < Real.sqrt (π / a) := Real.sqrt_pos.mpr (by positivity)
  have hGpos : 0 < winG N := by unfold winG; positivity
  have hE1 : 1 ≤ Real.exp (L ^ 2 / a) := Real.one_le_exp (by positivity)
  have hGge : Real.sqrt (π / a) ≤ winG N := by
    unfold winG; rw [← ha, ← hL]; nlinarith
  have hS0 : 0 ≤ winS N := Real.sqrt_nonneg _
  have hss : Real.sqrt (π / a) * winS N = 1 := by
    rw [winS, ← ha, ← Real.sqrt_mul (by positivity)]
    rw [show π / a * (a / π) = 1 by field_simp, Real.sqrt_one]
  have hinvG : 1 / winG N ≤ winS N := by
    rw [div_le_iff₀ hGpos]; nlinarith
  have hB0 : 0 ≤ Real.exp (winB N) - 1 := by
    have : 0 ≤ winB N := by unfold winB; positivity
    linarith [Real.one_le_exp this]
  set E := gaussWindowErr a L (winW N) with hEdef
  have hEG := gaussWindowErr_div_winG hN
  rw [← ha, ← hL] at hEG
  set Y := Real.exp (-a * ((winW N : ℝ) + 1) ^ 2 / 4)
      * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4))) with hYdef
  have hY0 : 0 ≤ Y := by
    have hd : 0 < 1 - Real.exp (-a / 4) := by
      have := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 (by positivity : (0:ℝ) < a / 4)))
      rwa [show -(a / 4) = -a / 4 by ring] at this
    rw [hYdef]; positivity
  have hX0 : 0 ≤ winX N := by
    unfold winX
    have := sub_pos.2 (Real.exp_lt_one_iff.2 (neg_lt_zero.2 (by positivity : (0:ℝ) < π ^ 2 / a)))
    rw [← ha]; positivity
  have hEGle : E / winG N ≤ winX N + Real.exp (L ^ 2 / a) * (5 * winPhi N) * winS N := by
    rw [hEG]
    have : Real.exp (L ^ 2 / a) * Y * winS N ≤ Real.exp (L ^ 2 / a) * (5 * winPhi N) * winS N := by
      apply mul_le_mul_of_nonneg_right _ hS0
      exact mul_le_mul_of_nonneg_left hY (by positivity)
    linarith
  -- the outside regions over G
  set R := (winSplit N : ℝ) / (N : ℝ) ^ 2
        + (winSplit N : ℝ) * (Real.sqrt 3 * (N : ℝ))
          / (π * ((5 * N / 6 - winSplit N : ℕ) : ℝ) * (((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1))
      with hRdef
  have hR0 : 0 ≤ R := by
    have hD : 2 ≤ 5 * N / 6 - winSplit N := by unfold winSplit; omega
    have : (1 : ℝ) ≤ ((5 * N / 6 - winSplit N : ℕ) : ℝ) - 1 := by
      have : (2 : ℝ) ≤ ((5 * N / 6 - winSplit N : ℕ) : ℝ) := by exact_mod_cast hD
      linarith
    rw [hRdef]; positivity
  set T1 := (N : ℝ) * Real.exp (-(π * ((winW N : ℝ) + 1) * (winW N : ℝ) / (Real.sqrt 3 * N)))
    with hT1def
  set T2 := (N : ℝ) * Real.exp (-(Real.sqrt 3 * π * ((winW N : ℝ) + 1) * (winW N : ℝ) / N))
    with hT2def
  set G := winG N with hGdef
  set ex := Real.exp (L ^ 2 / a) with hex
  have hm : |kashaev N - kashaevProd N (5 * N / 6) * G|
      ≤ kashaevProd N (5 * N / 6) * (((Real.exp (winB N) - 1) * (G + E) + E) + R + T1 + T2) :=
    hmain
  have hE0 : 0 ≤ E / G := by
    rw [hEG]; have := Real.exp_pos (L ^ 2 / a); positivity
  have hgG : 0 < kashaevProd N (5 * N / 6) * G := mul_pos hg hGpos
  have step1 : |kashaev N / (kashaevProd N (5 * N / 6) * G) - 1|
      = |kashaev N - kashaevProd N (5 * N / 6) * G| / (kashaevProd N (5 * N / 6) * G) := by
    rw [← abs_of_pos hgG, ← abs_div, abs_of_pos hgG, sub_div, div_self hgG.ne']
  have step2 : kashaevProd N (5 * N / 6) * (((Real.exp (winB N) - 1) * (G + E) + E) + R + T1 + T2)
        / (kashaevProd N (5 * N / 6) * G)
      = (Real.exp (winB N) - 1) * (1 + E / G) + E / G + (R + T1 + T2) * (1 / G) := by
    field_simp
    ring
  have hRT : (R + T1 + T2) * (1 / G) ≤ (57 + 2 * winPhi N) * winS N := by
    have h1 : R + T1 + T2 ≤ 57 + 2 * winPhi N := by linarith
    have h0 : 0 ≤ 1 / G := by positivity
    calc (R + T1 + T2) * (1 / G) ≤ (57 + 2 * winPhi N) * (1 / G) :=
          mul_le_mul_of_nonneg_right h1 h0
      _ ≤ (57 + 2 * winPhi N) * winS N := by
          apply mul_le_mul_of_nonneg_left hinvG
          have : 0 ≤ winPhi N := by unfold winPhi; positivity
          linarith
  rw [step1]
  refine (div_le_div_of_nonneg_right hm hgG.le).trans ?_
  rw [step2]
  unfold winU
  rw [← ha, ← hL]
  have hA : (Real.exp (winB N) - 1) * (1 + E / G)
      ≤ (Real.exp (winB N) - 1) * (1 + winX N + ex * (5 * winPhi N) * winS N) := by
    apply mul_le_mul_of_nonneg_left _ hB0; linarith
  linarith


theorem tendsto_kashaev_div_model :
    Tendsto (fun N : ℕ => kashaev N / (kashaevProd N (5 * N / 6) * winG N)) atTop (𝓝 1) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun N => norm_nonneg _) ?_ tendsto_winU
  filter_upwards [eventually_abs_kashaev_div_sub_one] with N h
  simpa [Real.norm_eq_abs] using h

theorem one_div_sqrt_sqrt_three : 1 / Real.sqrt (Real.sqrt 3) = (3 : ℝ) ^ (-(1 : ℝ) / 4) := by
  rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul (by norm_num), one_div,
    ← Real.rpow_neg (by norm_num)]
  norm_num

/-- **The 4₁ constant.** `⟨4₁⟩_N ∼ 3^{−1/4}·N^{3/2}·e^{N·Vol(4₁)/2π}`:
`⟨4₁⟩_N / (N·√N·e^{N·Vol(4₁)/2π}) → 3^{−1/4}`. -/
theorem tendsto_kashaev_constant :
    Tendsto (fun N : ℕ => kashaev N
        / ((N : ℝ) * Real.sqrt N * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))))
      atTop (𝓝 ((3 : ℝ) ^ (-(1 : ℝ) / 4))) := by
  rw [← one_div_sqrt_sqrt_three]
  have hE : Tendsto (fun N : ℕ => Real.exp (kashaevTilt N (5 * N / 6) ^ 2
      / kashaevGaussCoeff N (5 * N / 6))) atTop (𝓝 1) := by
    have := (Real.continuous_exp.tendsto 0).comp tendsto_tilt_sq_div_gaussCoeff
    simpa using this
  have h := ((tendsto_kashaev_div_model.mul tendsto_peak_ratio).mul hE).mul
    tendsto_sqrt_pi_div_gaussCoeff
  rw [one_mul, one_mul, one_mul] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 6] with N hN
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have ha := gaussCoeff_pos hN
  have hs : 0 < Real.sqrt (π / kashaevGaussCoeff N (5 * N / 6)) :=
    Real.sqrt_pos.mpr (by positivity)
  have hsN : 0 < Real.sqrt N := Real.sqrt_pos.mpr hNR
  unfold winG
  field_simp

/-- The same, on the `log` scale, with the constant split off:
`log⟨4₁⟩_N − N·Vol/2π − (3/2)·log N → −¼·log 3`. -/
theorem tendsto_log_kashaev_constant :
    Tendsto (fun N : ℕ => Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π)
        - 3 / 2 * Real.log N) atTop (𝓝 (-(Real.log 3 / 4))) := by
  have h := (Real.continuousAt_log (by positivity : (3 : ℝ) ^ (-(1 : ℝ) / 4) ≠ 0)).tendsto.comp
    tendsto_kashaev_constant
  rw [Real.log_rpow (by norm_num)] at h
  rw [show -(Real.log 3 / 4) = -(1 : ℝ) / 4 * Real.log 3 by ring]
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 6] with N hN
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hK : 0 < kashaev N := by
    have := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
    rw [kashaev_eq_sum]
    exact lt_of_lt_of_le this (Finset.single_le_sum (fun k _ => kashaevProd_nonneg N k)
      (Finset.mem_range.mpr (by omega)))
  have hsN : 0 < Real.sqrt N := Real.sqrt_pos.mpr hNR
  simp only [Function.comp_apply]
  rw [Real.log_div hK.ne' (by positivity), Real.log_mul (by positivity) (Real.exp_pos _).ne',
    Real.log_mul hNR.ne' hsN.ne', Real.log_exp, Real.log_sqrt hNR.le]
  ring

end QOU.Knot.FigureEightVolume
