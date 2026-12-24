import HeckeTemperleyLieb.TemperleyLiebAlgebra
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# M_tower front F3b, dual (a) — the gluing operator `e = q − σ` is the Jones projection

Probe-side Lean for `computations/probes/mtower/f3b_slot_sum_variants_probe.py`, ITEM 2 and
ITEM 3(a) (epic `qou-mtwr`; owner ruling 2026-11-30 "Record (a),(b) as lemmas"). Not a
content block. The form `e = q − σ` comes from an external proposal (owner-pasted analysis,
2026-11-30), not from the corpus; this file checks it against corpus structures.

Three finite facts, all proved, no `sorry`, no axiom:

* `glue_sq` (Hecke side): in any `R`-algebra (`R` a commutative ring, `q` a unit), if `σ² = h σ + 1` with `h = q − q⁻¹`, then
  `e = q − σ` satisfies `e² = [2] e`, `[2] = q + q⁻¹`.
* `convD_tl_value`, `convD_spectral_mean` (the averaging inside `R_k`): at convention D,
  `z = q³/(q² + 1)`, the trace of `P₋ = (q − σ)/[2]` is `(q − z)/[2] = 1/[2]²` — the
  Temperley–Lieb (Jones) value — and `z = q·[3]/[2]² − q⁻¹·1/[2]²` is the spectral mean of `σ`
  over its eigenvalues `q, −q⁻¹`, weighted by `τ(P₊) = [3]/[2]²`, `τ(P₋) = 1/[2]²`.
* `jones_TL3_*`, `jones_TL4_*` (TL side): for every basis word `x` of `TL_k` (`k = 2, 3`),
  `e_k x e_k = δ · E(x) · e_k`, with `E` the Markov conditional expectation
  `E(u e_{k-1} v) = δ⁻¹ u v`. This is the Jones basic-construction identity, the TL form of
  the probe's `P x P = E(x) P` (exact modulo the trace radical, `max|τ(D T_v)| ≤ 7e-72`).

What is NOT proved here: that the Ocneanu trace on `H_n(q)` at convention D factors through
`TL_n` (the probe checks it numerically: trace-form rank 5/6 on `H_3`, 14/24 on `H_4`).
-/

namespace QOU.MTowerF3b

open QOU.MathlibExt.TemperleyLieb

/-! ## Hecke side: `e = q − σ` -/

