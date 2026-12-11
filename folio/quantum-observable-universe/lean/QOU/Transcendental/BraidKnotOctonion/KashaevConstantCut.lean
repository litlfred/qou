import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.Vol41MemConstantCut

/-!
# The 4₁ constant as an explicit per-level cut

`KashaevConstant` proves `⟨4₁⟩_N ∼ 3^{−1/4} N^{3/2} e^{N·Vol/2π}` as a limit. This file states the
same at every level `N ≥ 100`, for every window `W` with `12(W+1) ≤ N`, with an explicit
relative error `U(N, W)` built only from closed forms in `N` and `W`
(`kashaev_mem_model_cut`). No `eventually`: every threshold is a number.

* `log_kashaev_constant_cut`, `vol41_mem_constant_cut`: the log-scale and volume-scale cuts, with
  centre `ζ_N → −¼·log 3` (`tendsto_cutCentre`), valid whenever `U(N, W) < 1`.

**How sharp, numerically** (probes `computations/probes/kashaev_level_cut/constant_cut_table.py`,
`constant_cut_uscan.py`; not part of any proof). With the best `W`, `U < 1` only from about
`N = 10⁷` (`U ≈ 0.70`), `U ≈ 0.08` at `N = 10⁹`. Below that the lower half of the cut is vacuous and
the `O(1)` band of `KashaevSharpBand` is the better cut. The bottleneck is the cubic Taylor term
`16π²W³/(3N²)` of the window bound against the tails' need for `W² ≳ N log N`; removing it means
putting the cubic term into the model (the `1/N` correction), not tuning constants.

Archimedean step: T2 tendsto_cutCentre

The earlier statements of this file are a chain of modules under
`KashaevConstantCut/`, one archimedean statement each (`qou-lean-rules` §7e).
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology

/-- The centre tends to `−¼·log 3`, so the cut closes on the constant. -/
theorem tendsto_cutCentre : Tendsto cutCentre atTop (𝓝 (-(Real.log 3 / 4))) := by
  have hpi := Real.pi_pos
  have h3 : 0 < π * Real.sqrt 3 := by positivity
  have hl := ((Real.continuousAt_log (by positivity : π / (π * Real.sqrt 3) ≠ 0)).tendsto).comp
    ((tendsto_const_nhds (x := π)).div tendsto_N_mul_gaussCoeff h3.ne')
  have h := (tendsto_bandCentre_sub_log.add tendsto_tilt_sq_div_gaussCoeff).add (hl.div_const 2)
  have hv : (0 : ℝ) + 0 + Real.log (π / (π * Real.sqrt 3)) / 2 = -(Real.log 3 / 4) := by
    rw [show π / (π * Real.sqrt 3) = (Real.sqrt 3)⁻¹ by field_simp, Real.log_inv,
      Real.log_sqrt (by norm_num)]
    ring
  rw [hv] at h
  exact h

end QOU.Knot.FigureEightVolume
