/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination

/-!
# Golden cone of the cat map: `n` lattice points at ℓ¹-level `n` (attack C draft)

Human statement. `RL = [[2,1],[1,1]]` preserves `Q(x,y) = x² − xy − y²` (`Q_RL`). The closed cone
between its two eigenlines that contains `(1,0)` is `K = {x > 0, Q(x,y) > 0} ∪ {0}` (the eigenlines
are irrational, so they meet `ℤ²` only at `0`). On the ℓ¹ level `|x| + |y| = n ≥ 1` the points
with `x > 0` are `(n − y, y)` for `0 ≤ y < n` and `(n − t, −t)` for `0 < t < n`; we prove that
exactly `n` of them lie in `K` (`goldenLevel_eq`). The reason: `Q(n−y, y) = f(y) := n² − 3ny + y²`
and `Q(s, s−n) = −f(s)`, so the two halves count `f > 0` and `f < 0` on `0 ≤ y < n`, and `f` never
vanishes because `4f = (2y − 3n)² − 5n²` and `5n²` is not a square (`sq_ne_five_mul_sq`, descent).
Hence the generating function of `K` is `1 + Σ_{n≥1} n pⁿ = (1 − p + p²)/(1 − p)²`
(`one_sub_X_sq_mul_goldenSeries`), against `1/(1 − p)²` for `ℕ²`: the relative change is `−p·ħ_q`.

Base ring: `ℤ`, `ℕ`, `R⟦X⟧` for a commutative ring `R`. No division, no `ℝ`, no measured value.
-/

namespace QOU.MassTheory.MuonConditional.GoldenConeCount

open Finset PowerSeries

/-- The RL-invariant form. -/
def Q (x y : ℤ) : ℤ := x ^ 2 - x * y - y ^ 2

theorem Q_RL (x y : ℤ) : Q (2 * x + y) (x + y) = Q x y := by unfold Q; ring

/-- No nonzero solution of `a² = 5 b²` in `ℕ` (descent). -/
theorem sq_ne_five_mul_sq : ∀ b a : ℕ, 0 < b → a ^ 2 ≠ 5 * b ^ 2 := by
  intro b
  induction b using Nat.strong_induction_on with
  | _ b ih =>
    intro a hb h
    have h5a : 5 ∣ a := Nat.prime_five.dvd_of_dvd_pow (n := 2) ⟨b ^ 2, h⟩
    obtain ⟨c, rfl⟩ := h5a
    have h1 : b ^ 2 = 5 * c ^ 2 := by nlinarith
    have h5b : 5 ∣ b := Nat.prime_five.dvd_of_dvd_pow (n := 2) ⟨c ^ 2, h1⟩
    obtain ⟨d, rfl⟩ := h5b
    have hd : 0 < d := by omega
    have h2 : c ^ 2 = 5 * d ^ 2 := by nlinarith
    exact ih d (by omega) c hd h2

/-- `f(y) = n² − 3ny + y²` never vanishes for `n ≥ 1`. -/
theorem f_ne_zero (n : ℕ) (hn : 1 ≤ n) (y : ℤ) :
    (n : ℤ) ^ 2 - 3 * n * y + y ^ 2 ≠ 0 := by
  intro h
  have h4 : (2 * y - 3 * n) ^ 2 = 5 * (n : ℤ) ^ 2 := by linear_combination 4 * h
  have := sq_ne_five_mul_sq n (2 * y - 3 * n).natAbs (by omega)
  apply this
  have : (((2 * y - 3 * n).natAbs : ℕ) : ℤ) ^ 2 = ((5 * n ^ 2 : ℕ) : ℤ) := by
    rw [Int.natAbs_sq]; push_cast; exact h4
  exact_mod_cast this

/-- The points of `K` on the ℓ¹ level `n`, `x > 0`: the half `y ≥ 0` plus the half `y = −t < 0`. -/
def goldenLevel (n : ℕ) : ℕ :=
  ((range n).filter (fun y : ℕ => 0 < Q ((n : ℤ) - y) y)).card +
  ((Ioo 0 n).filter (fun t : ℕ => 0 < Q ((n : ℤ) - t) (-(t : ℤ)))).card

