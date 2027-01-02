import QOU.Observations.BohrModel

/-!
# Length and clock in the Bohr model

Ref: [leitner2026] `prop:bohr-model-from-scale-balance` (levels and radii) and `prop:super-time-square`
(the twist of the label `a` is `u ^ (a (a + 2))`, where `u ^ 2 = q`). With `n = a + 1` the exponent is `n ^ 2 - 1`.

* `radius_in_ticks`: if the twist of level `n` is `u ^ k`, then `r_n = (1 + k) r_1`. So the radius grows by the
  same length for each power of `u`.
* `time_in_ticks`: with the same `k`, `E_1 = (1 + k) E_n`. So the time `ħ / |E_n|` grows in the same way.
* `length_times_energy`: `2 r_n E_n = -κ` for every level. The kinetic coefficient `τ`, and with it the mass,
  drops out. Length over time is therefore one number for all levels, and it is the strength `κ` itself.
* `length_times_energy_scales`: two balances with different `τ` and the same `κ` have the same product.

Not claimed: a value of `κ`, or that the label `a` of the clock and the level of hydrogen are the same thing.
That reading is a premise of the paper (`rem:bohr-model-closure`).
-/

namespace QOU.Observations.HydrogenLengthAndClock

open QOU.Observations.BohrModel

variable {K : Type*} [CommRing K]

/-- The exponent of the twist of level `n`, read off when the powers of `u` are different. -/
lemma exponent_eq {G : Type*} [Monoid G] (u : G) (hu : Function.Injective fun k : ℕ => u ^ k)
    {n k : ℕ} (hn : 1 ≤ n) (h : u ^ (n ^ 2 - 1) = u ^ k) : n ^ 2 = 1 + k := by
  have h1 : n ^ 2 - 1 = k := hu h
  have h2 : 1 ≤ n ^ 2 := Nat.one_le_pow _ _ hn
  omega

/-- **The radius in ticks of the clock.** -/
theorem radius_in_ticks {G : Type*} [Monoid G] (u : G) (hu : Function.Injective fun k : ℕ => u ^ k)
    (τ κ : K) {n k : ℕ} (hn : 1 ≤ n) (h : u ^ (n ^ 2 - 1) = u ^ k) :
    bohrRadius τ κ n = (1 + (k : K)) * bohrRadius τ κ 1 := by
  rw [bohr_radius_scaling τ κ n]
  have := exponent_eq u hu hn h
  have h' : (n : K) ^ 2 = 1 + k := by exact_mod_cast congrArg (Nat.cast : ℕ → K) this
  rw [h']

/-- **The energy in ticks of the clock.** -/
theorem time_in_ticks {G : Type*} [Monoid G] (u : G) (hu : Function.Injective fun k : ℕ => u ^ k)
    (τ κ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ) {n k : ℕ} (hn : 1 ≤ n) (hnu : IsUnit (n : K))
    (h : u ^ (n ^ 2 - 1) = u ^ k) :
    bohrLevel τ κ 1 = (1 + (k : K)) * bohrLevel τ κ n := by
  rw [← bohr_level_ladder τ κ h2 hτ n hnu]
  have := exponent_eq u hu hn h
  have h' : (n : K) ^ 2 = 1 + k := by exact_mod_cast congrArg (Nat.cast : ℕ → K) this
  rw [h']

/-- **Length times energy is half the strength, on every level, whatever the mass.** -/
theorem length_times_energy (τ κ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ) (hκ : IsUnit κ) (n : ℕ)
    (hnu : IsUnit (n : K)) : 2 * (bohrRadius τ κ n * bohrLevel τ κ n) = -κ := by
  have hr := bohr_radius_cleared τ κ hκ n
  have hl := bohr_level_cleared τ κ h2 hτ n hnu
  refine hκ.mul_left_cancel ?_
  linear_combination 2 * bohrLevel τ κ n * hr + hl

/-- Two balances with the same strength and different kinetic coefficients. -/
theorem length_times_energy_scales (τ τ' κ : K) (h2 : IsUnit (2 : K)) (hτ : IsUnit τ)
    (hτ' : IsUnit τ') (hκ : IsUnit κ) (m n : ℕ) (hm : IsUnit (m : K)) (hn : IsUnit (n : K)) :
    bohrRadius τ κ m * bohrLevel τ κ m = bohrRadius τ' κ n * bohrLevel τ' κ n :=
  h2.mul_left_cancel ((length_times_energy τ κ h2 hτ hκ m hm).trans
    (length_times_energy τ' κ h2 hτ' hκ n hn).symm)

end QOU.Observations.HydrogenLengthAndClock
