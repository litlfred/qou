/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusDeterminant
import MathlibExt.DominantPermutation
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.RingTheory.PowerSeries.Inverse

set_option autoImplicit false

/-!
# The leading term of the mixed determinants for `v = s ^ m`

`c n` is the value of the closed row idempotent on `n` strands in the plane, in Laurent series in `s` with
`v = s ^ m`. It is `s ^ (n ^ 2 - n * m)` times a power series with constant term `(-1) ^ n` if `n ≤ m`
(`plane_value`). For large `m` one permutation dominates in the determinant for a pair of partitions, so the
determinant is a power of `s` times a power series with constant term `±1` (`index_leading`).

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §3
-/

namespace QOU.OrientedSkein.AnnulusRow

open Finset _root_.MathlibExt.MurphySeries _root_.MathlibExt.MeridianDeterminant

variable {k : Type*} [CommRing k]

variable (k) in
/-- Laurent series in one variable `s`: power series with the variable inverted -/
abbrev Laurent : Type _ := Localization.Away (PowerSeries.X : PowerSeries k)

variable (k) in
/-- power series in Laurent series -/
noncomputable abbrev ps : PowerSeries k →+* Laurent k := algebraMap _ _

variable (k) in
/-- the variable `s` of Laurent series -/
noncomputable def svar : (Laurent k)ˣ :=
  (IsLocalization.Away.algebraMap_isUnit (S := Laurent k) (PowerSeries.X : PowerSeries k)).unit

theorem ps_X : ps k PowerSeries.X = (svar k : Laurent k) := rfl

theorem ps_injective : Function.Injective (ps k) :=
  IsLocalization.injective _ (Submonoid.powers_le.2 (mem_nonZeroDivisors_iff_right.2 fun x hx =>
    PowerSeries.X_mul_cancel (by rw [mul_comm, hx, mul_zero])))

theorem map_cc {A B : Type*} [CommRing A] [CommRing B] (φ : A →+* B) (x : A) (n : ℕ) :
    φ (cc x n) = cc (φ x) n := by
  induction n with
  | zero => simp [cc]
  | succ n ih => simp [cc, ih]

theorem cc_add {A : Type*} [CommRing A] (x : A) (a b : ℕ) : cc x (a + b) = cc x a + x ^ (2 * a) * cc x b := by
  induction a with
  | zero => simp [cc]
  | succ a ih => rw [show a + 1 + b = (a + b) + 1 by ring, cc, cc, ih]; ring

theorem const_cc (n : ℕ) :
    PowerSeries.constantCoeff (cc (PowerSeries.X : PowerSeries k) (n + 1)) = 1 := by simp [cc]

/-- the power series factor of `c n` -/
theorem exists_factor (m n : ℕ) : ∃ g : PowerSeries k,
    (∏ i ∈ range n, cc (PowerSeries.X : PowerSeries k) (i + 1)) * g =
      ∏ i ∈ range n, -cc PowerSeries.X (m - i) ∧ (n ≤ m → PowerSeries.constantCoeff g = (-1) ^ n) := by
  have hu : IsUnit (∏ i ∈ range n, cc (PowerSeries.X : PowerSeries k) (i + 1)) := by
    rw [PowerSeries.isUnit_iff_constantCoeff, map_prod, prod_congr rfl fun i _ => const_cc i]; simp
  obtain ⟨g, hg⟩ := hu.dvd (a := ∏ i ∈ range n, -cc (PowerSeries.X : PowerSeries k) (m - i))
  refine ⟨g, hg.symm, fun h => ?_⟩
  have := congrArg PowerSeries.constantCoeff hg
  rw [map_mul, map_prod, map_prod, prod_congr rfl fun i _ => const_cc i, prod_const_one, one_mul] at this
  rw [← this, prod_congr rfl fun i hi => ?_, prod_const, card_range]
  rw [map_neg, show m - i = (m - i - 1) + 1 by have := mem_range.1 hi; omega, const_cc]

theorem unit_cc (n : ℕ) : IsUnit (∏ i ∈ range n, cc (svar k : Laurent k) (i + 1)) := by
  have : IsUnit (∏ i ∈ range n, cc (PowerSeries.X : PowerSeries k) (i + 1)) := by
    rw [PowerSeries.isUnit_iff_constantCoeff, map_prod, prod_congr rfl fun i _ => const_cc i]; simp
  simpa only [map_prod, map_cc, ps_X] using this.map (ps k)

