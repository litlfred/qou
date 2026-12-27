/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.HeckeSandwichReduces
import Mathlib.Tactic

/-!
# The bond that closes a cycle of any length: its defect is `zinv^t (1 + h z − z²)`

Bean `qou-iqgk`, companion to `QOU.Nuclear.BondShareTreeVsCycle`. Probe, preregistered
(amendment 1): `computations/probes/bond_share_tree_vs_cycle/probe_cycles.py`.

On `t + 2` strands take the path `P = g 0 · g 1 ⋯ g t` (bonds between neighbouring strands)
and the bond `C = v⁻¹ · g t · v` from the first strand to the last, with
`v = g (t−1) ⋯ g 0` and `v⁻¹ = ginv 0 ⋯ ginv (t−1)`. `C` is the letter that gives every
tree its factor `z` (`BondShareTreeVsCycle.tr_bond_fresh`); here it closes a cycle of length
`t + 2`, and

    tr (P · C) − z · tr P = zinv ^ t · (1 + h z − z²)        (`tr_close_cycle_length`)

for every Markov trace on a braided tower with `g m ² = h g m + 1`. With `h = q − q⁻¹` the
last factor is `−(z − q)(z + q⁻¹)`. Each extra edge of the cycle multiplies the defect by
`zinv`; relative to the tree value `z^(t+2)` it multiplies by `zinv / z`, which is `q⁻⁴` at
the corpus parameter `(q² + 1) z = q³`. So for `q > 1` the defect shrinks geometrically with
the cycle's length, for `q < 1` it grows, and at `q = 1` it is constant. Ring-first, no
division.
-/

namespace QOU.Nuclear.BondShareCycleLength

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- `asc a k = g a · g (a+1) ⋯ g (a+k−1)`. -/
def asc (a : ℕ) : ℕ → A
  | 0 => 1
  | k + 1 => asc a k * T.g (a + k)

/-- `desc a k = g (a+k−1) ⋯ g a`. -/
def desc (a : ℕ) : ℕ → A
  | 0 => 1
  | k + 1 => T.g (a + k) * desc a k

/-- `iasc a k = ginv a ⋯ ginv (a+k−1)`, the inverse of `desc a k`. -/
def iasc (a : ℕ) : ℕ → A
  | 0 => 1
  | k + 1 => iasc a k * T.ginv (a + k)

theorem iasc_mul_desc (a : ℕ) : ∀ k, iasc T a k * desc T a k = 1
  | 0 => by simp [iasc, desc]
  | k + 1 => by
      simp only [iasc, desc]
      rw [show iasc T a k * T.ginv (a + k) * (T.g (a + k) * desc T a k)
          = iasc T a k * (T.ginv (a + k) * T.g (a + k)) * desc T a k by noncomm_ring,
        T.ginv_mul, mul_one, iasc_mul_desc a k]

theorem gen_mem_of_le {i n : ℕ} (h : i + 1 ≤ n) : T.g i ∈ T.H n := T.H_mono h (T.g_mem i)

theorem ginv_mem_of_le {i n : ℕ} (h : i + 1 ≤ n) : T.ginv i ∈ T.H n :=
  T.H_mono h (T.ginv_mem i)

theorem asc_mem (a : ℕ) : ∀ k, asc T a k ∈ T.H (a + k)
  | 0 => by simp [asc]
  | k + 1 => mul_mem (T.H_mono (by omega) (asc_mem a k)) (gen_mem_of_le T (by omega))

theorem desc_mem (a : ℕ) : ∀ k, desc T a k ∈ T.H (a + k)
  | 0 => by simp [desc]
  | k + 1 => mul_mem (gen_mem_of_le T (by omega)) (T.H_mono (by omega) (desc_mem a k))

theorem iasc_mem (a : ℕ) : ∀ k, iasc T a k ∈ T.H (a + k)
  | 0 => by simp [iasc]
  | k + 1 => mul_mem (T.H_mono (by omega) (iasc_mem a k)) (ginv_mem_of_le T (by omega))