theorem goldenLevel_eq (n : ℕ) (hn : 1 ≤ n) : goldenLevel n = n := by
  unfold goldenLevel
  -- the negative half is the set `{s < n : Q(n−s, s) < 0}` under `t ↦ n − t`
  have hneg : ((Ioo 0 n).filter (fun t : ℕ => 0 < Q ((n : ℤ) - t) (-(t : ℤ)))).card =
      ((range n).filter (fun y : ℕ => ¬ 0 < Q ((n : ℤ) - y) y)).card := by
    apply Finset.card_bij' (fun t _ => n - t) (fun s _ => n - s)
    · intro t ht
      simp only [mem_filter, mem_Ioo, mem_range] at ht ⊢
      refine ⟨by omega, ?_⟩
      have e : Q ((n : ℤ) - ((n - t : ℕ) : ℤ)) ((n - t : ℕ) : ℤ) = - Q ((n : ℤ) - t) (-(t : ℤ)) := by
        rw [Nat.cast_sub (by omega)]; unfold Q; ring
      rw [e]; linarith [ht.2]
    · intro s hs
      simp only [mem_filter, mem_Ioo, mem_range] at hs ⊢
      have hs0 : s ≠ 0 := by
        rintro rfl; apply hs.2; unfold Q; push_cast
        have : (0 : ℤ) < (n : ℤ) := by exact_mod_cast hn
        nlinarith
      refine ⟨by omega, ?_⟩
      have e : Q ((n : ℤ) - ((n - s : ℕ) : ℤ)) (-((n - s : ℕ) : ℤ)) = - Q ((n : ℤ) - s) s := by
        rw [Nat.cast_sub (by omega)]; unfold Q; ring
      rw [e]
      have hne : Q ((n : ℤ) - s) s ≠ 0 := by
        have := f_ne_zero n hn s; unfold Q; intro h; apply this; linear_combination h
      have := hs.2; push_neg at this
      have : Q ((n : ℤ) - s) s < 0 := lt_of_le_of_ne this hne
      linarith
    · intro t ht; simp only [mem_filter, mem_Ioo] at ht; omega
    · intro s hs
      simp only [mem_filter, mem_range] at hs
      have hs0 : s ≠ 0 := by
        rintro rfl; apply hs.2; unfold Q; push_cast
        have : (0 : ℤ) < (n : ℤ) := by exact_mod_cast hn
        nlinarith
      omega
  rw [hneg, Finset.filter_card_add_filter_neg_card_eq_card, card_range]

/-! ## The generating function in `R⟦X⟧` (`X = p = q⁻¹`) -/

variable (R : Type*) [CommRing R]

/-- The geometric series `Σ pⁿ` (as in `MuonConeBlochMass.geomSeries`). -/
noncomputable def geomSeries : R⟦X⟧ := invUnitsSub 1

theorem one_sub_X_mul_geomSeries : (1 - X) * geomSeries R = 1 := by
  have h := invUnitsSub_mul_sub (1 : Rˣ)
  rw [mul_comm]; simpa [geomSeries] using h

/-- `C = Σ (n+1) pⁿ`, the ℕ² cone sum (as in `MuonConeBlochMass.coneSeries`). -/
noncomputable def coneSeries : R⟦X⟧ := geomSeries R * geomSeries R

theorem coeff_coneSeries (n : ℕ) : coeff n (coneSeries R) = n + 1 := by
  rw [coneSeries, coeff_mul]
  simp [geomSeries, coeff_invUnitsSub, Finset.Nat.card_antidiagonal]

theorem one_sub_X_sq_mul_coneSeries : (1 - X) ^ 2 * coneSeries R = 1 := by
  have h := one_sub_X_mul_geomSeries R
  calc (1 - X) ^ 2 * coneSeries R
      = ((1 - X) * geomSeries R) * ((1 - X) * geomSeries R) := by rw [coneSeries]; ring
    _ = 1 := by rw [h, one_mul]

/-- The golden-cone series `G = 1 + p·C`; its coefficients are `1, 1, 2, 3, …` = `goldenLevel`. -/
noncomputable def goldenSeries : R⟦X⟧ := 1 + X * coneSeries R

theorem coeff_goldenSeries_succ (n : ℕ) :
    coeff (n + 1) (goldenSeries R) = ((goldenLevel (n + 1) : ℕ) : R) := by
  rw [goldenLevel_eq (n + 1) (by omega)]
  unfold goldenSeries
  rw [map_add, coeff_one, if_neg (by omega), zero_add, coeff_succ_X_mul, coeff_coneSeries]
  push_cast; ring

theorem coeff_goldenSeries_zero : coeff 0 (goldenSeries R) = 1 := by
  simp [goldenSeries]

/-- **Golden-cone generating function.** `(1 − p)² G = 1 − p + p²` (the cyclotomic `Φ₆(p)`). -/
theorem one_sub_X_sq_mul_goldenSeries :
    (1 - X) ^ 2 * goldenSeries R = 1 - X + X ^ 2 := by
  unfold goldenSeries
  have h := one_sub_X_sq_mul_coneSeries R
  linear_combination X * h

/-- Relative to the ℕ² sum: `G = C − p·ħ_q·C`, i.e. `G/C − 1 = −p·ħ_q` exactly. -/
theorem goldenSeries_eq_cone_sub :
    goldenSeries R = coneSeries R - X * (1 - X) * coneSeries R := by
  have h := one_sub_X_sq_mul_coneSeries R
  unfold goldenSeries
  linear_combination (-1 : R⟦X⟧) * h

end QOU.MassTheory.MuonConditional.GoldenConeCount
