import HeckeTemperleyLieb.HeckeMarkov3

/-!
# M_tower front F2 — two-slot factorisation of the `H_3(q)` Markov trace

Probe-side Lean for `computations/probes/mtower/f2_cumulant_h3_probe.py`
(epic `qou-mtwr`). Not a content block.

For the weighted-character trace `markovTrace3 w₀ w₁ w₂` on `H_3(q)` and slot
elements `X₀ = a·1 + b·σ₀ ∈ H_2` and `X₁ = c·1 + d·σ₁`:

* `markovTrace3_two_slot_cov` (any weights): the two-slot covariance is
  `b·d·cov`, with `cov = tr(σ₀σ₁) − tr(σ₀)·tr(σ₁)`;
* `markovWeights_two_slot_factor` (canonical Ocneanu weights, free `z`):
  `tr(X₀X₁) = tr(X₀)·tr(X₁)` and `tr(X₁) = c + d·z`.

Every function of a slot operator `αᵢσᵢ + βᵢ` reduces to `aᵢ + bᵢσᵢ` by the
Hecke quadratic relation, so under the Markov trace the connected two-slot
cumulant `ln tr(F₀F₁) − ln tr F₀ − ln tr F₁` of the tower q-Pochhammer is zero.
The factorisation is the recursive Markov property `tr(x·σ₁) = z·tr(x)`,
`x ∈ H_2`, already proved here as `markovWeights_markov_σ1` and
`markovWeights_markov_σ0σ1`. This file adds linearity in the slot coefficients.

References: Jones (1987) `[jones1987]`, Ocneanu (HOMFLY 1985) `[homfly1985]`.
-/

namespace QOU.SchurWeyl.MTowerF2

open Hecke

variable {R : Type*} [CommRing R] (q qi : R)

local notation3 "t₀" => σ R q qi 2 0
local notation3 "t₁" => σ R q qi 2 1

/-- `markovTrace3` is additive. -/
theorem markovTrace3_add (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) (w₀ w₁ w₂ : R) (x y : Hecke R q qi 2) :
    markovTrace3 q qi hq h2 w₀ w₁ w₂ (x + y)
      = markovTrace3 q qi hq h2 w₀ w₁ w₂ x + markovTrace3 q qi hq h2 w₀ w₁ w₂ y := by
  simp only [markovTrace3, map_add]
  ring

/-- `markovTrace3` is `R`-homogeneous. -/
theorem markovTrace3_smul (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) (w₀ w₁ w₂ c : R) (x : Hecke R q qi 2) :
    markovTrace3 q qi hq h2 w₀ w₁ w₂ (c • x) = c * markovTrace3 q qi hq h2 w₀ w₁ w₂ x := by
  simp only [markovTrace3, map_smul, smul_eq_mul]
  ring

/-- Expanding the slot product `(a + bσ₀)(c + dσ₁)` under the trace. -/
theorem markovTrace3_two_slot_expand (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) (w₀ w₁ w₂ a b c d : R) :
    markovTrace3 q qi hq h2 w₀ w₁ w₂ ((a • (1 : Hecke R q qi 2) + b • t₀) * (c • 1 + d • t₁))
      = a * c * markovTrace3 q qi hq h2 w₀ w₁ w₂ 1 + a * d * markovTrace3 q qi hq h2 w₀ w₁ w₂ t₁
        + b * c * markovTrace3 q qi hq h2 w₀ w₁ w₂ t₀
        + b * d * markovTrace3 q qi hq h2 w₀ w₁ w₂ (t₀ * t₁) := by
  have e : (a • (1 : Hecke R q qi 2) + b • t₀) * (c • 1 + d • t₁)
      = (a * c) • (1 : Hecke R q qi 2) + (a * d) • t₁ + (b * c) • t₀
        + (b * d) • (t₀ * t₁) := by
    simp only [add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one]
    abel
  rw [e]
  simp only [markovTrace3_add, markovTrace3_smul]

/-- **Two-slot covariance, any weights.** For `X₀ = a + bσ₀` and `X₁ = c + dσ₁`,
`tr(X₀X₁) − tr(X₀)tr(X₁) = b·d·(tr(σ₀σ₁) − tr(σ₀)tr(σ₁))` when `tr 1 = 1`. -/
theorem markovTrace3_two_slot_cov (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) (w₀ w₁ w₂ a b c d : R)
    (hnorm : markovTrace3 q qi hq h2 w₀ w₁ w₂ 1 = 1) :
    markovTrace3 q qi hq h2 w₀ w₁ w₂ ((a • (1 : Hecke R q qi 2) + b • t₀) * (c • 1 + d • t₁))
      - markovTrace3 q qi hq h2 w₀ w₁ w₂ (a • (1 : Hecke R q qi 2) + b • t₀)
        * markovTrace3 q qi hq h2 w₀ w₁ w₂ (c • (1 : Hecke R q qi 2) + d • t₁)
      = b * d * (markovTrace3 q qi hq h2 w₀ w₁ w₂ (t₀ * t₁)
          - markovTrace3 q qi hq h2 w₀ w₁ w₂ t₀ * markovTrace3 q qi hq h2 w₀ w₁ w₂ t₁) := by
  rw [markovTrace3_two_slot_expand]
  simp only [markovTrace3_add, markovTrace3_smul, hnorm]
  ring

/-- **Two-slot factorisation under the Ocneanu (Markov) trace.** For the
canonical weights and any Markov parameter `z`,
`tr((a + bσ₀)(c + dσ₁)) = tr(a + bσ₀) · (c + d·z)`. -/
theorem markovWeights_two_slot_factor (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (z a b c d : R) :
    markovTrace3 q qi hq h2 (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
        ((a • (1 : Hecke R q qi 2) + b • t₀) * (c • 1 + d • t₁))
      = markovTrace3 q qi hq h2 (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
          (a • (1 : Hecke R q qi 2) + b • t₀) * (c + d * z) := by
  rw [markovTrace3_two_slot_expand]
  simp only [markovTrace3_add, markovTrace3_smul]
  rw [markovWeights_markov_σ0σ1 q qi hq h2 h3, markovWeights_markov_σ1 q qi hq h2 h3,
    markovWeights_one q qi hq h2 h3, markovWeights_σ0 q qi hq h2 h3]
  ring

/-- The second slot's trace is `c + d·z`, so the factorisation above is
`tr(X₀X₁) = tr(X₀)·tr(X₁)`: the connected two-slot covariance vanishes. -/
theorem markovWeights_slot1 (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (z c d : R) :
    markovTrace3 q qi hq h2 (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)
        (c • (1 : Hecke R q qi 2) + d • t₁) = c + d * z := by
  simp only [markovTrace3_add, markovTrace3_smul]
  rw [markovWeights_markov_σ1 q qi hq h2 h3, markovWeights_one q qi hq h2 h3]
  ring

end QOU.SchurWeyl.MTowerF2