theorem asc_add (a k : ℕ) : ∀ l, asc T a (k + l) = asc T a k * asc T (a + k) l
  | 0 => by simp [asc]
  | l + 1 => by
      rw [show k + (l + 1) = (k + l) + 1 by omega]
      simp only [asc]
      rw [asc_add a k l, mul_assoc, show a + (k + l) = a + k + l by omega]

/-- The Markov rule along an ascending word: `tr (asc 0 n) = z ^ n`. -/
theorem tr_asc : ∀ n, T.tr (asc T 0 n) = T.z ^ n
  | 0 => by simp [asc, T.tr_one]
  | n + 1 => by
      simp only [asc, zero_add]
      rw [T.markov n _ (by simpa using asc_mem T 0 n), tr_asc n, pow_succ, mul_comm]

section Braided

variable [hbt : BraidedTower T]

/-- A generator far above an ascending word commutes with it. -/
theorem gen_comm_asc_above (a m : ℕ) : ∀ k, a + k < m → T.g m * asc T a k = asc T a k * T.g m
  | 0, _ => by simp [asc]
  | k + 1, h => by
      simp only [asc]
      rw [← mul_assoc, gen_comm_asc_above a m k (by omega), mul_assoc,
        hbt.far m (a + k) (by omega), mul_assoc]

/-- A generator far below an ascending word commutes with it. -/
theorem gen_comm_asc_below (a m : ℕ) : ∀ k, m + 1 < a → T.g m * asc T a k = asc T a k * T.g m
  | 0, _ => by simp [asc]
  | k + 1, h => by
      simp only [asc]
      rw [← mul_assoc, gen_comm_asc_below a m k h, mul_assoc,
        ← hbt.far (a + k) m (by omega), mul_assoc]

/-- **The shift.** The ascending word moves each generator below its top up by one:
`asc 0 n · g j = g (j+1) · asc 0 n` for `j + 1 < n`. -/
theorem asc_mul_gen (n j : ℕ) (hj : j + 1 < n) :
    asc T 0 n * T.g j = T.g (j + 1) * asc T 0 n := by
  obtain ⟨r, rfl⟩ : ∃ r, n = j + 2 + r := ⟨n - (j + 2), by omega⟩
  rw [asc_add T 0 (j + 2) r, zero_add]
  have hlow : asc T 0 (j + 2) = asc T 0 j * T.g j * T.g (j + 1) := by
    simp only [asc, zero_add]
  have hc : T.g j * asc T (j + 2) r = asc T (j + 2) r * T.g j :=
    gen_comm_asc_below T (j + 2) j r (by omega)
  have hc2 : T.g (j + 1) * asc T 0 j = asc T 0 j * T.g (j + 1) :=
    gen_comm_asc_above T 0 (j + 1) j (by omega)
  rw [hlow, mul_assoc (asc T 0 j * T.g j * T.g (j + 1)), ← hc]
  calc asc T 0 j * T.g j * T.g (j + 1) * (T.g j * asc T (j + 2) r)
      = asc T 0 j * (T.g j * T.g (j + 1) * T.g j) * asc T (j + 2) r := by noncomm_ring
    _ = asc T 0 j * (T.g (j + 1) * T.g j * T.g (j + 1)) * asc T (j + 2) r := by
        rw [hbt.braid j]
    _ = (T.g (j + 1) * asc T 0 j) * T.g j * T.g (j + 1) * asc T (j + 2) r := by
        rw [hc2]; noncomm_ring
    _ = T.g (j + 1) * (asc T 0 j * T.g j * T.g (j + 1) * asc T (j + 2) r) := by noncomm_ring

