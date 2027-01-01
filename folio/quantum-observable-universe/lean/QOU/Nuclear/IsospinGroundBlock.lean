import QOU.Nuclear.IsospinCasimirTwist

/-!
# `QOU.Nuclear.IsospinGroundBlock` — which isospin block a nucleus occupies (gap G5)

A nucleus with `Z` protons and `N` neutrons sits in the weight space `T_z = (Z − N)/2` of
`V^{⊗n}`, `V = C²` (`n = 3A` quark strands or `n = A` nucleon strands; `2|T_z| = |Z − N|` at both
levels).  That weight space is the sum of the `U_q(sl₂)` blocks `T ≥ |T_z|`; block `T` carries the
two-row Hecke irrep `λ = (b + t, b)`, `t = 2T`, `n = 2b + t`.  Gap G5 asks which block the nucleus
occupies.  Prior work (#10954, #10965) shows the `¹⁴C` `T(T+1)` term exists only on the **lowest**
block `T = |T_z|`.  Preregistration:
`computations/probes/isospin_ground_block/preregistration.md`.

## What is proved

1. **S1, the ruled Markov state.**  The convention-D trace is the `K`-twisted trace
   (`QuarkState.OverStrandWeight.markov_z_eq_zD`); `K^{⊗n}` is a scalar on a weight space, so the
   state conditioned on `T_z` is uniform there and block `λ` has weight `f^λ`, its multiplicity.
   `twoRowMult b t` is the hook-length value of `f^{(b+t, b)}` ([fulton1997] §4.3).
   `twoRowMult_step`: `f(T+1)·(t+1)(b+t+2) = f(T)·b(t+3)` (stated with `b = c + 1`).
   `twoRowMult_step_lt_iff`: the next block up has strictly larger weight iff `t(t+3) < 2c`.
   So the lowest block is **not** the most likely block of the ruled state whenever
   `t₀(t₀+3) < 2(b₀ − 1)`: every light and mid nucleus near the valley (`¹⁴N`: `0 < 40`), but not
   strongly neutron-rich heavy ones (`²⁰⁸Pb` at `n = 624`: `2068 ≥ 578`).  Scope (b) for "the ruled
   Markov state occupies the lowest block" at those nuclei; invariant: the identity above.
2. **The twist content sum on block `k`** (second row `k`, `n` strands) is
   `twistContent n k = C(n,2) − k(n − k + 1)`, equal to the corpus content sum
   (`twistContent_eq_contentSum`), strictly decreasing in `k` on `2k ≤ n`
   (`twistContent_strictAnti`) and `≥ 0` for `n ≥ 4` (`twistContent_nonneg`).
3. **S2, conditional.**  `TwistGroundState` is a conjecture class (no instance in the corpus).  Its
   fields are the two premises of G5 that are **not** derived: (G5a) the nucleus's energy is a
   strictly increasing function of the orientation-free twist scalar `q^{2c} + q^{−2c}` (the
   ruled log-law sign, `twoRow_barSymTwist_strictMono`); (G5b) the nucleus occupies a block of
   least energy among those containing its weight (a ground-state principle, not the trace state
   of item 1).  `occupied_eq_lowest` derives from them that the occupied block is the lowest,
   `T = |T_z|`.  `lowest_minimises_twistScalar` shows the two fields are compatible.

## What is NOT proved

* G5a and G5b themselves.  Item 1 shows G5b is not the ruled trace state; whether a nucleus is a
  ground state or a trace state is a ruling, not a theorem.
* The thermal interpolation `p_T ∝ f^λ s_T^{−b}` between the two (probe only, `b*` reported).
* Anything about energies in MeV.  No measured value appears.

Refs: [fulton1997] §4.3 (hook length formula); [ram1997] (3.20), Theorem 3.22 (via `IsospinCasimirTwist`).
-/

namespace QOU.Nuclear.IsospinGroundBlock

open QOU.Nuclear.IsospinCasimirTwist
open QOU.SchurWeyl

/-! ## 1. S1: block multiplicities of the ruled Markov state -/

/-- Hook-length value of the multiplicity `f^λ` of the two-row block `λ = (b + t, b)`
(`n = 2b + t` strands, `t = 2T`). -/
def twoRowMult (b t : ℕ) : ℚ := (Nat.choose (2 * b + t) b : ℚ) * (t + 1) / (b + t + 1)

theorem twoRowMult_pos (b t : ℕ) : 0 < twoRowMult b t := by
  unfold twoRowMult
  have : (0 : ℚ) < Nat.choose (2 * b + t) b := by exact_mod_cast Nat.choose_pos (by omega)
  positivity

/-- One step up the isospin ladder at fixed `n`: block `(c+1+t, c+1)` to `(c+t+2, c)`. -/
theorem twoRowMult_step (c t : ℕ) :
    twoRowMult c (t + 2) * ((t + 1) * (c + t + 3))
      = twoRowMult (c + 1) t * ((c + 1) * (t + 3)) := by
  have hn : 2 * (c + 1) + t = 2 * c + (t + 2) := by ring
  have key : (Nat.choose (2 * c + (t + 2)) (c + 1) : ℚ) * (c + 1)
      = (Nat.choose (2 * c + (t + 2)) c : ℚ) * (c + t + 2) := by
    have h := Nat.choose_succ_right_eq (2 * c + (t + 2)) c
    have hsub : 2 * c + (t + 2) - c = c + t + 2 := by omega
    rw [hsub] at h
    exact_mod_cast h
  unfold twoRowMult
  rw [hn]
  have h1 : ((c : ℚ) + ((t + 2 : ℕ) : ℚ) + 1) ≠ 0 := by positivity
  have h2 : (((c + 1 : ℕ) : ℚ) + (t : ℚ) + 1) ≠ 0 := by positivity
  rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_eq_div_iff h1 h2]
  push_cast at key ⊢
  linear_combination (-(((t : ℚ) + 1) * (t + 3) * (c + t + 3))) * key