/-- **`e = q − σ` is `[2]` times an idempotent.** Any `R`-algebra over a commutative ring, any
unit `q` and any `σ` with the symmetric Hecke quadratic `σ² = (q − q⁻¹)σ + 1`. -/
theorem glue_sq {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (q : Rˣ)
    (σ : A) (hσ : σ * σ = ((q : R) - ↑q⁻¹) • σ + 1) :
    (((q : R) • (1 : A)) - σ) * (((q : R) • (1 : A)) - σ) =
      ((q : R) + ↑q⁻¹) • (((q : R) • (1 : A)) - σ) := by
  have h1 : ((q : R) • (1 : A)) * ((q : R) • (1 : A)) = ((q : R) * q) • (1 : A) := by
    rw [smul_mul_smul_comm, one_mul]
  have h2 : ((q : R) • (1 : A)) * σ = (q : R) • σ := by rw [smul_mul_assoc, one_mul]
  have h3 : σ * ((q : R) • (1 : A)) = (q : R) • σ := by rw [mul_smul_comm, mul_one]
  rw [sub_mul, mul_sub, mul_sub, h1, h2, h3, hσ]
  have : ((q : R) * q) • (1 : A) - (q : R) • σ - ((q : R) • σ - (((q : R) - ↑q⁻¹) • σ + 1))
      = ((q : R) * q + 1) • (1 : A) - ((q : R) + ↑q⁻¹) • σ := by module
  rw [this, smul_sub, smul_smul]
  congr 1
  rw [add_mul, q.inv_mul]

/-! ## The averaging inside `R_k`: convention D is the Temperley–Lieb value

Over a commutative ring with `q` and `q² + 1` units; then `[2] = q + q⁻¹ = (q² + 1) q⁻¹` is a unit
too. Inverses are `Ring.inverse` (over a field: `q ≠ 0`, `q² + 1 ≠ 0`). -/

theorem two_isUnit {R : Type*} [CommRing R] (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    IsUnit ((q : R) + ↑q⁻¹) := by
  have : (q : R) + ↑q⁻¹ = ((q : R) ^ 2 + 1) * ↑q⁻¹ := by
    have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
    linear_combination (-(q : R)) * hq
  rw [this]; exact h2.mul q⁻¹.isUnit

/-- `τ(P₋) = (q − z)/[2] = 1/[2]²` at convention D `z = q³/(q² + 1)`. -/
theorem convD_tl_value {R : Type*} [CommRing R] (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    ((q : R) - (q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)) * Ring.inverse ((q : R) + ↑q⁻¹) =
      Ring.inverse ((q : R) + ↑q⁻¹) ^ 2 := by
  have e := Ring.mul_inverse_cancel _ h2
  have eb := Ring.mul_inverse_cancel _ (two_isUnit q h2)
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  · linear_combination (-Ring.inverse ((q : R) + ↑q⁻¹)*((q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)*Ring.inverse ((q : R) + ↑q⁻¹) + (q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)*Ring.inverse ((q : R) + ↑q⁻¹)*(↑q⁻¹ : R) - (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R) - Ring.inverse ((q : R) + ↑q⁻¹))) * e + ((q : R)*Ring.inverse ((q : R) ^ 2
      + 1)*Ring.inverse ((q : R) + ↑q⁻¹)*((q : R)^2 + 1)*((q : R)^2*Ring.inverse ((q : R) ^ 2
      + 1) - 1)) * eb + (Ring.inverse ((q : R) ^ 2 + 1)*Ring.inverse ((q : R) + ↑q⁻¹)^2) * hq

/-- `z = q·τ(P₊) − q⁻¹·τ(P₋)` with `τ(P₊) = [3]/[2]²`, `τ(P₋) = 1/[2]²`,
`[3] = q² + 1 + q⁻²`: the Markov parameter is the spectral mean of `σ`. -/
theorem convD_spectral_mean {R : Type*} [CommRing R] (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    (q : R) ^ 3 * Ring.inverse ((q : R) ^ 2 + 1)
      = (q : R) * (((q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2) * Ring.inverse ((q : R) + ↑q⁻¹) ^ 2) -
        ↑q⁻¹ * Ring.inverse ((q : R) + ↑q⁻¹) ^ 2 := by
  have e := Ring.mul_inverse_cancel _ h2
  have eb := Ring.mul_inverse_cancel _ (two_isUnit q h2)
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  · linear_combination ((q : R)^7*Ring.inverse ((q : R) ^ 2 + 1)*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 + 2*(q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^3 + (q : R)^5*Ring.inverse ((q : R) ^ 2 + 1)*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^4 - (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1)
      + (q : R)^3*Ring.inverse ((q : R) + ↑q⁻¹)^2 + (q : R)*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 + (q : R)*Ring.inverse ((q : R) + ↑q⁻¹)^2 - Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)) * e + (-Ring.inverse ((q : R) ^ 2 + 1)*((q : R)^2
      + 1)*((q : R)*Ring.inverse ((q : R) + ↑q⁻¹) + Ring.inverse ((q : R) + ↑q⁻¹)*(↑q⁻¹ : R)
      + 1)*((q : R)^5*Ring.inverse ((q : R) + ↑q⁻¹)^2*(↑q⁻¹ : R)^2
      + (q : R)^3*Ring.inverse ((q : R) ^ 2 + 1) + (q : R)^3*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 - (q : R)^3*Ring.inverse ((q : R)
      + ↑q⁻¹)^2 - (q : R)*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 - (q : R)*Ring.inverse ((q : R) + ↑q⁻¹)^2 + Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R))) * eb + (-Ring.inverse ((q : R) ^ 2 + 1)*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*((q : R)^8*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R) - (q : R)^8*Ring.inverse ((q : R) + ↑q⁻¹)^2*(↑q⁻¹ : R)
      + 2*(q : R)^7*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)^2
      + (q : R)^7*Ring.inverse ((q : R) ^ 2 + 1) - 2*(q : R)^7*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 - (q : R)^7*Ring.inverse ((q : R) + ↑q⁻¹)^2
      + (q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)^3
      + 3*(q : R)^6*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R) - (q : R)^6*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^3 - 4*(q : R)^6*Ring.inverse ((q : R) + ↑q⁻¹)^2*(↑q⁻¹ : R)
      + 3*(q : R)^5*Ring.inverse ((q : R) ^ 2 + 1)*(↑q⁻¹ : R)^2
      + (q : R)^5*Ring.inverse ((q : R) ^ 2 + 1) - 5*(q : R)^5*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 - 2*(q : R)^5*Ring.inverse ((q : R)
      + ↑q⁻¹)^2 - 2*(q : R)^5*(↑q⁻¹ : R)^2 + (q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R)^3 + 2*(q : R)^4*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R) - 2*(q : R)^4*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^3 - 4*(q : R)^4*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R) - (q : R)^4*(↑q⁻¹ : R)^3 + (q : R)^3*Ring.inverse ((q : R) ^ 2
      + 1)*(↑q⁻¹ : R)^2 - 2*(q : R)^3*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 - (q : R)^3*Ring.inverse ((q : R)
      + ↑q⁻¹)^2 - (q : R)^3*(↑q⁻¹ : R)^2 - (q : R)^2*Ring.inverse ((q : R) + ↑q⁻¹)^2*(↑q⁻¹ : R)
      + (q : R)*Ring.inverse ((q : R) + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 + Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^3)) * hq