theorem asc_mul_ginv (n j : ℕ) (hj : j + 1 < n) :
    asc T 0 n * T.ginv j = T.ginv (j + 1) * asc T 0 n := by
  have h := asc_mul_gen T n j hj
  calc asc T 0 n * T.ginv j
      = T.ginv (j + 1) * (T.g (j + 1) * asc T 0 n) * T.ginv j := by
        rw [← mul_assoc, T.ginv_mul, one_mul]
    _ = T.ginv (j + 1) * (asc T 0 n * T.g j) * T.ginv j := by rw [h]
    _ = T.ginv (j + 1) * asc T 0 n * (T.g j * T.ginv j) := by noncomm_ring
    _ = T.ginv (j + 1) * asc T 0 n := by rw [T.mul_ginv, mul_one]

theorem asc_mul_iasc (n a : ℕ) : ∀ k, a + k < n →
    asc T 0 n * iasc T a k = iasc T (a + 1) k * asc T 0 n
  | 0, _ => by simp [iasc]
  | k + 1, h => by
      simp only [iasc]
      rw [← mul_assoc, asc_mul_iasc n a k (by omega), mul_assoc,
        asc_mul_ginv T n (a + k) (by omega), ← mul_assoc,
        show a + 1 + k = a + k + 1 by omega]

theorem asc_mul_desc (n a : ℕ) : ∀ k, a + k < n →
    asc T 0 n * desc T a k = desc T (a + 1) k * asc T 0 n
  | 0, _ => by simp [desc]
  | k + 1, h => by
      simp only [desc]
      rw [← mul_assoc, asc_mul_gen T n (a + k) (by omega), mul_assoc,
        asc_mul_desc n a k (by omega), ← mul_assoc,
        show a + 1 + k = a + k + 1 by omega]

/-- The rotated cycle word `X t = tr (asc 0 t · g t · g t · desc 0 t · iasc 1 t)`. -/
def X (t : ℕ) : R := T.tr (asc T 0 t * T.g t * T.g t * desc T 0 t * iasc T 1 t)

/-- **The closing bond's trace is the rotated word.** -/
theorem tr_path_close (t : ℕ) :
    T.tr (asc T 0 (t + 1) * (iasc T 0 t * T.g t * desc T 0 t)) = X T t := by
  have hsh : asc T 0 (t + 1) * iasc T 0 t = iasc T 1 t * asc T 0 (t + 1) := by
    simpa using asc_mul_iasc T (t + 1) 0 t (by omega)
  rw [show asc T 0 (t + 1) * (iasc T 0 t * T.g t * desc T 0 t)
      = (asc T 0 (t + 1) * iasc T 0 t) * (T.g t * desc T 0 t) by noncomm_ring, hsh,
    mul_assoc, T.tr_mul_comm]
  unfold X
  congr 1
  simp only [asc, zero_add]
  noncomm_ring