/-- The next block up has strictly larger multiplicity iff `t(t+3) < 2c`. -/
theorem twoRowMult_step_lt_iff (c t : ℕ) :
    twoRowMult (c + 1) t < twoRowMult c (t + 2) ↔ t * (t + 3) < 2 * c := by
  have hs := twoRowMult_step c t
  have hM := twoRowMult_pos (c + 1) t
  have hM' := twoRowMult_pos c (t + 2)
  have hX : (0 : ℚ) < ((t : ℚ) + 1) * (c + t + 3) := by positivity
  constructor
  · intro hlt
    have : twoRowMult (c + 1) t * (((t : ℚ) + 1) * (c + t + 3))
        < twoRowMult (c + 1) t * (((c : ℚ) + 1) * (t + 3)) := by
      rw [← hs]; exact mul_lt_mul_of_pos_right hlt hX
    have hXY := lt_of_mul_lt_mul_left this hM.le
    have : ((t * (t + 3) : ℕ) : ℚ) < ((2 * c : ℕ) : ℚ) := by push_cast; nlinarith
    exact_mod_cast this
  · intro h
    have h' : ((t : ℚ)) * (t + 3) < 2 * c := by exact_mod_cast h
    have hXY : ((t : ℚ) + 1) * (c + t + 3) < ((c : ℚ) + 1) * (t + 3) := by nlinarith
    by_contra hge
    push_neg at hge
    have := mul_le_mul_of_nonneg_right hge hX.le
    rw [hs] at this
    have := mul_lt_mul_of_pos_left hXY hM
    linarith

/-- `¹⁴N` at the quark level (`n = 42`, `T_z = 0`: lowest block `b = 21`, `t = 0`): the `T = 1`
block outweighs the `T = 0` block in the ruled Markov state. -/
theorem n14_markov_lowest_not_mode : twoRowMult 21 0 < twoRowMult 20 2 :=
  (twoRowMult_step_lt_iff 20 0).mpr (by norm_num)

/-- `²⁰⁸Pb` at the quark level (`n = 624`, `2|T_z| = 44`, `b = 290`): the first step up falls. -/
theorem pb208_markov_first_step_falls : ¬ twoRowMult 290 44 < twoRowMult 289 46 := by
  rw [twoRowMult_step_lt_iff]; norm_num

/-! ## 2. The twist content sum on the block with second row `k` -/

/-- Content sum of the two-row block `(n − k, k)`: `C(n,2) − k(n − k + 1)`. -/
def twistContent (n k : ℕ) : ℤ := (Nat.choose n 2 : ℤ) - k * ((n : ℤ) - k + 1)

theorem two_mul_choose_two (n : ℕ) : 2 * (Nat.choose n 2 : ℤ) = n * ((n : ℤ) - 1) := by
  have h : 2 * Nat.choose n 2 = n * (n - 1) := by
    rw [Nat.choose_two_right]; exact Nat.mul_div_cancel' (Nat.even_mul_pred_self n).two_dvd
  rcases n with _ | n
  · simp
  · have h' : ((2 * Nat.choose (n + 1) 2 : ℕ) : ℤ) = (((n + 1) * n : ℕ) : ℤ) := by
      rw [h]; simp
    push_cast at h' ⊢
    linarith

