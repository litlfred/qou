import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import QOU.Observations.RydbergContentLadder

/-!
# QOU.Observations.BohrModel — the Bohr model from the scale balance

Paper block `prop:bohr-model-from-scale-balance`.  Ring-first: every statement is a
cleared identity in a commutative ring, and `Ring.inverse` appears only where a level or a
radius is named.  No measured value enters.

The scale balance of `RydbergContentLadder` (`scaleEnergy K κ s = K/s² − κ/s`) with the
full-twist coefficient `K = τ (4C + 1) = τ n²` gives, for every `n ≥ 1`:

1. *Levels* (`bohr_level`, `bohr_level_cleared`): the value at the minimiser is
   `E_n = −κ² / (4 τ n²)`, i.e. `4 τ n² E_n = −κ²`, and `n² E_n = E_1`.
2. *Radii* (`bohr_radius_scaling`, `bohr_radius_cleared`): the minimiser
   `r_n = 2 τ n² / κ` satisfies `κ r_n = 2 τ n²` and `r_n = n² r_1`.
3. *Virial* (`bohr_virial`): at `r_n`, with `T = τ n² / r_n²` and `V = −κ / r_n`,
   `2T + V = 0`, `E_n = −T` and `2 E_n = V`.
4. *Rydberg formula* (`rydberg_formula_cleared`):
   `4 τ m² n² (E_m − E_n) = κ² (m² − n²)`.
5. *Physical reading* (`bohr_physical_reading`): under `BohrScaleHypotheses`
   (`2 m τ = ħ²`, `κ = α ħ c`, `ħ` a unit), `2 E_1 = −α² m c²` and `m α c r_1 = ħ`.

`BohrScaleHypotheses` is the formal statement of two of the gaps of the Bohr model in QOU
(paper block `conj:bohr-model-closure`): it is assumed here, not proved.
-/

namespace QOU.Observations.BohrModel

open QOU.Observations.RydbergContentLadder

variable {K : Type*} [CommRing K]

/-- The Bohr radius of level `n`: the minimiser `2 τ n² / κ` of the scale balance. -/
noncomputable def bohrRadius (τ κ : K) (n : ℕ) : K := 2 * (τ * (n : K) ^ 2) * Ring.inverse κ

/-- The Bohr level `n`: the minimum value `−κ² / (4 τ n²)` of the scale balance. -/
noncomputable def bohrLevel (τ κ : K) (n : ℕ) : K :=
  -κ ^ 2 * Ring.inverse (4 * τ * (n : K) ^ 2)

lemma isUnit_four_tau_sq (τ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ) (n : ℕ)
    (hnu : IsUnit (n : K)) : IsUnit (4 * τ * (n : K) ^ 2) := by
  have : (4 : K) = 2 * 2 := by norm_num
  rw [this]; exact ((h2.mul h2).mul hτ).mul (hnu.pow 2)

/-- **Levels.**  The scale balance with `K = τ n²` takes the value `E_n` at `r_n`. -/
theorem bohr_level (τ κ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ) (hκ : IsUnit κ) (n : ℕ)
    (hnu : IsUnit (n : K)) :
    scaleEnergy (τ * (n : K) ^ 2) κ (bohrRadius τ κ n) = bohrLevel τ κ n := by
  unfold bohrRadius bohrLevel
  rw [scaleEnergy_at_min _ _ h2 (hτ.mul (hnu.pow 2)) hκ, mul_assoc]

/-- **Levels, cleared.**  `4 τ n² E_n = −κ²`. -/
theorem bohr_level_cleared (τ κ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ) (n : ℕ)
    (hnu : IsUnit (n : K)) :
    4 * τ * (n : K) ^ 2 * bohrLevel τ κ n = -κ ^ 2 := by
  unfold bohrLevel
  have := Ring.mul_inverse_cancel _ (isUnit_four_tau_sq τ h2 hτ n hnu)
  linear_combination (-κ ^ 2) * this

/-- **The `1/n²` law.**  `n² E_n = E_1`. -/
theorem bohr_level_ladder (τ κ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ) (n : ℕ)
    (hnu : IsUnit (n : K)) :
    (n : K) ^ 2 * bohrLevel τ κ n = bohrLevel τ κ 1 := by
  have hn := bohr_level_cleared τ κ h2 hτ n hnu
  have h1 := bohr_level_cleared τ κ h2 hτ 1 (by simp)
  have h4 : IsUnit (4 * τ) := by
    have := isUnit_four_tau_sq τ h2 hτ 1 (by simp); simpa using this
  have h0 : (4 * τ) * ((n : K) ^ 2 * bohrLevel τ κ n - bohrLevel τ κ 1) = 0 := by
    push_cast at h1; linear_combination hn - h1
  have := (h4.mul_right_eq_zero).mp h0
  linear_combination this

/-- **Radii, cleared.**  `κ r_n = 2 τ n²`. -/
theorem bohr_radius_cleared (τ κ : K) (hκ : IsUnit κ) (n : ℕ) :
    κ * bohrRadius τ κ n = 2 * τ * (n : K) ^ 2 := by
  unfold bohrRadius
  have := Ring.mul_inverse_cancel _ hκ
  linear_combination (2 * τ * (n : K) ^ 2) * this

