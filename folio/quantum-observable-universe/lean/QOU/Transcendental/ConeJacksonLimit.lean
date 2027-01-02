/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.ConeJacksonVolume
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# QOU.Transcendental.ConeJacksonLimit — the limit in `rem:hbar-square-cone-jackson`

Archimedean step: T2 tendsto_cone_limit

The algebraic statements of the remark are in `QOU.MassTheory.ConeJacksonVolume`, over a
commutative ring: the finite cone identity `cone_double_telescope`, the Jackson eigenvalue
`jacksonDiff_monomial`, `ħ_q (1 + c_q) = 1`, the cat map and the ceiling `ħ_q [m]_p < 1`.
This module holds the one limit. Over `ℝ`, with `0 ≤ p < 1` and `F` continuous at `0` with
`F 0 = 0`:

* `[m]_p → 1/ħ_q`, and
* the sums of `θ_p² F = Δ_p² F / ħ_q²` over the squares `[0,N)²` of the cone tend to
  `F 1 / ħ_q²`.

No measured value. That the Bloch–Wigner volume function is such an `F`, with `F 1 = Vol(4₁)`, is
`ConeJacksonLimit/FigureEightConeSum.lean`.
-/

namespace QOU.MassTheory.ConeJacksonLimit

open Finset Filter Topology QOU.MassTheory.ConeJacksonVolume
open QOU.Mass.QHookDimensionBalanced (qIntPoly)

/-- **The cone limit.** -/
theorem tendsto_cone_limit {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (F : ℝ → ℝ)
    (hc : ContinuousAt F 0) (h0 : F 0 = 0) :
    Tendsto (qIntPoly p) atTop (𝓝 (1 - p)⁻¹) ∧
    Tendsto (fun N : ℕ => (∑ a ∈ range N, ∑ b ∈ range N,
        jacksonDiff p (jacksonDiff p F) (p ^ (a + b))) / (1 - p) ^ 2) atTop
      (𝓝 (F 1 / (1 - p) ^ 2)) := by
  refine ⟨(hasSum_geometric_of_lt_one hp0 hp1).tendsto_sum_nat, ?_⟩
  have hF : Tendsto (fun N : ℕ => F (p ^ N)) atTop (𝓝 0) := by
    have := hc.tendsto.comp (tendsto_pow_atTop_nhds_zero_of_lt_one hp0 hp1)
    rwa [h0] at this
  have h2 : Tendsto (fun N : ℕ => F (p ^ (2 * N))) atTop (𝓝 0) :=
    hF.comp (tendsto_atTop_mono (f := id) (g := fun n : ℕ => 2 * n)
      (fun n => by simp only [id]; omega) tendsto_id)
  have hlim := (tendsto_const_nhds (x := F 1)).sub (hF.const_smul (2 : ℕ)) |>.add h2
  simp only [smul_zero, sub_zero, add_zero] at hlim
  refine (hlim.div_const _).congr (fun N => ?_)
  rw [cone_double_telescope]

end QOU.MassTheory.ConeJacksonLimit
