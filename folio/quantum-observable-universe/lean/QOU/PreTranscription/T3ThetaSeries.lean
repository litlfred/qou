import Mathlib.RingTheory.PowerSeries.WellKnown

/-!
# Stage `T3`: `θ = exp(ħ C)` as a formal series, jets of every order for `sl₂`
(candidate, scope (a), nothing wired; no `sorry`)

Over a commutative `ℚ`-algebra `A`, with `ħ` the series variable, the twist on the irreducible of
highest weight `a` is the series `θ_a = exp(ħ c(a))`, `c(a) = a(a+2)/2` (the Casimir value of
`T3Sl2Casimir.verma_casimir`, halved).  Proved here:

* `thetaSeries_add` — `θ_{a+b} = θ_a θ_b exp(ħ ab)`: the monodromy series is `exp(ħ ab)`;
* `coeff_thetaSeries` — the order-`n` jet of `θ_a` is `c(a)^n / n!`;
* `defect_coeff_one/two/three` — the monodromy series has jets `ab`, `(ab)²/2`, `(ab)³/6`, so
  order 1 is the spin–spin value `Ω = ab` (`T3Sl2Casimir.omega_highest`) and orders 2 and 3 are
  its powers divided by `2!`, `3!`.

That the ribbon twist of `U_q(sl₂)`-modules IS this series is the conditional input
(`Sl2CasimirTwist`); nothing here assumes it.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T3ThetaSeries

open PowerSeries

variable (A : Type*) [CommRing A] [Algebra ℚ A]

/-- The Casimir value `c(a) = a(a+2)/2` of the weight `a`. -/
noncomputable def cas (a : ℕ) : A := algebraMap ℚ A ((a * (a + 2) : ℚ) / 2)

/-- `θ_a = exp(ħ c(a))`. -/
noncomputable def thetaSeries (a : ℕ) : A⟦X⟧ := rescale (cas A a) (exp A)

/-- The monodromy series `exp(ħ ab)`. -/
noncomputable def defectSeries (a b : ℕ) : A⟦X⟧ := rescale ((a * b : ℕ) : A) (exp A)

theorem cas_add (a b : ℕ) : cas A (a + b) = cas A a + cas A b + ((a * b : ℕ) : A) := by
  unfold cas
  have h : (((a + b : ℕ) : ℚ) * (((a + b : ℕ) : ℚ) + 2)) / 2
      = ((a : ℚ) * ((a : ℚ) + 2)) / 2 + ((b : ℚ) * ((b : ℚ) + 2)) / 2 + ((a * b : ℕ) : ℚ) := by
    push_cast; ring
  rw [h, map_add, map_add, map_natCast]

/-- **`θ_{a+b} = θ_a θ_b · exp(ħ ab)`.** -/
theorem thetaSeries_add (a b : ℕ) :
    thetaSeries A (a + b) = thetaSeries A a * thetaSeries A b * defectSeries A a b := by
  unfold thetaSeries defectSeries
  rw [cas_add, ← exp_mul_exp_eq_exp_add, ← exp_mul_exp_eq_exp_add]

/-- The order-`n` jet of `θ_a` is `c(a)^n / n!`. -/
theorem coeff_thetaSeries (a n : ℕ) :
    coeff n (thetaSeries A a) = cas A a ^ n * algebraMap ℚ A (1 / n.factorial) := by
  unfold thetaSeries
  rw [coeff_rescale, coeff_exp]

theorem defect_coeff (a b n : ℕ) :
    coeff n (defectSeries A a b) = ((a * b : ℕ) : A) ^ n * algebraMap ℚ A (1 / n.factorial) := by
  unfold defectSeries
  rw [coeff_rescale, coeff_exp]

/-- Order 1: the spin–spin value `ab`. -/
theorem defect_coeff_one (a b : ℕ) : coeff 1 (defectSeries A a b) = ((a * b : ℕ) : A) := by
  rw [defect_coeff]; simp

/-- Order 2: `(ab)²/2`. -/
theorem defect_coeff_two (a b : ℕ) :
    2 * coeff 2 (defectSeries A a b) = ((a * b : ℕ) : A) ^ 2 := by
  rw [defect_coeff]
  have : (2 : A) * algebraMap ℚ A (1 / (Nat.factorial 2 : ℕ)) = 1 := by
    rw [← map_ofNat (algebraMap ℚ A) 2, ← map_mul]; norm_num
  calc 2 * (((a * b : ℕ) : A) ^ 2 * algebraMap ℚ A (1 / (Nat.factorial 2 : ℕ)))
      = ((a * b : ℕ) : A) ^ 2 * (2 * algebraMap ℚ A (1 / (Nat.factorial 2 : ℕ))) := by ring
    _ = _ := by rw [this, mul_one]

/-- Order 3: `(ab)³/6`. -/
theorem defect_coeff_three (a b : ℕ) :
    6 * coeff 3 (defectSeries A a b) = ((a * b : ℕ) : A) ^ 3 := by
  rw [defect_coeff]
  have : (6 : A) * algebraMap ℚ A (1 / (Nat.factorial 3 : ℕ)) = 1 := by
    rw [← map_ofNat (algebraMap ℚ A) 6, ← map_mul]; norm_num [Nat.factorial]
  calc 6 * (((a * b : ℕ) : A) ^ 3 * algebraMap ℚ A (1 / (Nat.factorial 3 : ℕ)))
      = ((a * b : ℕ) : A) ^ 3 * (6 * algebraMap ℚ A (1 / (Nat.factorial 3 : ℕ))) := by ring
    _ = _ := by rw [this, mul_one]

end QOU.PreTranscription.T3ThetaSeries