/-- **Radii.**  `r_n = n² r_1`. -/
theorem bohr_radius_scaling (τ κ : K) (n : ℕ) :
    bohrRadius τ κ n = (n : K) ^ 2 * bohrRadius τ κ 1 := by
  unfold bohrRadius; push_cast; ring

/-- **Virial balance.**  At `r_n`, with kinetic part `T = τ n² / r_n²` and potential part
`V = −κ / r_n`: `2T + V = 0`, `E_n = −T` and `2 E_n = V`. -/
theorem bohr_virial (τ κ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ) (hκ : IsUnit κ) (n : ℕ)
    (hnu : IsUnit (n : K)) :
    2 * (τ * (n : K) ^ 2 * Ring.inverse (bohrRadius τ κ n ^ 2))
        + -κ * Ring.inverse (bohrRadius τ κ n) = 0
      ∧ bohrLevel τ κ n = -(τ * (n : K) ^ 2 * Ring.inverse (bohrRadius τ κ n ^ 2))
      ∧ 2 * bohrLevel τ κ n = -κ * Ring.inverse (bohrRadius τ κ n) := by
  have hr : IsUnit (bohrRadius τ κ n) := by
    unfold bohrRadius; exact (h2.mul (hτ.mul (hnu.pow 2))).mul hκ.ringInverse
  have hrc := bohr_radius_cleared τ κ hκ n
  have hE := bohr_level τ κ h2 hτ hκ n hnu
  have hri := Ring.mul_inverse_cancel _ hr
  have hr2i := Ring.mul_inverse_cancel _ (hr.pow 2)
  unfold scaleEnergy at hE
  set r := bohrRadius τ κ n
  set ri := Ring.inverse r
  set r2i := Ring.inverse (r ^ 2)
  set x := τ * (n : K) ^ 2
  clear_value ri r2i r
  have hx : κ * r = 2 * x := by simp only [x]; linear_combination hrc
  have hT : 2 * (x * r2i) = κ * ri := by
    linear_combination (-r2i) * hx + (κ * ri) * hr2i - (κ * r * r2i) * hri
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hT
  · linear_combination -hE + hT
  · linear_combination -2 * hE + hT

/-- **Rydberg formula, cleared.**  `4 τ m² n² (E_m − E_n) = κ² (m² − n²)`. -/
theorem rydberg_formula_cleared (τ κ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ) (m n : ℕ)
    (hmu : IsUnit (m : K)) (hnu : IsUnit (n : K)) :
    4 * τ * (m : K) ^ 2 * (n : K) ^ 2 * (bohrLevel τ κ m - bohrLevel τ κ n)
      = κ ^ 2 * ((m : K) ^ 2 - (n : K) ^ 2) := by
  have hm := bohr_level_cleared τ κ h2 hτ m hmu
  have hn := bohr_level_cleared τ κ h2 hτ n hnu
  linear_combination (n : K) ^ 2 * hm - (m : K) ^ 2 * hn

/-- **The two scale hypotheses of the Bohr model** (gaps (3) and (4) of
`conj:bohr-model-closure`).  `mass`, `hbar`, `c`, `α` are ring elements; nothing numerical.
`kinetic`: the kinetic coefficient is `τ = ħ²/(2m)`.  `coulomb`: the Coulomb coupling is
`κ = α ħ c`. -/
structure BohrScaleHypotheses (K : Type*) [CommRing K] where
  τ : K
  κ : K
  mass : K
  hbar : K
  c : K
  α : K
  hbar_unit : IsUnit hbar
  kinetic : 2 * mass * τ = hbar ^ 2
  coulomb : κ = α * hbar * c

/-- **Physical reading.**  Under the scale hypotheses, `2 E_1 = −α² m c²` (the Hartree
energy `α² m c²` is twice the ground binding) and `m α c r_1 = ħ` (the Bohr radius
`a₀ = ħ/(m c α)`). -/
theorem bohr_physical_reading (H : BohrScaleHypotheses K) (h2 : IsUnit (2 : K))
    (hτ : IsUnit H.τ) (hκ : IsUnit H.κ) :
    2 * bohrLevel H.τ H.κ 1 = -H.α ^ 2 * H.mass * H.c ^ 2
      ∧ H.mass * H.α * H.c * bohrRadius H.τ H.κ 1 = H.hbar := by
  have hl := bohr_level_cleared H.τ H.κ h2 hτ 1 (by simp)
  have hr := bohr_radius_cleared H.τ H.κ hκ 1
  push_cast at hl hr
  have hk := H.kinetic
  have hc := H.coulomb
  constructor
  · have h0 : H.hbar ^ 2 * (2 * bohrLevel H.τ H.κ 1 + H.α ^ 2 * H.mass * H.c ^ 2) = 0 := by
      linear_combination (-2 * bohrLevel H.τ H.κ 1) * hk + H.mass * hl
        - H.mass * (H.κ + H.α * H.hbar * H.c) * hc
    have := ((H.hbar_unit.pow 2).mul_right_eq_zero).mp h0
    linear_combination this
  · have h0 : H.hbar * (H.mass * H.α * H.c * bohrRadius H.τ H.κ 1 - H.hbar) = 0 := by
      linear_combination (-H.mass * bohrRadius H.τ H.κ 1) * hc + H.mass * hr + hk
    have := (H.hbar_unit.mul_right_eq_zero).mp h0
    linear_combination this

