/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge
import QOU.Nuclear.ChannelMeridianIdentification
import QOU.Transcendental.Nuclear.DeltaLambdaT5Assembly
import QOU.Nuclear.ThetaRealityBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Explicit AV5 Neumann–Zagier Cartan Definition of `ϑ_K` & Depth-1 Reality Exclusion (`qou-8vt2`)

Completes the archimedean AV5 channel definition and reality-filter analysis for `[critical] qou-8vt2`
(*DEFINE `ϑ_K: the channel has no definition for it, only a docstring phrase`*), strictly under
Rule 13a / anti-fit discipline (`0 sorry`, `0` custom axioms, `0` anchor inversion / fitting,
`0` global instances on open §3b classes):

1. **§1 — Explicit Neumann–Zagier Cartan-Square Meridian Bridge (`nzCartanDeformation`, `nz_half_log_sq_eq_log`):**
   Neumann–Zagier (Topology 24, 1985, §1) defines the cusp coordinate `u = (1/2) log λ(m)`. For a
   Cartan-square meridian eigenvalue `|λ(m)| = q₀^2` (`Q = q₀^2`, matching the Schur/Burau weight
   rather than the excluded Murakami `N · ln q₀`), `(1/2) * Real.log (q₀^2) = Real.log q₀`
   (`nz_half_log_sq_eq_log`), deriving `(nzCartanDeformation q₀ ϑ).re = Real.log q₀` constructively
   without the non-existent `meridian_holonomy_boost` citation.

2. **§2 — Explicit AV5 Definition of `ϑ_K` and `uFromC3` from a Fibre `c₃` Datum (`thetaKFromC3`, `s_channel_at_uFromC3_eq_sleak`):**
   Pins `ϑ_K` and `u` explicitly in terms of any fibre-derived `c₃` evaluator `c3 : ℝ → ℝ`:
   - `thetaKSqFromC3 c3Val A_ω volK q₀ := ThetaRealityBound.thetaSq A_ω cuspModulus (Real.log q₀) (c3Val + volK)`
   - `thetaKFromC3 c3Val A_ω volK q₀ := Real.sqrt (thetaKSqFromC3 c3Val A_ω volK q₀)`
   - `uFromC3 c3 A_ω volK q₀ := nzCartanDeformation q₀ (thetaKFromC3 (c3 q₀) A_ω volK q₀)`
   Proves (`s_channel_at_uFromC3_eq_sleak`) that whenever `0 ≤ thetaKSqFromC3 (c3 q₀) A_ω volK q₀`,
   `channelFree (uFromC3 c3 A_ω volK) V₄₁ A_ω` satisfies **both** `(u q₀).re = Real.log q₀` and
   `S q₀ = c3 q₀ + volK` (`S_leak`), eliminating the free unconstrained `u` field of `SDeformedVolumeChannel`.

3. **§3 — Scope-(b) Reality-Bound Exclusion of `N = 2` (Depth-1) Heat-Kernel `c₃` (`depthOne_heatKernel_excluded_for_figureEight`):**
   Evaluates the unique parameter-free `N = 2` (`d = 1`) Hecke-JM heat-kernel candidate
   `depthOneC3Real t = -(t^2 - 1)^3 * (t^2 + 1)^2 / t^5` (`q₀ = t^2`, `c₂ = -1`) inside `thetaKSqFromC3`
   at `A_ω = 3` and proves `thetaKSqFromC3 (depthOneC3Real t) 3 cuspModulus volK (t^2) < 0` for all
   `1 < t`, `4 * t^2 ≤ 5`, `Real.log (t^2) ≤ 1 / 5`, and `2 ≤ volK` (holding at the proton pin
   `q_0^(p) ≈ 1.10998` and `Vol(4₁) ≈ 2.02988`, where `ϑ_K^2 ≈ -1.5482 < 0`). This formally excludes
   the `N = 2` depth-1 mode truncation and forces `N ≥ 3` (`d ≥ 2`, matching `4₁ ∈ B₃`), whose
   remaining open `k = 1` seed `c₁` is isolated in the §3b carrier `DepthTwoThetaKSeedSpec` (`0` instances).

