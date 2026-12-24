/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.QuantumObservableUniverses.TowerGapEquation

/-!
# `TowerGapEquation`, archimedean step: `iterate_tendsto`

Split from `QOU.QuantumObservableUniverses.TowerGapEquation` so that the self-energy map and its
bounds stay algebraic outside the transcendental boundary and the one limit statement sits here
(`qou-lean-rules` §7e). The overview is in `QOU/QuantumObservableUniverses/TowerGapEquation.lean`.

Archimedean step: T2 iterate_tendsto
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverses.TowerGapEquation

variable {V : Type*} {ch : V → Finset V} {p Δ : V → V → ℝ} {D : ℝ}

/-- **Truncations converge.** Starting anywhere in the box (for instance the tower cut at depth
`k` with zero boundary), the `k`-th iterate is within `((D − 1)⁻²)^k` of the fixed point, so the
cut depth does not survive the limit. -/
theorem iterate_tendsto (h : Admissible ch p Δ D) (hD : 2 < D) {s s₀ : V → ℝ}
    (hs : InBox s) (hfix : selfEnergy ch p Δ s = s) (hs₀ : InBox s₀) (μ : V) :
    Filter.Tendsto (fun k => (selfEnergy ch p Δ)^[k] s₀ μ) Filter.atTop (nhds (s μ)) := by
  have hc0 : 0 ≤ ((D - 1) ^ 2)⁻¹ := by positivity
  have hc1 : ((D - 1) ^ 2)⁻¹ < 1 := by
    apply inv_lt_one_of_one_lt₀; nlinarith
  have hlim := tendsto_pow_atTop_nhds_zero_of_lt_one hc0 hc1
  rw [tendsto_iff_dist_tendsto_zero]
  refine squeeze_zero (fun k => dist_nonneg) (fun k => ?_) hlim
  rw [Real.dist_eq]
  exact iterate_dist_le h hD.le hs hfix hs₀ k μ

end QOU.QuantumObservableUniverses.TowerGapEquation
