/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.BringsSurface.BringSelbergZetaFormal

set_option autoImplicit false

/-!
# The `K → ∞` step of one Selberg Euler factor

`QOU.BringSelbergZetaFormal.sum_logTerm_eulerFactor` gives, over any ring with divided powers,
the `m`-th log coefficient of the `K`-truncated Euler factor `∏_{k<K} (1 − x q^k)` as
`[K]_{q^m} · logTerm m x`, with the q-integer `[K]_{q^m} = Σ_{k<K} q^{mk}`. Letting `K → ∞` at a
real point `0 ≤ q < 1` (on Bring's surface `q = N(γ)^{−1} = e^{−ℓ(γ)}`) is a geometric series:
`[K]_{q^m} → 1/(1 − q^m)`. That is the only analytic content of one Euler factor's log.

Archimedean step: T2 `hasSum_geometric_of_lt_one` (the q-integer tower `[K]_{q^m}` summed at a
point with rate `q^m`).

Not here: the product over all geodesics (needs a growth bound on the number of geodesics of
length `≤ L`), and the continuation in `s` (T1, Barnes Γ₂; owned by the adelic-continuation
work in `QOU/Transcendental/Zeta/`).
-/

namespace QOU.Transcendental.BringSelbergEulerLimit

open QOU.Core.QGammaTower Filter Topology

/-- **(T2)** For `0 ≤ q < 1` and `m ≥ 1`, the q-integers `[K]_{q^m}` converge to
`1/(1 − q^m)` as `K → ∞`. -/
theorem qInt_tendsto (q : ℝ) (h0 : 0 ≤ q) (h1 : q < 1) (m : ℕ) (hm : 1 ≤ m) :
    Tendsto (fun K : ℕ => qInt (q ^ m) K) atTop (𝓝 (1 - q ^ m)⁻¹) := by
  have hqm0 : 0 ≤ q ^ m := pow_nonneg h0 m
  have hqm1 : q ^ m < 1 := pow_lt_one₀ h0 h1 (by omega)
  have := (hasSum_geometric_of_lt_one hqm0 hqm1).tendsto_sum_nat
  simpa [qInt] using this

end QOU.Transcendental.BringSelbergEulerLimit
