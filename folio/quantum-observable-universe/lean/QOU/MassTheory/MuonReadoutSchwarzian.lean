/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# QOU.MassTheory.MuonReadoutSchwarzian — the readout's first correction depends on the chart only through its Schwarzian

Companion to `QOU.MassTheory.MuonQuantumVolume` and to the audit
`docs/audits/2026-12-14-muon-readout-chart-search.md` (probe
`computations/probes/muon_readout_chart_search/`). No measured value appears.

A partition-function phase `Θ` with leading term `V/t` has, in the variable `t`,
`t·Θ = V + e₀·t + f₁·t² + O(t³)`. In another chart `u`, with
`t = u·(1 + β·u + γ·u² + ρ·u³)`, the same object reads
`u·Θ = V + (e₀ − V·β)·u + (f₁ + V·(β² − γ))·u² + O(u³)`
(`chart_expansion`). Its derivative readout `−dΘ/du` is therefore `V/u² − e₁ + O(u)` with
`e₁ = f₁ + V·(β² − γ)`. Writing `S = 6·(γ − β²)` for the Schwarzian derivative of `t(u)` at `0`,
`6·e₁ = 6·f₁ − V·S` (`six_mul_firstCorrection`).

* Every Möbius chart in `q = eᵗ` (for instance `ħ_q = 1 − q⁻¹`, `q − 1`) has `S = ½`
  (`schwarzian_mobius_q`, stated without fractions as `12·S = 6`).
* For shifted tetrahedron products, `f₁` is proportional to a mixture of `B₂(s) = s² − s + ⅙`.
  Written without fractions, `b(s) = 6s² − 6s + 1`. Simpson weights `1, 4, 1` on `0, ½, 1`
  (`simpson_bernoulliTwo`) and the two Gauss–Legendre nodes (`gaussLegendre_bernoulliTwo`)
  make the mixture vanish. On `[0, 1]`, `b(s) ≤ 1` (`bernoulliTwo_le_one`), so no positive
  mixture of shifts in `[0, 1]` exceeds `B₂(0) = ⅙`.

All statements hold in any commutative ring (the last in any ordered commutative ring).
-/

namespace QOU.MassTheory.MuonReadoutSchwarzian

variable {R : Type*} [CommRing R]

/-- The Schwarzian derivative at `0` of `t(u) = u + β·u² + γ·u³ + …`, namely `6·(γ − β²)`. -/
def schwarzian (β γ : R) : R := 6 * (γ - β ^ 2)

/-- The coefficient `e₁` of `u` in `Θ` written in the chart `u`. -/
def firstCorrection (V f₁ β γ : R) : R := f₁ + V * (β ^ 2 - γ)

/-- **Chart expansion.** With `t = u·k`, `k = 1 + β·u + γ·u² + ρ·u³`, the truncation
`V + (e₀ − V·β)·u + e₁·u²` of `u·Θ`, multiplied by `k = t/u`, agrees with
`t·Θ = V + e₀·t + f₁·t²` up to a multiple of `u³`, whose cofactor is written out. -/
theorem chart_expansion (V e₀ f₁ β γ ρ u : R) :
    (1 + β * u + γ * u ^ 2 + ρ * u ^ 3) *
        (V + (e₀ - V * β) * u + firstCorrection V f₁ β γ * u ^ 2) =
      V + e₀ * (u * (1 + β * u + γ * u ^ 2 + ρ * u ^ 3)) +
        f₁ * (u * (1 + β * u + γ * u ^ 2 + ρ * u ^ 3)) ^ 2 +
        u ^ 3 * (V * β ^ 3 - 2 * V * β * γ + V * ρ - β * f₁
          + u * (V * β ^ 2 * γ - V * β * ρ - V * γ ^ 2 - β ^ 2 * f₁ - f₁ * γ)
          + u ^ 2 * (V * β ^ 2 * ρ - V * γ * ρ - 2 * β * f₁ * γ - f₁ * ρ)
          + u ^ 3 * (-2 * β * f₁ * ρ - f₁ * γ ^ 2)
          + u ^ 4 * (-2 * f₁ * γ * ρ)
          + u ^ 5 * (-f₁ * ρ ^ 2)) := by
  unfold firstCorrection
  ring

/-- **Schwarzian formula.** `6·e₁ = 6·f₁ − V·S`: the chart enters the first correction only
through its Schwarzian. -/
theorem six_mul_firstCorrection (V f₁ β γ : R) :
    6 * firstCorrection V f₁ β γ = 6 * f₁ - V * schwarzian β γ := by
  unfold firstCorrection schwarzian
  ring

/-- **Möbius charts in `q`.** For `u = (q − 1)/(1 + c·(q − 1))`, `t = log q` has
`β = c − ½`, `γ = c² − c + ⅓`. Stated without fractions: `2β = 2c − 1`, `3γ = 3c² − 3c + 1`.
Then `12·S = 6`, whatever `c` (`c = 1` is `ħ_q = 1 − q⁻¹`, `c = 0` is `q − 1`). -/
theorem schwarzian_mobius_q (β γ c : R) (hβ : 2 * β = 2 * c - 1)
    (hγ : 3 * γ = 3 * c ^ 2 - 3 * c + 1) : 12 * schwarzian β γ = 6 := by
  unfold schwarzian
  linear_combination 24 * hγ - 18 * (2 * β + 2 * c - 1) * hβ

/-- `6·B₂(s) = 6s² − 6s + 1`. -/
def bernoulliTwo (s : R) : R := 6 * s ^ 2 - 6 * s + 1

/-- **Simpson weights** `1, 4, 1` on the shifts `0, ½, 1` annihilate `B₂`. -/
theorem simpson_bernoulliTwo (s : R) (hs : 2 * s = 1) :
    bernoulliTwo (0 : R) + 4 * bernoulliTwo s + bernoulliTwo (1 : R) = 0 := by
  unfold bernoulliTwo
  linear_combination 6 * (2 * s - 1) * hs

/-- **Two-point Gauss–Legendre nodes** `s = ½ ± √3/6`, i.e. `3·(2s − 1)² = 1`, are zeros of `B₂`. -/
theorem gaussLegendre_bernoulliTwo (s : R) (hs : 3 * (2 * s - 1) ^ 2 = 1) :
    2 * bernoulliTwo s = 0 := by
  unfold bernoulliTwo
  linear_combination hs

/-- On `[0, 1]`, `6·B₂(s) ≤ 1`, i.e. `B₂(s) ≤ B₂(0)`. -/
theorem bernoulliTwo_le_one {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S]
    (s : S) (h0 : 0 ≤ s) (h1 : s ≤ 1) : bernoulliTwo s ≤ 1 := by
  unfold bernoulliTwo
  nlinarith [mul_nonneg h0 (sub_nonneg.mpr h1)]

end QOU.MassTheory.MuonReadoutSchwarzian