/-- `τ(P₊) + τ(P₋) = 1`: `[3] + 1 = [2]²`. -/
theorem convD_weights_sum {R : Type*} [CommRing R] (q : Rˣ) (h2 : IsUnit ((q : R) ^ 2 + 1)) :
    ((q : R) ^ 2 + 1 + (↑q⁻¹ : R) ^ 2) * Ring.inverse ((q : R) + ↑q⁻¹) ^ 2 +
      Ring.inverse ((q : R) + ↑q⁻¹) ^ 2 = 1 := by
  have eb := Ring.mul_inverse_cancel _ (two_isUnit q h2)
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  · linear_combination (((q : R)*Ring.inverse ((q : R) + ↑q⁻¹) + Ring.inverse ((q : R)
      + ↑q⁻¹)*(↑q⁻¹ : R) + 1)*((q : R)^4*Ring.inverse ((q : R) + ↑q⁻¹)^2*(↑q⁻¹ : R)^2
      + 2*(q : R)^2*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 - (q : R)^2*Ring.inverse ((q : R)
      + ↑q⁻¹)^2 - 2*Ring.inverse ((q : R) + ↑q⁻¹)^2 + 1)) * eb + (-Ring.inverse ((q : R)
      + ↑q⁻¹)^2*((q : R)^5*Ring.inverse ((q : R) + ↑q⁻¹)^2*(↑q⁻¹ : R)
      + 2*(q : R)^4*Ring.inverse ((q : R) + ↑q⁻¹)^2*(↑q⁻¹ : R)^2
      + (q : R)^4*Ring.inverse ((q : R) + ↑q⁻¹)^2 + (q : R)^3*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^3 + 4*(q : R)^3*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R) - (q : R)^3*(↑q⁻¹ : R) + 5*(q : R)^2*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2 + 2*(q : R)^2*Ring.inverse ((q : R) + ↑q⁻¹)^2 - (q : R)^2
      + 2*(q : R)*Ring.inverse ((q : R) + ↑q⁻¹)^2*(↑q⁻¹ : R)^3 + 4*(q : R)*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R) - 2*(q : R)*(↑q⁻¹ : R) + 2*Ring.inverse ((q : R)
      + ↑q⁻¹)^2*(↑q⁻¹ : R)^2)) * hq

