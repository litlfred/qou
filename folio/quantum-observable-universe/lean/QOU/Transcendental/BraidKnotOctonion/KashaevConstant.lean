import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoKashaevConstant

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

The earlier steps of this file are a chain of modules under `KashaevConstant/`, one
archimedean step each (issue #12834).

Archimedean step: T2 tendsto_log_kashaev_constant
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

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