/-- Bridge to the corpus content sum of `IsospinCasimirTwist`. -/
theorem twistContent_eq_contentSum {m k : ℕ} (h : k ≤ m) :
    twistContent (m + k) k = ∑ c ∈ (twoRow m k h).cells, cellContent c := by
  have h4 := four_contentSum_twoRow h
  have h2 := two_mul_choose_two (m + k)
  unfold twistContent
  push_cast at h2 ⊢
  nlinarith [h4, h2]

theorem twistContent_strictAnti {n k k' : ℕ} (hk : k < k') (hk' : 2 * k' ≤ n) :
    twistContent n k' < twistContent n k := by
  unfold twistContent
  have : (k : ℤ) < k' := by exact_mod_cast hk
  have : 2 * (k' : ℤ) ≤ n := by exact_mod_cast hk'
  nlinarith

theorem twistContent_nonneg {n k : ℕ} (hn : 4 ≤ n) (hk : 2 * k ≤ n) : 0 ≤ twistContent n k := by
  have h2 := two_mul_choose_two n
  unfold twistContent
  have hn' : (4 : ℤ) ≤ n := by exact_mod_cast hn
  have hk' : 2 * (k : ℤ) ≤ n := by exact_mod_cast hk
  have hk0 : (0 : ℤ) ≤ k := by positivity
  nlinarith

/-- The orientation-free twist scalar on block `(n − k, k)` for a unit `q : Rˣ`. -/
def twistScalar {R : Type*} [CommRing R] (q : Rˣ) (n k : ℕ) : R :=
  ((q ^ (2 * twistContent n k) : Rˣ) : R) + ((q ^ (-(2 * twistContent n k)) : Rˣ) : R)

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private theorem zpow_unit_add_inv_strictMono (q : Rˣ) (hq : 1 < (q : R)) {a b : ℤ}
    (ha : 0 ≤ a) (hab : a < b) :
    ((q ^ a : Rˣ) : R) + ((q ^ (-a) : Rˣ) : R) < ((q ^ b : Rˣ) : R) + ((q ^ (-b) : Rˣ) : R) := by
  have hb0 : 0 ≤ b := ha.trans hab.le
  lift a to ℕ using ha
  lift b to ℕ using hb0
  have hab' : a < b := Int.ofNat_lt.mp hab
  have hq0 : (0 : R) < (q : R) := zero_lt_one.trans hq
  have hqi0 : (0 : R) < ((q⁻¹ : Rˣ) : R) := by
    by_contra hle
    push Not at hle
    have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one] at hmul
    exact absurd hmul (not_le.mpr zero_lt_one)
  have hpa : ((q ^ (a : ℤ) : Rˣ) : R) = (q : R) ^ a := by simp
  have hpb : ((q ^ (b : ℤ) : Rˣ) : R) = (q : R) ^ b := by simp
  have hna : ((q ^ (-(a : ℤ)) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ a := by
    rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
  have hnb : ((q ^ (-(b : ℤ)) : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) ^ b := by
    rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
  rw [hpa, hpb, hna, hnb]
  have hgt : (q : R) ^ a < (q : R) ^ b := pow_lt_pow_right₀ hq hab'
  have hpos_sum : 0 < b + a := by omega
  have hgt1 : 1 < (q : R) ^ (b + a) := one_lt_pow₀ hq (by omega)
  have hinv_lt : ((q⁻¹ : Rˣ) : R) ^ (b + a) < 1 := by
    have hprod : (q : R) ^ (b + a) * ((q⁻¹ : Rˣ) : R) ^ (b + a) = 1 := by
      rw [← mul_pow, ← Units.val_mul, mul_inv_cancel, Units.val_one, one_pow]
    nlinarith [pow_pos hqi0 (b + a)]
  have hfac : ((q : R) ^ b + ((q⁻¹ : Rˣ) : R) ^ b) - ((q : R) ^ a + ((q⁻¹ : Rˣ) : R) ^ a) =
      ((q : R) ^ b - (q : R) ^ a) * (1 - ((q⁻¹ : Rˣ) : R) ^ (b + a)) := by
    have hmul_b : (q : R) ^ b * ((q⁻¹ : Rˣ) : R) ^ (b + a) = ((q⁻¹ : Rˣ) : R) ^ a := by
      rw [pow_add, ← mul_assoc, ← mul_pow, ← Units.val_mul, mul_inv_cancel, Units.val_one,
        one_pow, one_mul]
    have hmul_a : (q : R) ^ a * ((q⁻¹ : Rˣ) : R) ^ (b + a) = ((q⁻¹ : Rˣ) : R) ^ b := by
      rw [add_comm b a, pow_add, ← mul_assoc, ← mul_pow, ← Units.val_mul, mul_inv_cancel,
        Units.val_one, one_pow, one_mul]
    linear_combination hmul_b - hmul_a
  have hdiff : 0 < ((q : R) ^ b - (q : R) ^ a) * (1 - ((q⁻¹ : Rˣ) : R) ^ (b + a)) :=
    mul_pos (sub_pos.mpr hgt) (sub_pos.mpr hinv_lt)
  linarith

/-- For `q > 1` and `n ≥ 4`, the twist scalar strictly falls as the second row grows, i.e. it
strictly rises with `T`. -/
theorem twistScalar_strictAnti (q : Rˣ) (hq : 1 < (q : R)) {n k k' : ℕ} (hn : 4 ≤ n) (hk : k < k')
    (hk' : 2 * k' ≤ n) : twistScalar q n k' < twistScalar q n k :=
  zpow_unit_add_inv_strictMono q hq
    (mul_nonneg (by norm_num) (twistContent_nonneg hn hk'))
    (by have := twistContent_strictAnti hk hk'; omega)

/-! ## 3. S2: the ground-state principle, as a conjecture class -/

/-- **Conjecture class (no instance in the corpus).**  The two underived premises of G5.
`energy n k` is the nucleus's energy if it sits in the block with second row `k` at `n` strands;
`occupied n t₀` is the second row of the block it occupies when `2|T_z| = t₀`. -/
class TwistGroundState (q : Rˣ) where
  energy : ℕ → ℕ → R
  occupied : ℕ → ℕ → ℕ
  /-- G5a: the energy rises strictly with the orientation-free twist scalar (the nuclear operator
  contains `Φ + Φ⁻¹`, read with the ruled log-law sign). -/
  energy_twist : ∀ n k k', twistScalar q n k < twistScalar q n k' → energy n k < energy n k'
  /-- The occupied block contains the weight `T_z`. -/
  occupied_admissible : ∀ n t₀, t₀ ≤ n → occupied n t₀ ≤ (n - t₀) / 2
  /-- G5b: the nucleus is a ground state of its weight space (not the trace state). -/
  occupied_least : ∀ n t₀ k, t₀ ≤ n → k ≤ (n - t₀) / 2 → energy n (occupied n t₀) ≤ energy n k

/-- **Conditional on `TwistGroundState`:** the occupied block is the lowest one, `T = |T_z|`. -/
theorem occupied_eq_lowest (q : Rˣ) (hq : 1 < (q : R)) [G : TwistGroundState q] {n t₀ : ℕ}
    (hn : 4 ≤ n) (ht : t₀ ≤ n) : G.occupied n t₀ = (n - t₀) / 2 := by
  have hadm := G.occupied_admissible n t₀ ht
  by_contra hne
  have hlt : G.occupied n t₀ < (n - t₀) / 2 := lt_of_le_of_ne hadm hne
  have hk' : 2 * ((n - t₀) / 2) ≤ n := by omega
  have hs := twistScalar_strictAnti q hq hn hlt hk'
  have hE := G.energy_twist n _ _ hs
  have := G.occupied_least n t₀ ((n - t₀) / 2) ht le_rfl
  exact absurd this (not_le.mpr hE)

/-- The lowest block minimises the twist scalar over every block containing the weight, so the
two premises of `TwistGroundState` are compatible (take `energy = twistScalar`, `occupied` =
lowest).  This is a consistency check on the class, not an instance for nuclei. -/
theorem lowest_minimises_twistScalar (q : Rˣ) (hq : 1 < (q : R)) :
    ∀ n t₀ k, 4 ≤ n → t₀ ≤ n → k ≤ (n - t₀) / 2 →
      twistScalar q n ((n - t₀) / 2) ≤ twistScalar q n k := by
  intro n t₀ k hn _ hk
  rcases lt_or_eq_of_le hk with h | h
  · exact (twistScalar_strictAnti q hq hn h (by omega)).le
  · rw [h]

end QOU.Nuclear.IsospinGroundBlock