/-! ## TL side: the Jones basic-construction identity `e_k x e_k = δ E(x) e_k` -/

section TL

variable {R : Type*} [CommRing R] {δ c : R}

local notation "δ'" => algebraMap R _ δ
local notation "c'" => algebraMap R _ c

/-! ### `TL_3` (three strands, `e₀, e₁`); `E : TL_2 → TL_1 = R`, `E(1) = 1`, `E(e₀) = δ⁻¹` -/

section three
local notation "E0" => e R δ (adjFin (n := 2)) (0 : Fin 2)
local notation "E1" => e R δ (adjFin (n := 2)) (1 : Fin 2)

theorem jones_TL3_one : E1 * 1 * E1 = δ' * 1 * E1 := by
  rw [mul_one, mul_one, e_sq_fin]

theorem jones_TL3_e0 (hc : c * δ = 1) : E1 * E0 * E1 = δ' * c' * E1 := by
  rw [e_adjacent_fin (Or.inr rfl), ← map_mul, mul_comm, hc, map_one, one_mul]

end three

/-! ### `TL_4` (four strands, `e₀, e₁, e₂`); `E : TL_3 → TL_2` on the five basis words
`1, e₀, e₁, e₀e₁, e₁e₀`: `E(1) = 1`, `E(e₀) = e₀`, `E(e₁) = δ⁻¹`, `E(e₀e₁) = E(e₁e₀) = δ⁻¹e₀`. -/

section four
local notation "F0" => e R δ (adjFin (n := 3)) (0 : Fin 3)
local notation "F1" => e R δ (adjFin (n := 3)) (1 : Fin 3)
local notation "F2" => e R δ (adjFin (n := 3)) (2 : Fin 3)

private theorem c02 : F0 * F2 = F2 * F0 := e_commute_fin (Or.inl (by decide))

private theorem a21 : F2 * F1 * F2 = F2 := e_adjacent_fin (Or.inr rfl)

theorem jones_TL4_one : F2 * 1 * F2 = δ' * 1 * F2 := by
  rw [mul_one, mul_one, e_sq_fin]

theorem jones_TL4_e0 : F2 * F0 * F2 = δ' * F0 * F2 := by
  rw [← c02, mul_assoc, e_sq_fin, ← mul_assoc, ← Algebra.commutes]

theorem jones_TL4_e1 (hc : c * δ = 1) : F2 * F1 * F2 = δ' * c' * F2 := by
  rw [a21, ← map_mul, mul_comm, hc, map_one, one_mul]

theorem jones_TL4_e0e1 (hc : c * δ = 1) : F2 * (F0 * F1) * F2 = δ' * (c' * F0) * F2 := by
  calc F2 * (F0 * F1) * F2 = (F2 * F0) * (F1 * F2) := by simp only [mul_assoc]
    _ = (F0 * F2) * (F1 * F2) := by rw [← c02]
    _ = F0 * (F2 * F1 * F2) := by simp only [mul_assoc]
    _ = F0 * F2 := by rw [a21]
    _ = δ' * (c' * F0) * F2 := by
      rw [← mul_assoc δ', ← map_mul, mul_comm δ, hc, map_one, one_mul]

theorem jones_TL4_e1e0 (hc : c * δ = 1) : F2 * (F1 * F0) * F2 = δ' * (c' * F0) * F2 := by
  calc F2 * (F1 * F0) * F2 = (F2 * F1) * (F0 * F2) := by simp only [mul_assoc]
    _ = (F2 * F1) * (F2 * F0) := by rw [c02]
    _ = (F2 * F1 * F2) * F0 := by simp only [mul_assoc]
    _ = F0 * F2 := by rw [a21, c02]
    _ = δ' * (c' * F0) * F2 := by
      rw [← mul_assoc δ', ← map_mul, mul_comm δ, hc, map_one, one_mul]

end four

end TL

end QOU.MTowerF3b
