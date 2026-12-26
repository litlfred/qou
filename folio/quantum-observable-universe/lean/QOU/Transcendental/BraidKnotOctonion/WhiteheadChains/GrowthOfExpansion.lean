import QOU.Transcendental.BraidKnotOctonion.WhiteheadChains.NormLead

/-!
# Whitehead chains: `growth_of_expansion`

One step of the expansion of the coloured Jones polynomials of the Whitehead chains. The overview is
in `WhiteheadChains.lean`.

Archimedean step: T3 growth_of_expansion
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- A sequence `J_i ~ E N_i^α exp((Vol + i CS) N_i/(2π))` with `E ≠ 0` has growth rate `Vol`. -/
theorem growth_of_expansion {ι : Type*} {l : Filter ι} {N : ι → ℕ} (hN : Tendsto N l atTop)
    {J : ι → ℂ} {E : ℂ} (hE : E ≠ 0) (α : ℝ) (a : ℤ) (c d : ℕ)
    (h : Tendsto (fun i => J i / ((((N i : ℝ) ^ α : ℝ) : ℂ) * lead (N i) a c d)) l (𝓝 E)) :
    Tendsto (fun i => 2 * π / N i * Real.log ‖J i‖) l (𝓝 (chainVol c d)) := by
  have hcast : Tendsto (fun i => (N i : ℝ)) l atTop := tendsto_natCast_atTop_atTop.comp hN
  have hinv : Tendsto (fun i => (N i : ℝ)⁻¹) l (𝓝 0) := tendsto_inv_atTop_zero.comp hcast
  have h1 := ((Real.continuousAt_log (norm_ne_zero_iff.mpr hE)).tendsto).comp h.norm
  have h2 : Tendsto (fun i => Real.log (N i) * (N i : ℝ)⁻¹) l (𝓝 0) := by
    have := (Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero).comp hcast
    exact this.congr fun i => by simp [div_eq_mul_inv]
  have h3 := (((hinv.mul h1).add (h2.const_mul α)).const_mul (2 * π)).add_const (chainVol c d)
  simp only [zero_mul, mul_zero, add_zero, zero_add] at h3
  refine h3.congr' ?_
  filter_upwards [hN.eventually_ge_atTop 1,
    h.eventually (isOpen_ne.mem_nhds hE)] with i hi hne
  have hNpos : (0:ℝ) < N i := by exact_mod_cast hi
  have hJ : J i ≠ 0 := by
    rintro h0; exact hne (by rw [h0, zero_div])
  have hNa : 0 < (N i : ℝ) ^ α := Real.rpow_pos_of_pos hNpos α
  simp only [Function.comp]
  rw [norm_div, norm_mul, norm_lead, Complex.norm_real, Real.norm_of_nonneg hNa.le,
    Real.log_div (norm_ne_zero_iff.mpr hJ) (by positivity),
    Real.log_mul hNa.ne' (Real.exp_pos _).ne', Real.log_exp, Real.log_rpow hNpos]
  field_simp
  ring

end QOU.Knot.WhiteheadChain
