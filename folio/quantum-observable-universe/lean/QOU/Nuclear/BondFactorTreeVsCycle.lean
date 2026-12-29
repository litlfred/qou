/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.BondShareTreeVsCycle
import QOU.Nuclear.BondShareCycleLength

/-!
# `prop:bond-factor-tree-vs-cycle`, as one statement

The proposition's three parts, bundled so the block's `lean.ref` covers all of it:

1. a bond `v⁻¹ g_n v` to a fresh strand has trace factor `z` (and `zinv` for `ginv`),
   whatever `v ∈ H n` (`BondShareTreeVsCycle.tr_bond_fresh`, `tr_bond_fresh_inv`);
2. on the path `g 0 · g 1` the bond `g 0` has defect `−z (z − q)(z + qi)`
   (`BondShareTreeVsCycle.tr_close_cycle`), and at the corpus parameter `(q² + 1) z = q³` this
   defect is nonzero over a domain with `q ≠ 0`, `q⁴ + q² + 1 ≠ 0`;
3. on a cycle of length `t + 2` the closing bond has defect `−zinv^t (z − q)(z + qi)`
   (`BondShareCycleLength.tr_close_cycle_length_q`), and `q⁴ · zinv = z` at the corpus
   parameter.

`defect_ne_zero_of_pos` gives the real case: over an ordered commutative ring with `q > 0` the hypotheses
of (2) hold. Ring-first, no division.
-/

namespace QOU.Nuclear.BondFactorTreeVsCycle

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.HeckeSandwichReduces
open QOU.Nuclear.BondShareTreeVsCycle QOU.Nuclear.BondShareCycleLength
open ConsecutiveWord (asc desc)

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- The full corpus defect `−z (z − q)(z + qi)` is nonzero over a domain. -/
theorem corpus_defect_ne_zero [IsDomain R] {q qi z : R} (hqqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) (hq : q ≠ 0) (hcyc : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    -(z * ((z - q) * (z + qi))) ≠ 0 := by
  have hz0 : z ≠ 0 := by
    rintro rfl
    exact hq (pow_eq_zero_iff (n := 3) (by norm_num) |>.mp (by rw [← hz, mul_zero]))
  exact neg_ne_zero.mpr (mul_ne_zero hz0 (close_cycle_defect_ne_zero_corpus hqqi hz hq hcyc))

/-- **`prop:bond-factor-tree-vs-cycle`.** Each extra hypothesis sits on the clause that uses
it: (1) holds for every Markov trace; (2) needs only the quadratic relation on `g 0`, and its
nonvanishing a domain; (3) needs the braided tower and the quadratic relation on every
generator. -/
theorem bond_factor_tree_vs_cycle_statement (T : MarkovTrace R A) {q qi : R}
    (hqqi : q * qi = 1) :
    -- (1) tree bonds, any Markov trace
    (∀ (n : ℕ) {x v vinv : A}, x ∈ T.H n → v ∈ T.H n → vinv ∈ T.H n → vinv * v = 1 →
        T.tr (x * (vinv * T.g n * v)) = T.z * T.tr x ∧
        T.tr (x * (vinv * T.ginv n * v)) = T.zinv * T.tr x) ∧
    -- (2) the double bond, under the quadratic relation on `g 0` only
    (T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1 →
        T.tr (T.g 0 * T.g 1 * T.g 0) - T.z * T.tr (T.g 0 * T.g 1)
          = -(T.z * ((T.z - q) * (T.z + qi)))) ∧
    (IsDomain R → (q ^ 2 + 1) * T.z = q ^ 3 → q ≠ 0 → q ^ 4 + q ^ 2 + 1 ≠ 0 →
        -(T.z * ((T.z - q) * (T.z + qi))) ≠ 0) ∧
    -- (3) cycles of every length, on a braided tower
    (BraidedTower T → ∀ h : R, (∀ m, T.g m * T.g m = h • T.g m + 1) → h = q - qi →
        (∀ t : ℕ, T.tr (asc T.g 0 (t + 1) * (asc T.ginv 0 t * T.g t * desc T.g 0 t))
          - T.z * T.tr (asc T.g 0 (t + 1)) = -(T.zinv ^ t * ((T.z - q) * (T.z + qi)))) ∧
        ((q ^ 2 + 1) * T.z = q ^ 3 → q ^ 4 * T.zinv = T.z)) := by
  refine ⟨fun n x v vinv hx hv hvi hvv =>
      ⟨tr_bond_fresh T n hx hv hvi hvv, tr_bond_fresh_inv T n hx hv hvi hvv⟩,
    fun h0 => tr_close_cycle T hqqi h0,
    fun hdom hz hq0 hcyc => corpus_defect_ne_zero hqqi hz hq0 hcyc,
    fun hbt h hq hh => ⟨tr_close_cycle_length_q T hq hqqi hh, fun hz => corpus_zinv_ratio hqqi hz ?_⟩⟩
  rw [T.markovParam_inv_eq_sub 0 h (hq 0), hh]

/-- **The real case.** Over an ordered commutative ring with `q > 0`, the corpus defect is
nonzero (indeed `z > 0` and `(z − q)(z + qi) < 0`). Ring-first: no field, no division. -/
theorem defect_ne_zero_of_pos {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q qi z : K} (hqqi : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) (hq : 0 < q) :
    -(z * ((z - q) * (z + qi))) ≠ 0 := by
  have hid := close_cycle_defect_corpus hqqi hz
  have hP : 0 < q ^ 2 + 1 := by positivity
  have hzpos : 0 < z := by
    by_contra hle
    push_neg at hle
    have : (q ^ 2 + 1) * z ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hP.le hle
    have : 0 < q ^ 3 := by positivity
    linarith
  have hX : (z - q) * (z + qi) < 0 := by
    by_contra hge
    push_neg at hge
    have h1 : 0 ≤ (q ^ 2 + 1) ^ 2 * q * ((z - q) * (z + qi)) := by positivity
    have h2 : 0 < q * (q ^ 4 + q ^ 2 + 1) := by positivity
    linarith
  have : z * ((z - q) * (z + qi)) < 0 := mul_neg_of_pos_of_neg hzpos hX
  linarith

end QOU.Nuclear.BondFactorTreeVsCycle
