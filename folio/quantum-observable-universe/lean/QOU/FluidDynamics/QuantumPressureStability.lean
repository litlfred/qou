import QOU.FluidDynamics.DiscreteQuantumPressure

/-!
# Stability of results under the quantum-pressure term

Issue #11300, audit `docs/audits/2026-12-04-quantum-pressure-stability.md`.
All statements are over a generic field `K`. No measured value enters.

* **Scale balance** (`prop:rydberg-scale-balance`). With level energy
  `E(τ, n) = -κ² / (4 τ n²)`, rescaling the localisation stiffness `τ ↦ λτ` leaves every
  level ratio unchanged and moves each level by the factor `λ⁻¹`
  (`scaleLevel_ratio_smul`, `scaleLevel_smul`). Under the calibration identity
  `τ W = 1/(2q²)` with `κ = α/q`, the ground level is `E₁ / W = -α²/2` at every `q`
  (`scaleLevel_one_div_of_calib`, characteristic not 2).
* **Discrete quantum pressure.** Scaling the edge weights by `k` scales the pressure by `k`
  (`qp_smul_weights`), so every force is scaled by the same `k`.
* **Rep U_q(sl₂).** The bulk value `2 - (q + q⁻¹)` is `-q · ħ_q²` with `ħ_q = 1 - q⁻¹`
  (`two_sub_qtwo_eq_neg_q_hbar_sq`), and it is `0` at `q = 1`. The force between two bulk
  vertices is `0` and the force from the boundary vertex is `1`, for every value of the
  fusion eigenvalue `t` (`bulk_force_eq_zero`, `boundary_force_eq_one`). So the only
  `q`-dependent part of the pressure is a uniform shift that cancels in every force.
-/

namespace QOU.FluidDynamics.QuantumPressureStability

open QOU.FluidDynamics.DiscreteQuantumPressure

variable {K : Type*} [Field K]

section ScaleBalance

/-- Minimum of `K/s² - κ/s` with `K = τ n²` (`prop:rydberg-scale-balance`). -/
def scaleLevel (κ τ n : K) : K := -κ ^ 2 / (4 * τ * n ^ 2)

/-- Rescaling the stiffness moves every level by `λ⁻¹`. -/
theorem scaleLevel_smul (κ τ n l : K) :
    scaleLevel κ (l * τ) n = l⁻¹ * scaleLevel κ τ n := by
  unfold scaleLevel
  rw [show 4 * (l * τ) * n ^ 2 = l * (4 * τ * n ^ 2) by ring, div_mul_eq_div_div_swap,
    div_eq_mul_inv (-κ ^ 2 / (4 * τ * n ^ 2)) l]
  ring

/-- Level ratios do not depend on the stiffness scale. -/
theorem scaleLevel_ratio_smul (κ τ n m l : K) (hl : l ≠ 0) :
    scaleLevel κ (l * τ) n / scaleLevel κ (l * τ) m = scaleLevel κ τ n / scaleLevel κ τ m := by
  rw [scaleLevel_smul κ τ n l, scaleLevel_smul κ τ m l,
    mul_div_mul_left _ _ (inv_ne_zero hl)]

/-- Under `τ W = 1/(2q²)` and `κ = α/q`, the ground level over the rest weight is `-α²/2`
for every `q`: the stiffness is absorbed by the calibration. -/
theorem scaleLevel_one_div_of_calib (α q τ W : K) (h2 : (2 : K) ≠ 0) (hq : q ≠ 0) (hW : W ≠ 0)
    (hcal : τ * W = 1 / (2 * q ^ 2)) :
    scaleLevel (α / q) τ 1 / W = -α ^ 2 / 2 := by
  have hτ : τ = 1 / (2 * q ^ 2 * W) := by
    field_simp at hcal ⊢
    linear_combination hcal
  subst hτ
  unfold scaleLevel
  have h4 : (4 : K) = 2 * 2 := by norm_num
  rw [h4]
  field_simp

end ScaleBalance

section Weights

variable {V : Type*} [Fintype V]

/-- Scaling the edge weights by `k` scales the discrete quantum pressure by `k`. -/
theorem qp_smul_weights (κ : V → V → K) (a : V → K) (k : K) (A : V) :
    qp (fun B C => k * κ B C) a A = k * qp κ a A := by
  unfold qp lap
  simp_rw [mul_assoc, ← Finset.mul_sum]
  ring

end Weights

section Sl2

/-- The bulk pressure of `Rep U_q(sl₂)` is `-q · ħ_q²`, `ħ_q = 1 - q⁻¹`. -/
theorem two_sub_qtwo_eq_neg_q_hbar_sq (q : K) (hq : q ≠ 0) :
    2 - (q + q⁻¹) = -(q * (1 - q⁻¹) ^ 2) := by
  field_simp
  ring

/-- The bulk value vanishes at `q = 1`. -/
theorem two_sub_qtwo_at_one : (2 : K) - (1 + (1 : K)⁻¹) = 0 := by
  norm_num

/-- Boundary vertex `V₀` (one neighbour, `d₁ = t·d₀`): pressure `1 - t`. -/
theorem qp_chain_boundary (d : ℕ → K) (t : K) (hd : d 0 ≠ 0) (hrec : d 1 = t * d 0) :
    -(d 1 - d 0) / d 0 = 1 - t := by
  rw [hrec, show -(t * d 0 - d 0) = (1 - t) * d 0 by ring, mul_div_assoc, div_self hd,
    mul_one]

/-- The force between two bulk vertices is `0`, whatever `t`. -/
theorem bulk_force_eq_zero (d : ℕ → K) (t : K) (n : ℕ) (h1 : d (n + 1) ≠ 0)
    (h2 : d (n + 2) ≠ 0) (hr1 : d n + d (n + 2) = t * d (n + 1))
    (hr2 : d (n + 1) + d (n + 3) = t * d (n + 2)) :
    -((d (n + 1) - d (n + 2)) + (d (n + 3) - d (n + 2))) / d (n + 2) -
      -((d n - d (n + 1)) + (d (n + 2) - d (n + 1))) / d (n + 1) = 0 := by
  rw [qp_chain_bulk d t (n + 1) h2 hr2, qp_chain_bulk d t n h1 hr1, sub_self]

/-- The force from the boundary vertex to the first bulk vertex is `1`, whatever `t`. -/
theorem boundary_force_eq_one (d : ℕ → K) (t : K) (h0 : d 0 ≠ 0) (h1 : d 1 ≠ 0)
    (hb : d 1 = t * d 0) (hr : d 0 + d 2 = t * d 1) :
    -((d 0 - d 1) + (d 2 - d 1)) / d 1 - (-(d 1 - d 0) / d 0) = 1 := by
  rw [qp_chain_bulk d t 0 h1 hr, qp_chain_boundary d t h0 hb]
  ring

end Sl2

end QOU.FluidDynamics.QuantumPressureStability
