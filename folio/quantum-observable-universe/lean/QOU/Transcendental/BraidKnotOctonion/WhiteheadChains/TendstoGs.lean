import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains

/-!
# Whitehead chains: `tendsto_Gs`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 tendsto_Gs
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- **Log-sine sums at a fixed proportion of `N`.** If `|k_N − rN| ≤ 2` with `0 < r < 1` and
`θ = rπ`, then `Σ_{j≤k_N} log(2 sin(jπ/N))` is
`−(N/π)Λ(θ) + (k_N − rN) log(2 sin θ) + ½ log(2N sin θ) + o(1)`. -/
theorem tendsto_Gs {r : ℝ} (h0 : 0 < r) (h1 : r < 1) {k : ℕ → ℕ}
    (hk : ∀ᶠ N : ℕ in atTop, |(k N : ℝ) - r * N| ≤ 2) :
    Tendsto (fun N : ℕ => Gs N (k N) - (-((N : ℝ) / π) * Lob (r * π)
        + ((k N : ℝ) - r * N) * Real.log (2 * Real.sin (r * π))
        + Real.log (2 * N * Real.sin (r * π)) / 2)) atTop (𝓝 0) := by
  have hpi := Real.pi_pos
  have hcast : Tendsto (fun N : ℕ => (N : ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
  have hinv : Tendsto (fun N : ℕ => (N : ℝ)⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero.comp hcast
  set θ := r * π
  have hθ0 : 0 < θ := by positivity
  have hθ1 : θ < π := by nlinarith
  have hsin : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi hθ0 hθ1
  -- the angle `k_N π/N` tends to `θ`
  set h : ℕ → ℝ := fun N => ((k N : ℝ) - r * N) * (π / N) with hh
  have hhb : ∀ᶠ N : ℕ in atTop, |h N| ≤ 2 * π * (N : ℝ)⁻¹ := by
    filter_upwards [hk, eventually_ge_atTop 1] with N hN h1
    have hNpos : (0:ℝ) < N := by exact_mod_cast h1
    rw [hh]
    simp only
    rw [abs_mul, abs_of_pos (by positivity : 0 < π / N)]
    calc |(k N : ℝ) - r * N| * (π / N) ≤ 2 * (π / N) := by gcongr
      _ = _ := by ring
  have hh0 : Tendsto h atTop (𝓝 0) := by
    refine squeeze_zero_norm' hhb ?_
    simpa using hinv.const_mul (2 * π)
  have hang : ∀ᶠ N : ℕ in atTop, (k N : ℝ) * π / N = θ + h N := by
    filter_upwards [eventually_ge_atTop 1] with N h1
    have hNpos : (0:ℝ) < N := by exact_mod_cast h1
    simp only [hh, θ]; field_simp; ring
  have hx : Tendsto (fun N => θ + h N) atTop (𝓝 θ) := by simpa using hh0.const_add θ
  have hs : Tendsto (fun N => Real.sin (θ + h N)) atTop (𝓝 (Real.sin θ)) :=
    (Real.continuous_sin.tendsto θ).comp hx
  have hc : Tendsto (fun N => Real.cos (θ + h N)) atTop (𝓝 (Real.cos θ)) :=
    (Real.continuous_cos.tendsto θ).comp hx
  -- the Lobachevsky function to first order
  have hL : Tendsto (fun N : ℕ => -((N : ℝ) / π) * Lob (θ + h N) - (-((N : ℝ) / π) * Lob θ
      + ((k N : ℝ) - r * N) * Real.log (2 * Real.sin θ))) atTop (𝓝 0) := by
    have hd := (hasDerivAt_iff_isLittleO_nhds_zero.mp
      (QOU.Archimedean.hasDerivAt_Lob hθ0 hθ1)).comp_tendsto hh0
    have hO : h =O[atTop] fun N : ℕ => (N : ℝ)⁻¹ := by
      refine Asymptotics.IsBigO.of_bound (2 * π) ?_
      filter_upwards [hhb] with N hN
      rwa [Real.norm_eq_abs, Real.norm_eq_abs, abs_of_nonneg (by positivity : (0:ℝ) ≤ (N : ℝ)⁻¹)]
    have h2 := (hd.trans_isBigO hO).tendsto_div_nhds_zero
    have h3 := h2.const_mul (-(1 / π))
    rw [mul_zero] at h3
    refine h3.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with N h1
    have hNpos : (0:ℝ) < N := by exact_mod_cast h1
    simp only [Function.comp, smul_eq_mul, hh]
    field_simp
    ring
  -- the logarithm
  have hG : Tendsto (fun N : ℕ => Real.log (2 * N * Real.sin (θ + h N)) / 2
      - Real.log (2 * N * Real.sin θ) / 2) atTop (𝓝 0) := by
    have h2 := (((Real.continuousAt_log hsin.ne').tendsto.comp hs).sub_const
      (Real.log (Real.sin θ))).div_const 2
    rw [sub_self, zero_div] at h2
    refine h2.congr' ?_
    filter_upwards [eventually_ge_atTop 1, hs.eventually (lt_mem_nhds hsin)] with N h1 h3
    have hNpos : (0:ℝ) < N := by exact_mod_cast h1
    simp only [Function.comp]
    rw [Real.log_mul (by positivity) h3.ne', Real.log_mul (by positivity) hsin.ne']
    ring
  -- the cotangent term and the error
  have hC : Tendsto (fun N : ℕ => (π / (12 * N)) * (Real.cos (θ + h N) / Real.sin (θ + h N)))
      atTop (𝓝 0) := by
    have h2 := (hinv.const_mul (π / 12)).mul (hc.div hs hsin.ne')
    rw [mul_zero, zero_mul] at h2
    refine h2.congr fun N => ?_
    simp only [Pi.div_apply]
    rw [div_mul_eq_div_div, div_eq_mul_inv (π / 12)]
  have hkinv : Tendsto (fun N => (k N : ℝ)⁻¹) atTop (𝓝 0) := by
    refine tendsto_inv_atTop_zero.comp ?_
    refine tendsto_atTop_mono' atTop (f₁ := fun N : ℕ => r * (N : ℝ) + -2) ?_
      (tendsto_atTop_add_const_right _ _ (hcast.const_mul_atTop h0))
    filter_upwards [hk] with N hN
    linarith [(abs_le.mp hN).1]
  have hE : Tendsto (fun N : ℕ => 1 / (144 * (k N : ℝ) ^ 2) + 7 / 12 * (π / N) ^ 2
      + (π / N) ^ 2 / (12 * Real.sin (θ + h N) ^ 2)) atTop (𝓝 0) := by
    have a1 := (hkinv.pow 2).const_mul (1 / 144)
    have a2 := ((hinv.const_mul π).pow 2).const_mul (7 / 12)
    have a3 := ((hinv.const_mul π).pow 2).div ((hs.pow 2).const_mul 12) (by positivity)
    have := (a1.add a2).add a3
    simp only [mul_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero,
      zero_div] at this
    refine this.congr fun N => ?_
    simp only [Pi.div_apply]
    rw [div_eq_mul_inv π, div_mul_eq_div_div, inv_pow, one_div, one_div, mul_inv]
  have hD : Tendsto (fun N : ℕ => Gs N (k N) - (-((N : ℝ) / π) * Lob (θ + h N)
      + Real.log (2 * N * Real.sin (θ + h N)) / 2
      + (π / (12 * N)) * (Real.cos (θ + h N) / Real.sin (θ + h N)))) atTop (𝓝 0) := by
    refine squeeze_zero_norm' ?_ hE
    have hlt : ∀ᶠ N : ℕ in atTop, (2 : ℝ) < (1 - r) * N :=
      (hcast.const_mul_atTop (by linarith : 0 < 1 - r)).eventually_gt_atTop 2
    have hgt : ∀ᶠ N : ℕ in atTop, (3 : ℝ) < r * N :=
      (hcast.const_mul_atTop h0).eventually_gt_atTop 3
    filter_upwards [hk, hlt, hgt, hang, eventually_ge_atTop 4] with N hN h2 h3 ha h4
    have hb := abs_le.mp hN
    have hk1 : 1 ≤ k N := by
      have : (1 : ℝ) ≤ k N := by linarith
      exact_mod_cast this
    have hk2 : k N < N := by
      have : (k N : ℝ) < N := by linarith
      exact_mod_cast this
    have := kashaev_log_sum_asymptotic hk1 hk2 h4
    rw [ha] at this
    rw [Real.norm_eq_abs]
    have hGs : Gs N (k N) = ∑ j ∈ Finset.Ico 1 (k N + 1), Real.log (2 * Real.sin ((j : ℝ) * π / N)) := by
      unfold Gs lg
      rw [show Finset.Icc 1 (k N) = Finset.Ico 1 (k N + 1) from rfl]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [mul_div_assoc]
    rwa [hGs]
  have := ((hD.add hL).add hG).add hC
  simp only [add_zero] at this
  refine this.congr fun N => ?_
  ring

end QOU.Knot.WhiteheadChain
