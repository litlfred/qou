import HeckeTemperleyLieb.OcneanuTrace
import Mathlib.Tactic

/-!
# Bond-word readings on three strands: tree, cycle-closing and mixed cycles

Bean `qou-h1e0` (W6). Audit `docs/audits/2026-12-18-bond-word-readings-consistency.md`.

`QOU.Nuclear.BondShareTreeVsCycle` reads a bond's share as the factor its letter puts on the
Markov trace, for the crossing letter `g`. The owner ruling of 2026-12-07 makes the bond the
cup–cap `E = q − g`. This file computes the same factors for `E`, and for cycles that mix the
two letters, at the corpus Markov parameter `(q² + 1)·z = q³` (convention D). Ring-first,
division-free; `qi` is a two-sided inverse of `q` given as data.

* `tr_EE`, `tr_EEE`: `(q²+1)²·tr(E₀E₁) = q²` and `(q²+1)·tr(E₀E₁E₀) = q`. The triangle of
  cup–caps has the trace of one cup–cap (the trace factors through Temperley–Lieb here).
* `close_factor_E`: so the bond that closes a triangle of cup–caps has factor `[2]`
  (`q·tr(E₀E₁E₀) = (q²+1)·tr(E₀E₁)`), against `1/[2]` for a tree bond.
* `tr_ggE`, `tr_EEg`: a triangle with two crossings closed by a cup–cap, or two cup–caps closed by
  a crossing, has `(q²+1)²·tr = −q³`, resp. `−q`.
* `tr_ggE_neg`, `tr_EEg_neg`: over an ordered ring with `q > 0` both are negative, so a reading
  that gives a weight to the trace of a mixed cycle has no positive weight there.
* `idempotent_share`: the normalised bond `P₀ = E/[2]` has trace `1/[2]²` (classically `1/4`,
  the saturated port share of `BulkEdgeShare`).
-/

namespace QOU.Nuclear.BondWordReadingsTrace

open QOU.MathlibExt.OcneanuTrace

section Ring

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- The cup–cap on strands `i, i+1`: `E i = q − g i`. -/
def cupCap (q : R) (i : ℕ) : A := q • (1 : A) - T.g i

private theorem t01 : T.tr (T.g 0 * T.g 1) = T.z * T.z := by
  rw [T.markov 1 _ (T.g_mem 0), T.tr_gen, mul_comm]

private theorem t10 : T.tr (T.g 1 * T.g 0) = T.z * T.z := by
  rw [T.tr_mul_comm, t01]