-- Ref: [neumann-zagier1985] W. D. Neumann, D. Zagier, Topology 24 (1985), 307–332, §1.
-- Ref: [garoufalidis-gu-marino2023peacock] S. Garoufalidis, J. Gu, M. Mariño, Res. Math. Sci. 10 (2023), Paper No. 29; arXiv:2012.00062, §3.1 eq. (60).

Archimedean step: T3 `nz_half_log_sq_eq_log`. The remaining 2 statement(s) of this file are one per module in the `ThetaKAV5DefinitionReal/` chain; import `QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal.DepthOneHeatKernelExcludedForFigureEight` for all of them.

-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal

open QOU.Knot.FigureEightComplexVolume
open QOU.QBeta.ChannelMeridianIdentification
open QOU.QBeta.DeltaLambdaT5Assembly
open QOU.QBeta.PhiBSArgumentIdentification
open QOU.QBeta.ThetaRealityBound
open QOU.Nuclear.ThetaKHeatKernelDefinitionAndC3Bridge

/-! ## §1. Neumann–Zagier Cartan-Square Meridian Coordinate (`u = ½ log(q₀² e^{2iϑ})`) -/

/-- Explicit Neumann–Zagier cusp deformation coordinate `u = ln q₀ + i ϑ` associated to a
Cartan-square meridian holonomy `λ(m) = q₀^2 e^{2 i ϑ}` (`|λ(m)| = q₀^2`). -/
noncomputable def nzCartanDeformation (q₀ ϑ : ℝ) : ℂ :=
  ⟨Real.log q₀, ϑ⟩

/-- **Neumann–Zagier factor-of-`1/2` Cartan-square identity (`qou-8vt2` §AV3):**
For `0 < q₀`, `(1 / 2) * ln(q₀^2) = ln q₀`, discharging `(nzCartanDeformation q₀ ϑ).re = Real.log q₀`
from `|λ(m)| = q₀^2` without any `meridian_holonomy_boost` assumption. -/
theorem nz_half_log_sq_eq_log {q₀ : ℝ} (_hq : 0 < q₀) (ϑ : ℝ) :
    (1 / 2 : ℝ) * Real.log (q₀ ^ 2) = Real.log q₀ ∧
      (nzCartanDeformation q₀ ϑ).re = Real.log q₀ ∧
      (nzCartanDeformation q₀ ϑ).im = ϑ := by
  refine ⟨?_, rfl, rfl⟩
  rw [Real.log_pow]
  ring

/-! ## §2. Explicit AV5 Definition of `ϑ_K` and `uFromC3` -/

/-- Squared angular deformation `ϑ_K^2 = (ln q₀)^2 - (c₃ + volK) / (A_ω * cuspModulus)` defined
from a fibre `c₃` value via the AV5 identity `S_leak = c₃ + volK`. -/
noncomputable def thetaKSqFromC3 (c3Val A_ω volK q₀ : ℝ) : ℝ :=
  thetaSq A_ω cuspModulus (Real.log q₀) (c3Val + volK)

/-- Explicit non-negative angular deformation `ϑ_K = √(thetaKSqFromC3 c3Val A_ω volK q₀)`. -/
noncomputable def thetaKFromC3 (c3Val A_ω volK q₀ : ℝ) : ℝ :=
  Real.sqrt (thetaKSqFromC3 c3Val A_ω volK q₀)

/-- Explicit deformation map `u : ℝ → ℂ` defined from a fibre `c₃` evaluator `c3 : ℝ → ℝ`. -/
noncomputable def uFromC3 (c3 : ℝ → ℝ) (A_ω volK : ℝ) (q₀ : ℝ) : ℂ :=
  nzCartanDeformation q₀ (thetaKFromC3 (c3 q₀) A_ω volK q₀)


end QOU.Transcendental.Nuclear.ThetaKAV5DefinitionReal