/-- **Statement of `cor:bohr-model-physical-scale`.**  Under the scale hypotheses:
`2 E_1 = −α² m c²` and `m α c r_1 = ħ`; `m α c` is a unit; and for every `n` that is a unit,
`2 n² E_n = −α² m c²` and `m α c r_n = n² ħ`. -/
theorem bohr_physical_statement (H : BohrScaleHypotheses K) (h2 : IsUnit (2 : K))
    (hτ : IsUnit H.τ) (hκ : IsUnit H.κ) (n : ℕ) (hnu : IsUnit (n : K)) :
    2 * bohrLevel H.τ H.κ 1 = -H.α ^ 2 * H.mass * H.c ^ 2
      ∧ H.mass * H.α * H.c * bohrRadius H.τ H.κ 1 = H.hbar
      ∧ IsUnit (H.mass * H.α * H.c)
      ∧ 2 * (n : K) ^ 2 * bohrLevel H.τ H.κ n = -H.α ^ 2 * H.mass * H.c ^ 2
      ∧ H.mass * H.α * H.c * bohrRadius H.τ H.κ n = (n : K) ^ 2 * H.hbar := by
  obtain ⟨hE, hr⟩ := bohr_physical_reading H h2 hτ hκ
  have hl := bohr_level_ladder H.τ H.κ h2 hτ n hnu
  have hs := bohr_radius_scaling H.τ H.κ n
  refine ⟨hE, hr, ?_, ?_, ?_⟩
  · exact isUnit_of_mul_isUnit_left (x := H.mass * H.α * H.c) (y := bohrRadius H.τ H.κ 1)
      (hr ▸ H.hbar_unit)
  · rw [mul_assoc, hl, hE]
  · rw [hs, ← hr]; ring

/-- **Statement of `prop:bohr-model-from-scale-balance`.**  With the full-twist coefficient
`K = τ (4C + 1)` of the one-row diagram `(n − 1)` (`fourCasimir`), for all `m, n ≥ 1`:
the minimum of the scale balance is `E_n` at `r_n`; `n² E_n = E_1`; `r_n = n² r_1`; the
virial balance holds; and the cleared Rydberg formula holds. -/
theorem bohr_model_statement (τ κ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ) (hκ : IsUnit κ)
    (m n : ℕ) (hn : 1 ≤ n) (hmu : IsUnit (m : K)) (hnu : IsUnit (n : K)) :
    scaleEnergy (τ * ((fourCasimir (n - 1) 0 : K) + 1)) κ (bohrRadius τ κ n) = bohrLevel τ κ n
      ∧ 4 * τ * (n : K) ^ 2 * bohrLevel τ κ n = -κ ^ 2
      ∧ (n : K) ^ 2 * bohrLevel τ κ n = bohrLevel τ κ 1
      ∧ κ * bohrRadius τ κ n = 2 * τ * (n : K) ^ 2
      ∧ bohrRadius τ κ n = (n : K) ^ 2 * bohrRadius τ κ 1
      ∧ (2 * (τ * (n : K) ^ 2 * Ring.inverse (bohrRadius τ κ n ^ 2))
            + -κ * Ring.inverse (bohrRadius τ κ n) = 0
          ∧ bohrLevel τ κ n = -(τ * (n : K) ^ 2 * Ring.inverse (bohrRadius τ κ n ^ 2))
          ∧ 2 * bohrLevel τ κ n = -κ * Ring.inverse (bohrRadius τ κ n))
      ∧ 4 * τ * (m : K) ^ 2 * (n : K) ^ 2 * (bohrLevel τ κ m - bohrLevel τ κ n)
          = κ ^ 2 * ((m : K) ^ 2 - (n : K) ^ 2) := by
  have hc : ((fourCasimir (n - 1) 0 : K) + 1) = (n : K) ^ 2 := by
    have := congrArg (Int.cast : ℤ → K) (every_n_occurs n hn); push_cast at this; exact this
  refine ⟨?_, bohr_level_cleared τ κ h2 hτ n hnu, bohr_level_ladder τ κ h2 hτ n hnu,
    bohr_radius_cleared τ κ hκ n, bohr_radius_scaling τ κ n,
    bohr_virial τ κ h2 hτ hκ n hnu, rydberg_formula_cleared τ κ h2 hτ m n hmu hnu⟩
  rw [hc]; exact bohr_level τ κ h2 hτ hκ n hnu

end QOU.Observations.BohrModel
