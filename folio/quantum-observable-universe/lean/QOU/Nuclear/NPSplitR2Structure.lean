import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The R2 neutron–proton cell: exact structure (2026-12-07)

Owner ruling R2 (2026-12-07 17:10Z, *"R2: it is m_n − m_p"*): the per-state decay functional
times the canonical unit is `m_n − m_p`. This file takes the cell apart exactly. Audit
`docs/audits/2026-12-07-np-splitting-r2-structure.md`; probe
`computations/probes/np_splitting_r2_structure/` (preregistered, commits `3586dbf7a`, `95c3538d9`).

Stated over a commutative ring with denominators cleared (ring-first, §7c). `qi` is the inverse
of `q`, given by the hypothesis `q * qi = 1`; the bar involution is `q ↔ qi`.

Objects, all from main and none new:

* `P q = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1`, `ε_flavour(V³) = (q²−1)·P/(q⁴(q²+1)³)`
  (`FlavourWeightSplit.epsFlavour_V3_eq`), per-state factor `(q²+1)³/(3q³)` (ruling 2026-12-05).
  So the per-state functional `ε̂` (sign of `m_n − m_p`) satisfies `3q⁷·ε̂ = −(q²−1)·P`.
* The U-1 class unit `u`, `q²(q²−1)·u = q⁴ + 1` (`E0BraidClassUnit`), in units of `m_e`.
* The plain trace of `V³` on a nucleon weight space is `t = −P/q⁶` (checked in the probe against
  the Jimbo matrices).

## What is proved (no measured value anywhere)

1. `P_palindromic`: `q¹²·P(qi) = P(q)`, so `t` is bar-invariant; `P_one`: `P 1 = −3`, so `t(1) = 3`.
2. `cell_eq`: `3q⁹·(ε̂·u) = −P·(q⁴+1)`, i.e. the R2 cell (without tower) is
   `(t/3)·(q² + q⁻²)·q⁻¹`: a bar-invariant part times the handed `q⁻¹`.
3. `cell_one`: its value at `q = 1` is `2` (`−P(1)·2 = 6 = 3·2`).
4. `sym_second_order`: `q^k + qi^k − 2 = (q − 1)²·(Σ_{i<k} qⁱ)²·qi^k`. Bar-invariant factors equal
   to 1 at `q = 1` differ from 1 only at second order in `q − 1`.
5. `quantumPerState_split_zero`: pivotal trace over pivotal dimension gives the zero split.
6. `unitF_eq_repIndep`: `(q⁴+1)·(qi²(q − qi)) = q²(q²−1)·(q² + qi²)·qi³`, i.e. the current unit
   `1/f` is the representative-independent unit `1/(a h)` (`a = qi²`, `h = q − qi`) times
   `(q² + q⁻²)·q⁻³`. `cellRepIndep_eq`: with `1/(a h)` the cell is `(t/3)·q²`.

## What is NOT claimed

Which unit is right. The comparison with measurement is in the audit, not here.
-/

namespace QOU.Nuclear.NPSplitR2Structure

variable {R : Type*} [CommRing R]

/-- The intertwiner polynomial of `FlavourWeightSplit`. -/
def P (q : R) : R := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

theorem pow_inv_mul {q qi : R} (h : q * qi = 1) (k : ℕ) : qi ^ k * q ^ k = 1 := by
  rw [← mul_pow, mul_comm, h, one_pow]

/-- `t = −P/q⁶` is bar-invariant: `q¹²·P(qi) = P(q)`. -/
theorem P_palindromic {q qi : R} (h : q * qi = 1) : q ^ 12 * P qi = P q := by
  have hk := pow_inv_mul h
  unfold P
  linear_combination hk 12 + (-3 * q ^ 2) * hk 10 + (3 * q ^ 4) * hk 8 + (-5 * q ^ 6) * hk 6 +
    (3 * q ^ 8) * hk 4 + (-3 * q ^ 10) * hk 2

theorem P_one : P (1 : R) = -3 := by
  unfold P; norm_num

