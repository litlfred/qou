import QOU.FluidDynamics.DiscreteQuantumPressure

/-!
# Stability of results under the quantum-pressure term

Issue #11300, audit `docs/audits/2026-12-04-quantum-pressure-stability.md`.
All statements are over a generic commutative ring `K`; inverses are
`Ring.inverse`, and over a field every statement is the old field statement. No measured value enters.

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

variable {K : Type*} [CommRing K]

section ScaleBalance

/-- Minimum of `K/s² - κ/s` with `K = τ n²` (`prop:rydberg-scale-balance`). -/
noncomputable def scaleLevel (κ τ n : K) : K := -κ ^ 2 * Ring.inverse (4 * τ * n ^ 2)

/-- Rescaling the stiffness moves every level by `λ⁻¹`. -/
theorem scaleLevel_smul (κ τ n l : K) :
    scaleLevel κ (l * τ) n = Ring.inverse l * scaleLevel κ τ n := by
  unfold scaleLevel
  rw [show 4 * (l * τ) * n ^ 2 = (4 * τ * n ^ 2) * l by ring, Ring.mul_inverse_rev]
  ring

/-- Level ratios do not depend on the stiffness scale. -/
theorem scaleLevel_ratio_smul (κ τ n m l : K) (hl : IsUnit l) :
    scaleLevel κ (l * τ) n * Ring.inverse (scaleLevel κ (l * τ) m) =
      scaleLevel κ τ n * Ring.inverse (scaleLevel κ τ m) := by
  have e : l * Ring.inverse l = 1 := Ring.mul_inverse_cancel _ hl
  have hii : Ring.inverse (Ring.inverse l) = l :=
    Ring.inverse_unit (⟨Ring.inverse l, l, Ring.inverse_mul_cancel _ hl, e⟩ : Kˣ)
  rw [scaleLevel_smul κ τ n l, scaleLevel_smul κ τ m l, Ring.mul_inverse_rev, hii]
  linear_combination (scaleLevel κ τ n * Ring.inverse (scaleLevel κ τ m)) * e

/-- Under `τ W = 1/(2q²)` and `κ = α/q`, the ground level over the rest weight is `-α²/2`
for every `q`: the stiffness is absorbed by the calibration. -/
theorem scaleLevel_one_div_of_calib (α q τ W : K) (h2 : IsUnit (2 : K)) (hq : IsUnit q)
    (hW : IsUnit W) (hcal : τ * W = Ring.inverse (2 * q ^ 2)) :
    scaleLevel (α * Ring.inverse q) τ 1 * Ring.inverse W = -α ^ 2 * Ring.inverse 2 := by
  have e2 : 2 * Ring.inverse (2 : K) = 1 := Ring.mul_inverse_cancel _ h2
  have eq : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  have eW : W * Ring.inverse W = 1 := Ring.mul_inverse_cancel _ hW
  have hτinv : Ring.inverse τ = W * (2 * q ^ 2) :=
    Ring.inverse_unit (⟨τ, W * (2 * q ^ 2),
      by linear_combination (2 * q ^ 2) * hcal + Ring.inverse_mul_cancel _ (h2.mul (hq.pow 2)),
      by linear_combination (2 * q ^ 2) * hcal + Ring.inverse_mul_cancel _ (h2.mul (hq.pow 2))⟩
      : Kˣ)
  unfold scaleLevel
  rw [show 4 * τ * (1 : K) ^ 2 = τ * (2 * 2) by ring, Ring.mul_inverse_rev, Ring.mul_inverse_rev,
    hτinv]
  linear_combination (-α ^ 2 * Ring.inverse (2 : K)) *
    ((q * Ring.inverse q + 1) * (W * Ring.inverse W) * (2 * Ring.inverse (2 : K)) * eq +
      (2 * Ring.inverse (2 : K)) * eW + e2)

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
theorem two_sub_qtwo_eq_neg_q_hbar_sq (q : K) (hq : IsUnit q) :
    2 - (q + Ring.inverse q) = -(q * (1 - Ring.inverse q) ^ 2) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  linear_combination (Ring.inverse q - 2) * e

/-- The bulk value vanishes at `q = 1`. -/
theorem two_sub_qtwo_at_one : (2 : K) - (1 + Ring.inverse (1 : K)) = 0 := by
  rw [Ring.inverse_one]
  ring

/-- Boundary vertex `V₀` (one neighbour, `d₁ = t·d₀`): pressure `1 - t`. -/
theorem qp_chain_boundary (d : ℕ → K) (t : K) (hd : IsUnit (d 0)) (hrec : d 1 = t * d 0) :
    -(d 1 - d 0) * Ring.inverse (d 0) = 1 - t := by
  have e : d 0 * Ring.inverse (d 0) = 1 := Ring.mul_inverse_cancel _ hd
  rw [hrec]
  linear_combination (1 - t) * e

/-- The force between two bulk vertices is `0`, whatever `t`. -/
theorem bulk_force_eq_zero (d : ℕ → K) (t : K) (n : ℕ) (h1 : IsUnit (d (n + 1)))
    (h2 : IsUnit (d (n + 2))) (hr1 : d n + d (n + 2) = t * d (n + 1))
    (hr2 : d (n + 1) + d (n + 3) = t * d (n + 2)) :
    -((d (n + 1) - d (n + 2)) + (d (n + 3) - d (n + 2))) * Ring.inverse (d (n + 2)) -
      -((d n - d (n + 1)) + (d (n + 2) - d (n + 1))) * Ring.inverse (d (n + 1)) = 0 := by
  rw [qp_chain_bulk d t (n + 1) h2 hr2, qp_chain_bulk d t n h1 hr1, sub_self]

/-- The force from the boundary vertex to the first bulk vertex is `1`, whatever `t`. -/
theorem boundary_force_eq_one (d : ℕ → K) (t : K) (h0 : IsUnit (d 0)) (h1 : IsUnit (d 1))
    (hb : d 1 = t * d 0) (hr : d 0 + d 2 = t * d 1) :
    -((d 0 - d 1) + (d 2 - d 1)) * Ring.inverse (d 1) -
      (-(d 1 - d 0) * Ring.inverse (d 0)) = 1 := by
  rw [qp_chain_bulk d t 0 h1 hr, qp_chain_boundary d t h0 hb]
  ring

end Sl2

end QOU.FluidDynamics.QuantumPressureStability
