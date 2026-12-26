import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# `QOU.Nuclear.LatticeBandFermiLevel` — the gas Fermi energy is too high for the lattice band

Bean `qou-v0gn`. The spacing conjecture reads `ε` from a free gas at the density of the
face-centred cubic sites, one nucleon per site. On those sites the hop that is free at long
wavelength gives the levels `t·(12 − λ_i)`, where the `λ_i` are the eigenvalues of the
neighbour sum. They have `Σ λ_i = 0` (no site is its own neighbour) and `Σ λ_i² = 12·n`
(twelve neighbours); `QOU.Transcendental.Nuclear.LatticeBandMoments` proves both on a finite
periodic lattice.

* `fermi_le_of_quarter`: one nucleon per site with four spin-isospin states fills a quarter of the
  levels. Then the Fermi energy is at most `14·t`.
* `gas_gt`: the gas value `y` at the same density has `y³ = 36·π⁴·t³`, so `y > 14·t` as `π ≥ 3`.
* `gas_not_fermi_level`: the gas value is not a Fermi level of the band.

The `λ_i` are hypotheses here, over any ordered commutative ring. No measured value.
-/

namespace QOU.Nuclear.LatticeBandFermiLevel

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {ι : Type*} [Fintype ι]

/-- If at most a quarter of the levels `t·(12 − λ_i)` lie strictly below `ε`, then `ε ≤ 14·t`. -/
theorem fermi_le_of_quarter [Nonempty ι] (lam : ι → R) (t ε : R) (ht : 0 < t)
    (h1 : ∑ i, lam i = 0) (h2 : ∑ i, lam i ^ 2 = 12 * (Fintype.card ι : R))
    (hq : 4 * #{i | t * (12 - lam i) < ε} ≤ Fintype.card ι) : ε ≤ 14 * t := by
  by_contra hε
  rw [not_le] at hε
  set S : Finset ι := {i | ¬ t * (12 - lam i) < ε} with hS
  have hcard : #{i | t * (12 - lam i) < ε} + #S = Fintype.card ι := by
    rw [hS, filter_card_add_filter_neg_card_eq_card, card_univ]
  have hn : 0 < Fintype.card ι := Fintype.card_pos
  have hne : S.Nonempty := card_pos.mp (by omega)
  have hbig : ∀ i ∈ S, 64 < (lam i - 6) ^ 2 := by
    intro i hi
    have h : ε ≤ t * (12 - lam i) := not_lt.mp (mem_filter.mp hi).2
    have h' : t * 14 < t * (12 - lam i) := by linarith
    have h'' : 14 < 12 - lam i := lt_of_mul_lt_mul_left h' ht.le
    nlinarith
  have hsum : ∑ i, (lam i - 6) ^ 2 = 48 * (Fintype.card ι : R) := by
    have e : ∀ i, (lam i - 6) ^ 2 = lam i ^ 2 - 12 * lam i + 36 := fun i => by ring
    simp only [e, sum_add_distrib, sum_sub_distrib, ← mul_sum, h1, h2, sum_const, card_univ,
      nsmul_eq_mul]
    ring
  have hlt : 64 * (#S : R) < 48 * (Fintype.card ι : R) := by
    calc 64 * (#S : R) = ∑ _i ∈ S, (64 : R) := by rw [sum_const, nsmul_eq_mul]; ring
      _ < ∑ i ∈ S, (lam i - 6) ^ 2 := sum_lt_sum_of_nonempty hne hbig
      _ ≤ ∑ i, (lam i - 6) ^ 2 :=
          sum_le_sum_of_subset_of_nonneg (subset_univ _) fun _ _ _ => sq_nonneg _
      _ = _ := hsum
  have : 64 * #S < 48 * Fintype.card ι := by exact_mod_cast hlt
  omega

/-- The gas Fermi energy at one nucleon per site is above `14·t`. With `t = ħ²/(4 m d²)`, density
`√2/d³` and four states per momentum, `y = 2·t·(k_F d)²` and `(k_F d)³ = 3π²/√2`. -/
theorem gas_gt {p t y : R} (hp : 3 ≤ p) (ht : 0 < t) (hy : y ^ 3 = 36 * p ^ 4 * t ^ 3) :
    14 * t < y := by
  by_contra h
  have h3 : y ^ 3 ≤ (14 * t) ^ 3 :=
    (Odd.strictMono_pow (by decide : Odd 3)).monotone (not_lt.mp h)
  have hp4 : (3 : R) ^ 4 ≤ p ^ 4 := pow_le_pow_left₀ (by norm_num) hp 4
  have ht3 : 0 < t ^ 3 := pow_pos ht 3
  have := mul_le_mul_of_nonneg_right hp4 ht3.le
  rw [hy] at h3
  nlinarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The momentum form of the gas value: `y = 2·t·x²` with `x³·s = 3·p²`, `s² = 2`, gives
`y³ = 36·p⁴·t³`. -/
theorem gas_cube {p t y x s : R} (hs : s ^ 2 = 2) (hx : x ^ 3 * s = 3 * p ^ 2)
    (hy : y = 2 * t * x ^ 2) : y ^ 3 = 36 * p ^ 4 * t ^ 3 := by
  have h : x ^ 6 * s ^ 2 = 9 * p ^ 4 := by linear_combination (x ^ 3 * s + 3 * p ^ 2) * hx
  rw [hs] at h
  rw [hy]; linear_combination 4 * t ^ 3 * h

/-- **The gas value is not the Fermi level of the lattice it is taken from:** more than a quarter
of the levels lie strictly below it. -/
theorem gas_not_fermi_level [Nonempty ι] (lam : ι → R) {p t y : R} (ht : 0 < t) (hp : 3 ≤ p)
    (h1 : ∑ i, lam i = 0) (h2 : ∑ i, lam i ^ 2 = 12 * (Fintype.card ι : R))
    (hy : y ^ 3 = 36 * p ^ 4 * t ^ 3) :
    Fintype.card ι < 4 * #{i | t * (12 - lam i) < y} := by
  by_contra h
  exact absurd (fermi_le_of_quarter lam t y ht h1 h2 (not_lt.mp h)) (not_le.mpr (gas_gt hp ht hy))

end QOU.Nuclear.LatticeBandFermiLevel