private theorem t00 {q qi : R} (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    T.tr (T.g 0 * T.g 0) = (q - qi) * T.z + 1 := by
  rw [hquad, map_add, map_smul, T.tr_gen, T.tr_one, smul_eq_mul]

private theorem t010 {q qi : R} (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    T.tr (T.g 0 * T.g 1 * T.g 0) = (q - qi) * (T.z * T.z) + T.z := by
  rw [T.tr_mul_comm, ← mul_assoc, hquad, add_mul, one_mul, smul_mul_assoc, map_add, map_smul,
    t01, T.tr_gen, smul_eq_mul]

/-- Two cup–caps in a path (a tree): `(q²+1)²·tr(E₀E₁) = q²`. -/
theorem tr_EE {q qi : R} (hqqi : q * qi = 1) (hz : (q ^ 2 + 1) * T.z = q ^ 3) :
    (q ^ 2 + 1) ^ 2 * T.tr (cupCap T q 0 * cupCap T q 1) = q ^ 2 := by
  have e : cupCap T q 0 * cupCap T q 1
      = (q * q) • (1 : A) - q • T.g 0 - q • T.g 1 + T.g 0 * T.g 1 := by
    simp only [cupCap, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      smul_sub, smul_smul]
    abel
  rw [e]
  simp only [map_add, map_sub, map_smul, T.tr_one, T.tr_gen, t01, smul_eq_mul]
  linear_combination (-q ^ 3 + q ^ 2 * T.z - 2 * q + T.z) * hz + 0 * hqqi

/-- The triangle of cup–caps: `(q²+1)·tr(E₀E₁E₀) = q`, the trace of a single cup–cap. -/
theorem tr_EEE {q qi : R} (hqqi : q * qi = 1) (hz : (q ^ 2 + 1) * T.z = q ^ 3)
    (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    (q ^ 2 + 1) * T.tr (cupCap T q 0 * cupCap T q 1 * cupCap T q 0) = q := by
  have e : cupCap T q 0 * cupCap T q 1 * cupCap T q 0
      = (q * q * q) • (1 : A) - (q * q) • T.g 0 - (q * q) • T.g 1 - (q * q) • T.g 0
        + q • (T.g 0 * T.g 1) + q • (T.g 1 * T.g 0) + q • (T.g 0 * T.g 0)
        - T.g 0 * T.g 1 * T.g 0 := by
    simp only [cupCap, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      smul_smul, smul_sub, mul_assoc]
    abel
  rw [e]
  simp only [map_add, map_sub, map_smul, T.tr_one, T.tr_gen, t01, t10, t00 T hquad,
    t010 T hquad, smul_eq_mul]
  linear_combination (-q ^ 2 + q * T.z + qi * T.z - 2) * hz + (-T.z) * hqqi

/-- Two crossings closed by a cup–cap: `(q²+1)²·tr(g₀g₁E₀) = −q³`. -/
theorem tr_ggE {q qi : R} (hqqi : q * qi = 1) (hz : (q ^ 2 + 1) * T.z = q ^ 3)
    (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    (q ^ 2 + 1) ^ 2 * T.tr (T.g 0 * T.g 1 * cupCap T q 0) = -q ^ 3 := by
  have e : T.g 0 * T.g 1 * cupCap T q 0 = q • (T.g 0 * T.g 1) - T.g 0 * T.g 1 * T.g 0 := by
    simp only [cupCap, mul_sub, mul_smul_comm, mul_one]
  rw [e]
  simp only [map_sub, map_smul, t01, t010 T hquad, smul_eq_mul]
  linear_combination (q ^ 3 * qi + q ^ 2 * qi * T.z - q ^ 2 + qi * T.z - 1) * hz + q ^ 5 * hqqi

/-- Two cup–caps closed by a crossing: `(q²+1)²·tr(E₀E₁g₀) = −q`. -/
theorem tr_EEg {q qi : R} (hqqi : q * qi = 1) (hz : (q ^ 2 + 1) * T.z = q ^ 3)
    (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    (q ^ 2 + 1) ^ 2 * T.tr (cupCap T q 0 * cupCap T q 1 * T.g 0) = -q := by
  have e : cupCap T q 0 * cupCap T q 1 * T.g 0
      = (q * q) • T.g 0 - q • (T.g 1 * T.g 0) - q • (T.g 0 * T.g 0) + T.g 0 * T.g 1 * T.g 0 := by
    simp only [cupCap, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      smul_sub, smul_smul, mul_assoc]
    abel
  rw [e]
  simp only [map_add, map_sub, map_smul, T.tr_gen, t10, t00 T hquad, t010 T hquad, smul_eq_mul]
  linear_combination (-q ^ 2 * qi * T.z + q ^ 2 + q * qi - qi * T.z + 1) * hz + q ^ 3 * hqqi

/-- The normalised bond `P₀ = E/[2]`, stated without division: if `(q²+1)·s = q·t` and
`(q²+1)·t = q`, then `(q²+1)²·s = q²`. -/
theorem idempotent_share {q s t : R} (hst : (q ^ 2 + 1) * s = q * t)
    (ht : (q ^ 2 + 1) * t = q) : (q ^ 2 + 1) ^ 2 * s = q ^ 2 := by
  linear_combination (q ^ 2 + 1) * hst + q * ht

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {A : Type*} [Ring A] [Algebra R A] (T : MarkovTrace R A)

/-- **Closing factor of a cup–cap triangle is `[2]`:** `q·tr(E₀E₁E₀) = (q²+1)·tr(E₀E₁)`. -/
theorem close_factor_E {q qi : R} (hqqi : q * qi = 1) (hz : (q ^ 2 + 1) * T.z = q ^ 3)
    (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    q * T.tr (cupCap T q 0 * cupCap T q 1 * cupCap T q 0)
      = (q ^ 2 + 1) * T.tr (cupCap T q 0 * cupCap T q 1) := by
  have h3 := tr_EEE T hqqi hz hquad
  have h2 := tr_EE T hqqi hz
  have hpos : (0 : R) < (q ^ 2 + 1) ^ 2 := by positivity
  have : (q ^ 2 + 1) ^ 2 * (q * T.tr (cupCap T q 0 * cupCap T q 1 * cupCap T q 0)
      - (q ^ 2 + 1) * T.tr (cupCap T q 0 * cupCap T q 1)) = 0 := by
    linear_combination (q * (q ^ 2 + 1)) * h3 - (q ^ 2 + 1) * h2
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h (ne_of_gt hpos)
  · exact sub_eq_zero.mp h

/-- A triangle of two crossings closed by a cup–cap has negative trace for `q > 0`. -/
theorem tr_ggE_neg {q qi : R} (hq : 0 < q) (hqqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * T.z = q ^ 3) (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    T.tr (T.g 0 * T.g 1 * cupCap T q 0) < 0 := by
  have h := tr_ggE T hqqi hz hquad
  have hpos : (0 : R) < (q ^ 2 + 1) ^ 2 := by positivity
  have hq3 : (0 : R) < q ^ 3 := by positivity
  by_contra hc
  push_neg at hc
  have : 0 ≤ (q ^ 2 + 1) ^ 2 * T.tr (T.g 0 * T.g 1 * cupCap T q 0) := mul_nonneg hpos.le hc
  linarith

/-- A triangle of two cup–caps closed by a crossing has negative trace for `q > 0`. -/
theorem tr_EEg_neg {q qi : R} (hq : 0 < q) (hqqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * T.z = q ^ 3) (hquad : T.g 0 * T.g 0 = (q - qi) • T.g 0 + 1) :
    T.tr (cupCap T q 0 * cupCap T q 1 * T.g 0) < 0 := by
  have h := tr_EEg T hqqi hz hquad
  have hpos : (0 : R) < (q ^ 2 + 1) ^ 2 := by positivity
  by_contra hc
  push_neg at hc
  have : 0 ≤ (q ^ 2 + 1) ^ 2 * T.tr (cupCap T q 0 * cupCap T q 1 * T.g 0) :=
    mul_nonneg hpos.le hc
  linarith

end Ordered

end QOU.Nuclear.BondWordReadingsTrace
