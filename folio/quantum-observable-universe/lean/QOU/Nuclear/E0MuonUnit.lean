/-
# E₀ in the units of the model mass formula

The corpus mass formula is `m(K) = m_e · Vol(K) · ρ(K) / ℏ_q²`, and the muon pin is its
`K = 4₁` case, `m_μ = m_e · Vol(4₁) / ℏ_q²`, with `ℏ_q = 1 - q⁻¹` and `c_q = 1/(q - 1)`.
This file shows, over a commutative ring with `q` and `q - 1` units (over a field: `q ≠ 0`,
`q ≠ 1`), that the decay energy `E₀ = m_e / (q (q - 1))`
carries the same `c_q²` as every model mass:

* `one_div_hbar_sq` : `1/ℏ_q² = q² · c_q²`, so every model mass is a multiple of
  `m_e · c_q²`;
* `E0_eq_me_cq_sq_hbar` : `E₀ = m_e · c_q² · ℏ_q`;
* `E0_eq_muon_fraction` : under the muon pin, `E₀ = m_μ · ℏ_q / (q² · Vol)`;
* `E0_eq_model_mass` : `E₀ = m_e · (ℏ_q / q²) / ℏ_q²`, i.e. `E₀` is the model mass of
  categorical weight `ℏ_q / q²`.

These are identities. They do not derive the weight `ℏ_q / q²` from Hecke structure,
and the `1/ℏ_q²` is the CAL-2 pin itself.
-/
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.Core.QStep

namespace QOU.QBeta.E0MuonUnit

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- `ℏ_q = 1 - q⁻¹`. -/
noncomputable def hbarQ (q : R) : R := QStep.stepBwd (ri q)

/-- `c_q = 1/(q - 1)`. -/
noncomputable def cq (q : R) : R := 1 * ri (q - 1)

/-- `E₀ = m_e / (q (q - 1))`. -/
noncomputable def E0 (me q : R) : R := me * ri (q * (q - 1))

/-- `ℏ_q⁻¹ = q/(q - 1)`. -/
theorem inverse_hbar {q : R} (hq : IsUnit q) (h1 : IsUnit (q - 1)) :
    ri (hbarQ q) = q * ri (q - 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1
  have hm : hbarQ q * (q * ri (q - 1)) = 1 := by
    unfold hbarQ QStep.stepBwd
    linear_combination e1 - ri (q - 1) * e
  calc ri (hbarQ q) = ri (hbarQ q) * (hbarQ q * (q * ri (q - 1))) := by rw [hm, mul_one]
    _ = q * ri (q - 1) := by
      rw [← mul_assoc, Ring.inverse_mul_cancel _ (IsUnit.of_mul_eq_one (a := _) _ hm), one_mul]

theorem hbar_isUnit {q : R} (hq : IsUnit q) (h1 : IsUnit (q - 1)) : IsUnit (hbarQ q) := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1
  exact IsUnit.of_mul_eq_one (q * ri (q - 1)) (by
    unfold hbarQ QStep.stepBwd
    linear_combination e1 - ri (q - 1) * e)

theorem one_div_hbar_sq {q : R} (hq : IsUnit q) (h1 : IsUnit (q - 1)) :
    1 * ri (hbarQ q ^ 2) = q ^ 2 * cq q ^ 2 := by
  rw [← Ring.inverse_pow, inverse_hbar hq h1]
  unfold cq; ring

theorem E0_eq_me_cq_sq_hbar (me : R) {q : R} (hq : IsUnit q) (h1 : IsUnit (q - 1)) :
    E0 me q = me * cq q ^ 2 * hbarQ q := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1
  unfold E0 hbarQ cq QStep.stepBwd
  rw [Ring.mul_inverse_rev]
  linear_combination (-(me * ri (q - 1) * ri q)) * e1 + (me * ri (q - 1) * ri (q - 1)) * e

theorem E0_eq_muon_fraction (me mmu V : R) {q : R} (hq : IsUnit q) (h1 : IsUnit (q - 1))
    (hV : IsUnit V) (hpin : mmu = me * V * ri (hbarQ q ^ 2)) :
    E0 me q = mmu * hbarQ q * ri (q ^ 2 * V) := by
  have e := Ring.mul_inverse_cancel q hq
  have eV := Ring.mul_inverse_cancel V hV
  subst hpin
  rw [E0_eq_me_cq_sq_hbar me hq h1, ← Ring.inverse_pow, inverse_hbar hq h1, Ring.mul_inverse_rev,
    ← Ring.inverse_pow]
  unfold cq
  linear_combination (-(me * ri (q - 1) ^ 2 * hbarQ q * (q * ri q) ^ 2)) * eV
    + (-(me * ri (q - 1) ^ 2 * hbarQ q * (q * ri q + 1))) * e

theorem E0_eq_model_mass (me : R) {q : R} (hq : IsUnit q) (h1 : IsUnit (q - 1)) :
    E0 me q = me * (hbarQ q * ri (q ^ 2)) * ri (hbarQ q ^ 2) := by
  have e := Ring.mul_inverse_cancel q hq
  rw [E0_eq_me_cq_sq_hbar me hq h1, ← Ring.inverse_pow, ← Ring.inverse_pow,
    inverse_hbar hq h1]
  unfold cq
  linear_combination (-(me * ri (q - 1) ^ 2 * hbarQ q * (q * ri q + 1))) * e

end QOU.QBeta.E0MuonUnit
