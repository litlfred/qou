import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The photon vertex's cone speed: one forward and one backward Reeb step (bean `qou-2k68`)

`QOU.Core.HeckeDiracCovariance.photonVertex_velocity_sq` shows that on the Hecke irrep `V_(2,1)`
the photon vertex `σ₀σ₁⁻¹` has `sl₂(ℝ)`-axis velocity `h = q - q⁻¹`, so its cone speed is
`c_γ = 1/h`. The corpus speed of light is `c_q = q⁻¹/ℏ_q = 1/(q - 1)` (`def:information-speed-of-light`)
with `ℏ_q = 1 - q⁻¹` (`def:quantum-planck-constant`), and the Reeb tick is `t_P = 1/ℏ_q`
(`def:categorical-hamiltonian`). Everything here is stated division-free over a commutative ring
with `q * qinv = 1`, writing inverse speeds directly.

* `inv_lightconeSpeed`: `1/c_q = q ℏ_q = q - 1`.
* `photon_inverse_speed_split`: `h = q ℏ_q + ℏ_q`, i.e. `1/c_γ = 1/c_q + 1/t_P`. The vertex's two
  crossings are a forward step (`σ`, eigenvalue `q`: `q - 1`) and a backward step (`σ⁻¹`,
  eigenvalue `q⁻¹`: `1 - q⁻¹ = ℏ_q`). `c_q` uses the forward step alone.
* `weights_sum_one_forces_lightcone`: if the spatial weight is `q⁻¹` and the spatial and temporal
  weights sum to `1` (as the Dirac weights `q⁻¹ + ℏ_q = 1` do), the temporal-to-spatial ratio is
  forced: `q b = q - 1`, i.e. `b / q⁻¹ = q - 1 = 1/c_q`.
* `photon_weights_sum`: the two-sided weights `(q⁻¹, h q⁻¹)` with ratio `h` sum to `q⁻¹ + 1 - q⁻²`,
  which is `1` only when `q⁻¹ = q⁻²`, so they violate that normalisation for `q ≠ 1`.

No definition is changed: this records how `c_q` and `c_γ` differ.
-/

namespace QOU.Core.PhotonConeSpeed

variable {R : Type*} [CommRing R]

/-- `1/c_q = q ℏ_q = q - 1`, with `ℏ_q = 1 - q⁻¹`. -/
theorem inv_lightconeSpeed {q qinv : R} (hq : q * qinv = 1) : q * (1 - qinv) = q - 1 := by
  linear_combination (-1 : R) * hq

/-- **The photon's inverse cone speed is forward step plus backward step.**
`q - q⁻¹ = q ℏ_q + ℏ_q`, i.e. `1/c_γ = 1/c_q + 1/t_P`. -/
theorem photon_inverse_speed_split {q qinv : R} (hq : q * qinv = 1) :
    q - qinv = q * (1 - qinv) + (1 - qinv) := by
  linear_combination hq

/-- The same split read off the eigenvalues: `(q - 1) + (1 - q⁻¹) = q - q⁻¹`. -/
theorem photon_inverse_speed_eigen (q qinv : R) : (q - 1) + (1 - qinv) = q - qinv := by ring

/-- **The normalisation forces the one-sided speed.** Spatial weight `a = q⁻¹`, temporal weight `b`,
`a + b = 1` (the Dirac weights `q⁻¹ + ℏ_q = 1`): then `q b = q - 1`, i.e. `b/a = 1/c_q`. -/
theorem weights_sum_one_forces_lightcone {q qinv a b : R} (hq : q * qinv = 1) (ha : a = qinv)
    (hab : a + b = 1) : q * b = q - 1 := by
  have hb : b = 1 - qinv := by rw [← ha]; linear_combination hab
  rw [hb]; exact inv_lightconeSpeed hq

/-- The two-sided weights with ratio `h = q - q⁻¹` and spatial weight `q⁻¹` sum to
`q⁻¹ + 1 - q⁻²`; equal to `1` iff `q⁻¹ = q⁻²`. -/
theorem photon_weights_sum {q qinv : R} (hq : q * qinv = 1) :
    qinv + (q - qinv) * qinv = 1 + qinv - qinv ^ 2 := by
  linear_combination hq

end QOU.Core.PhotonConeSpeed