/-- **The R2 cell.** `3q⁹·(ε̂·u) = −P·(q⁴+1)`: the cell is `(t/3)(q² + q⁻²)q⁻¹`. -/
theorem cell_eq [IsDomain R] {q e u : R} (h2 : q ^ 2 - 1 ≠ 0)
    (he : 3 * q ^ 7 * e = -((q ^ 2 - 1) * P q)) (hu : q ^ 2 * (q ^ 2 - 1) * u = q ^ 4 + 1) :
    3 * q ^ 9 * (e * u) = -(P q * (q ^ 4 + 1)) := by
  have key : (q ^ 2 - 1) * (3 * q ^ 9 * (e * u) + P q * (q ^ 4 + 1)) = 0 := by
    linear_combination (q ^ 2 * (q ^ 2 - 1) * u) * he - ((q ^ 2 - 1) * P q) * hu
  have := (mul_eq_zero.mp key).resolve_left h2
  linear_combination this

/-- Classical value: `−P(1)·(1 + 1) = 3·2`. -/
theorem cell_one : -(P (1 : R) * (1 ^ 4 + 1)) = 3 * 2 := by
  rw [P_one]; ring

/-- Second order: `q^k + qi^k − 2 = (q − 1)²·(Σ_{i<k} qⁱ)²·qi^k`. -/
theorem sym_second_order {q qi : R} (h : q * qi = 1) (k : ℕ) :
    q ^ k + qi ^ k - 2 = (q - 1) ^ 2 * (∑ i ∈ Finset.range k, q ^ i) ^ 2 * qi ^ k := by
  have hg := geom_sum_mul q k
  have hk := pow_inv_mul h k
  have : (q - 1) ^ 2 * (∑ i ∈ Finset.range k, q ^ i) ^ 2 =
      ((∑ i ∈ Finset.range k, q ^ i) * (q - 1)) ^ 2 := by ring
  rw [this, hg]
  linear_combination (2 - q ^ k) * hk

/-- Dividing each sector's pivotal trace by its pivotal dimension gives the zero split
(cleared: `w s · 3wi = wi s · 3w`). -/
theorem quantumPerState_split_zero (w wi s : R) :
    w * s * (3 * wi) - wi * s * (3 * w) = 0 := by ring

/-- `1/f = (1/(a h))·(q² + q⁻²)·q⁻³`, cleared. -/
theorem unitF_eq_repIndep {q qi : R} (h : q * qi = 1) :
    (q ^ 4 + 1) * (qi ^ 2 * (q - qi)) = q ^ 2 * (q ^ 2 - 1) * (q ^ 2 + qi ^ 2) * qi ^ 3 := by
  linear_combination
    (-q ^ 5 * qi ^ 2 - q ^ 3 * qi ^ 4 - q ^ 2 * qi ^ 3 + q * qi ^ 4 - q * qi ^ 2 + qi ^ 3) * h

/-- With the representative-independent unit `v = 1/(a h)` the cell is `(t/3)·q² = −P/(3q⁴)`. -/
theorem cellRepIndep_eq [IsDomain R] {q qi e v : R} (h : q * qi = 1) (h2 : q ^ 2 - 1 ≠ 0)
    (he : 3 * q ^ 7 * e = -((q ^ 2 - 1) * P q)) (hv : qi ^ 2 * (q - qi) * v = 1) :
    3 * q ^ 4 * (e * v) = -P q := by
  have hD : q ^ 3 * (qi ^ 2 * (q - qi)) = q ^ 2 - 1 := by
    linear_combination (q ^ 2 * (q * qi + 1) - ((q * qi) ^ 2 + q * qi + 1)) * h
  have key : (q ^ 2 - 1) * (3 * q ^ 4 * (e * v) + P q) = 0 := by
    linear_combination (-3 * q ^ 4 * e * v) * hD + (3 * q ^ 7 * e) * hv + he
  have := (mul_eq_zero.mp key).resolve_left h2
  linear_combination this

end QOU.Nuclear.NPSplitR2Structure