/-- the value of the closed row idempotent -/
theorem plane_value (m : ℕ) {δ : Laurent k} (hδ : δ = -(((svar k) ^ (1 - (m : ℤ)) : (Laurent k)ˣ) *
      cc (svar k : Laurent k) m)) {c : ℕ → Laurent k}
    (hc : ∀ n, (∏ i ∈ range n, cc (svar k : Laurent k) (i + 1)) * c n =
      ∏ i ∈ range n, (δ + svar k * (((svar k) ^ m)⁻¹ : (Laurent k)ˣ) * cc (svar k : Laurent k) i)) :
    ∃ g : ℕ → PowerSeries k, (∀ n ≤ m, PowerSeries.constantCoeff (g n) = (-1) ^ n) ∧
      ∀ n : ℕ, c n = (((svar k) ^ ((n : ℤ) ^ 2 - n * m) : (Laurent k)ˣ) : Laurent k) * ps k (g n) := by
  choose g hg h1 using fun n => exists_factor (k := k) m n
  refine ⟨g, h1, fun n => ?_⟩
  refine (unit_cc n).mul_left_cancel ((hc n).trans ?_)
  have h2 : svar k * (((svar k) ^ m)⁻¹ : (Laurent k)ˣ) = (svar k) ^ (1 - (m : ℤ)) := by
    rw [zpow_sub, zpow_one, zpow_natCast]
  have h3 : ∀ i ≤ m, δ + svar k * (((svar k) ^ m)⁻¹ : (Laurent k)ˣ) * cc (svar k : Laurent k) i =
      ((svar k) ^ (2 * (i : ℤ) + 1 - m) : (Laurent k)ˣ) * ps k (-cc PowerSeries.X (m - i)) := by
    intro i hi
    have h4 := cc_add (svar k : Laurent k) i (m - i)
    rw [Nat.add_sub_cancel' hi] at h4
    have h5 : (((svar k) ^ (2 * (i : ℤ) + 1 - m) : (Laurent k)ˣ) : Laurent k) =
        ((svar k) ^ (1 - (m : ℤ)) : (Laurent k)ˣ) * (svar k : Laurent k) ^ (2 * i) := by
      rw [show 2 * (i : ℤ) + 1 - m = (1 - (m : ℤ)) + ((2 * i : ℕ) : ℤ) by push_cast; ring, zpow_add,
        Units.val_mul, zpow_natCast, Units.val_pow_eq_pow_val]
    rw [hδ, ← Units.val_mul, h2, map_neg, map_cc, ps_X, h5, h4]; ring
  have h6 : ps k (∏ i ∈ range n, -cc PowerSeries.X (m - i)) =
      (∏ i ∈ range n, cc (svar k : Laurent k) (i + 1)) * ps k (g n) := by
    rw [← hg, map_mul, map_prod]; simp only [map_cc, ps_X]
  rw [mul_left_comm, ← h6]
  rcases le_or_gt n m with hn | hn
  · rw [prod_congr rfl fun i hi => h3 i (by have := mem_range.1 hi; omega), prod_mul_distrib,
      ← Units.coe_prod, prod_zpow_units, map_prod]
    congr 3
    clear hn h6
    induction n with
    | zero => simp
    | succ n ih => rw [sum_range_succ, ih]; push_cast; ring
  · rw [prod_eq_zero (mem_range.2 hn) (by rw [h3 m le_rfl]; simp [cc]),
      prod_eq_zero (mem_range.2 hn) (by simp [cc]), map_zero, mul_zero]

/-- **The leading term** of the determinant with index vector `w`. -/
theorem entry_leading (m : ℕ) {c : ℕ → Laurent k} {g : ℕ → PowerSeries k}
    (hg : ∀ n ≤ m, PowerSeries.constantCoeff (g n) = (-1) ^ n)
    (hc : ∀ n : ℕ, c n = (((svar k) ^ ((n : ℤ) ^ 2 - n * m) : (Laurent k)ˣ) : Laurent k) * ps k (g n))
    {N : ℕ} (star : Fin N → Bool) (w : Fin N → ℤ)
    (h0 : ∀ i, 0 ≤ if star i then w i - (i : ℕ) else w i + (i : ℕ))
    (h1 : ∀ i, (if star i then w i - (i : ℕ) else w i + (i : ℕ)) ≤ m)
    (ha : StrictAnti fun i => if star i then m - 2 * w i else 2 * w i - m) :
    ∃ (E : ℤ) (x : PowerSeries k) (a : ℕ), PowerSeries.constantCoeff x = (-1) ^ a ∧
      D N (entry (ext0 c) (ext0 c) star w) = (((svar k) ^ E : (Laurent k)ˣ) : Laurent k) * ps k x := by
  let q : Fin N → ℕ → ℤ := fun i j => if star i then w i - j else w i + j
  have hq : ∀ i, 0 ≤ q i i ∧ q i i ≤ m := fun i => ⟨h0 i, h1 i⟩
  have key : ∀ (j : ℕ) (i : Fin N), entry (ext0 c) (ext0 c) star w j i =
      (((svar k) ^ ((w i ^ 2 - m * w i) + (if star i then m - 2 * w i else 2 * w i - m) * j + (j : ℤ) ^ 2) :
        (Laurent k)ˣ) : Laurent k) * ps k (if 0 ≤ q i j then g (q i j).toNat else 0) := fun j i => by
    have h2 : entry (ext0 c) (ext0 c) star w j i = ext0 c (q i j) := by
      simp only [entry, q]; split_ifs <;> rfl
    rw [h2]
    by_cases hn : 0 ≤ q i j
    · rw [ext0, if_pos hn, if_pos hn, hc]
      congr 4
      rw [Int.toNat_of_nonneg hn]
      simp only [q]; split_ifs <;> ring
    · rw [ext0, if_neg hn, if_neg hn, map_zero, mul_zero]
  obtain ⟨r, hr⟩ := dominant (ps k) (svar k) PowerSeries.X ps_X (entry (ext0 c) (ext0 c) star w)
    (fun i j => (w i ^ 2 - m * w i) + (if star i then m - 2 * w i else 2 * w i - m) * j + (j : ℤ) ^ 2)
    (fun i j => if 0 ≤ q i j then g (q i j).toNat else 0) key
    (identity_dominates _ _ ha)
  refine ⟨_, _, ∑ i, (q i i).toNat, ?_, hr⟩
  rw [map_add, map_mul, PowerSeries.constantCoeff_X, zero_mul, add_zero, map_prod, ← prod_pow_eq_pow_sum]
  refine prod_congr rfl fun i _ => ?_
  rw [if_pos (hq i).1]
  exact hg _ (by have := hq i; omega)

/-- **The leading term** for a pair of partitions, for all large `m`. -/
theorem index_leading (lam mu : YoungDiagram) (k' l m : ℕ) (hm : lam.rowLen 0 + mu.rowLen 0 + k' ≤ m)
    {c : ℕ → Laurent k} {g : ℕ → PowerSeries k}
    (hg : ∀ n ≤ m, PowerSeries.constantCoeff (g n) = (-1) ^ n)
    (hc : ∀ n : ℕ, c n = (((svar k) ^ ((n : ℤ) ^ 2 - n * m) : (Laurent k)ˣ) : Laurent k) * ps k (g n)) :
    ∃ (E : ℤ) (x : PowerSeries k) (a : ℕ), PowerSeries.constantCoeff x = (-1) ^ a ∧
      D (k' + l) (entry (ext0 c) (ext0 c) (stars k' l) (index lam mu k' l)) =
        (((svar k) ^ E : (Laurent k)ˣ) : Laurent k) * ps k x := by
  have L : ∀ i, lam.rowLen i ≤ lam.rowLen 0 := fun i => lam.rowLen_anti _ _ (Nat.zero_le i)
  have M : ∀ i, mu.rowLen i ≤ mu.rowLen 0 := fun i => mu.rowLen_anti _ _ (Nat.zero_le i)
  refine entry_leading m hg hc _ _ (fun i => ?_) (fun i => ?_) fun i j hij => ?_
  · by_cases h : (i : ℕ) < k' <;> simp [stars, index, h]
  · have h1 := L (i - k')
    have h2 := M (k' - 1 - i)
    by_cases h : (i : ℕ) < k' <;> simp [stars, index, h] <;> omega
  · have hij' : (i : ℕ) < j := hij
    have h1 := L (j - k')
    have h2 := M (k' - 1 - i)
    have h3 : (j : ℕ) < k' → mu.rowLen (k' - 1 - i) ≤ mu.rowLen (k' - 1 - j) := fun _ =>
      mu.rowLen_anti _ _ (by omega)
    have h4 : lam.rowLen (j - k') ≤ lam.rowLen (i - k') := lam.rowLen_anti _ _ (by omega)
    by_cases hi : (i : ℕ) < k' <;> by_cases hj : (j : ℕ) < k' <;> simp [stars, index, hi, hj] <;> omega

end QOU.OrientedSkein.AnnulusRow