variable {h : R} (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
include hq

/-- One more edge: `X (t+1) = h z^(t+2) + zinv · X t`. -/
theorem X_succ (t : ℕ) : X T (t + 1) = h * T.z ^ (t + 2) + T.zinv * X T t := by
  unfold X
  have hgg : asc T 0 (t + 1) * T.g (t + 1) * T.g (t + 1)
      = h • (asc T 0 (t + 1) * T.g (t + 1)) + asc T 0 (t + 1) := by
    rw [mul_assoc, hq, mul_add, mul_smul_comm, mul_one]
  rw [hgg, add_mul, add_mul, map_add, smul_mul_assoc, smul_mul_assoc, map_smul, smul_eq_mul]
  congr 1
  · -- the term with one more generator collapses to the ascending word
    have hA : asc T 0 (t + 1) * T.g (t + 1) = asc T 0 (t + 2) := by simp [asc]
    have hd : asc T 0 (t + 2) * desc T 0 (t + 1) = desc T 1 (t + 1) * asc T 0 (t + 2) := by
      simpa using asc_mul_desc T (t + 2) 0 (t + 1) (by omega)
    rw [hA, hd, mul_assoc, T.tr_mul_comm, mul_assoc, iasc_mul_desc, mul_one, tr_asc]
  · -- the other term: the top letter is `ginv (t+1)`, so Markov applies
    have hsplit : asc T 0 (t + 1) * desc T 0 (t + 1) * iasc T 1 (t + 1)
        = (asc T 0 t * T.g t * T.g t * desc T 0 t * iasc T 1 t) * T.ginv (t + 1) := by
      simp only [asc, desc, iasc, zero_add, show 1 + t = t + 1 by omega]
      noncomm_ring
    have hmem : asc T 0 t * T.g t * T.g t * desc T 0 t * iasc T 1 t ∈ T.H (t + 1) := by
      refine mul_mem (mul_mem (mul_mem (mul_mem ?_ ?_) ?_) ?_) ?_
      · have hm := asc_mem T 0 t; rw [zero_add] at hm; exact T.H_mono (by omega : t ≤ t + 1) hm
      · exact gen_mem_of_le T le_rfl
      · exact gen_mem_of_le T le_rfl
      · have hm := desc_mem T 0 t; rw [zero_add] at hm; exact T.H_mono (by omega : t ≤ t + 1) hm
      · simpa [add_comm] using iasc_mem T 1 t
    rw [hsplit, T.markov_inv (t + 1) _ hmem]

omit hbt in
theorem X_zero : X T 0 = h * T.z + 1 := by
  unfold X
  simp only [asc, desc, iasc, one_mul, mul_one]
  rw [hq, map_add, map_smul, T.tr_gen, T.tr_one, smul_eq_mul]

/-- **Closed form of the cycle defect.** `X t − z^(t+2) = zinv^t (1 + h z − z²)`. -/
theorem X_sub_pow (t : ℕ) : X T t - T.z ^ (t + 2) = T.zinv ^ t * (1 + h * T.z - T.z ^ 2) := by
  have hz : T.zinv = T.z - h := T.markovParam_inv_eq_sub 0 h (hq 0)
  induction t with
  | zero => rw [X_zero T hq]; ring
  | succ t ih =>
      rw [X_succ T hq, pow_succ T.zinv t, show T.zinv ^ t * T.zinv * (1 + h * T.z - T.z ^ 2)
        = T.zinv * (T.zinv ^ t * (1 + h * T.z - T.z ^ 2)) by ring, ← ih, hz]
      ring

/-- **A bond closing a cycle of length `t + 2`.** On the path `P = asc 0 (t+1)` the bond
`C = v⁻¹ g t v` (`v = desc 0 t`, first strand to last) has
`tr (P C) − z tr P = zinv^t (1 + h z − z²)`. -/
theorem tr_close_cycle_length (t : ℕ) :
    T.tr (asc T 0 (t + 1) * (iasc T 0 t * T.g t * desc T 0 t))
      - T.z * T.tr (asc T 0 (t + 1)) = T.zinv ^ t * (1 + h * T.z - T.z ^ 2) := by
  rw [tr_path_close, tr_asc, ← pow_succ', show t + 1 + 1 = t + 2 by omega, X_sub_pow T hq]

/-- The same with `h = q − qi`, `q qi = 1`: the defect is `−zinv^t (z − q)(z + qi)`. -/
theorem tr_close_cycle_length_q {q qi : R} (hqqi : q * qi = 1) (hh : h = q - qi) (t : ℕ) :
    T.tr (asc T 0 (t + 1) * (iasc T 0 t * T.g t * desc T 0 t))
      - T.z * T.tr (asc T 0 (t + 1)) = -(T.zinv ^ t * ((T.z - q) * (T.z + qi))) := by
  rw [tr_close_cycle_length T hq, hh]
  linear_combination (-(T.zinv ^ t)) * hqqi

end Braided

/-- At the corpus parameter the ratio `zinv / z` is `q⁻⁴`: with `(q² + 1) z = q³` and
`zinv = z − (q − qi)`, `q⁴ · zinv = z`. Ring-first. -/
theorem corpus_zinv_ratio {q qi z zinv : R} (hqqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) (hzinv : zinv = z - (q - qi)) :
    q ^ 4 * zinv = z := by
  subst hzinv
  linear_combination (q ^ 2 - 1) * hz + q ^ 3 * hqqi

end QOU.Nuclear.BondShareCycleLength
