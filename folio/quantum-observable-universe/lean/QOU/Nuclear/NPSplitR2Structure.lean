import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The R2 neutron–proton cell: exact structure (2026-12-07)

Owner ruling R2 (2026-12-07 17:10Z, *"R2: it is m_n − m_p"*): the per-state decay functional
times the canonical unit is `m_n − m_p`. This file takes the cell apart exactly. Audit
`docs/audits/2026-12-07-np-splitting-r2-structure.md`; probe
`computations/probes/np_splitting_r2_structure/` (preregistered, commit `3586dbf7a`).

Objects, all from main and none new:

* `P q = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1` and
  `ε_flavour(V³) = (q²−1)·P/(q⁴(q²+1)³)` (`FlavourWeightSplit.epsFlavour_V3_eq`).
* The per-state factor `[2]³/3 = (q²+1)³/(3q³)` (`SectorStateNormalisation`, ruling 2026-12-05).
* The U-1 class unit `(q⁴+1)/(q²(q²−1))` and the tower `1/(1 − ħ_q²) = q²/(2q−1)`,
  `ħ_q = 1 − 1/q` (rulings 2026-12-04; `qbeta_e0.canonical`), both in units of `m_e`.
* `t q = −P q / q⁶`, the plain trace of `V³` on one nucleon weight space (the probe checks it
  against the Jimbo matrices; the two weight spaces have the same plain trace).

## What is proved (any field; no measured value anywhere)

1. `t_bar`: `t` is bar-invariant; `t_one`: `t 1 = 3`.
2. `cell_eq`: the R2 cell is `(t/3)·(q² + q⁻²)·q⁻¹·q²/(2q−1)`. So the cell is a bar-invariant
   part `(t/3)(q² + q⁻²)` times the handed pieces `q⁻¹` and the tower.
3. `cellReg_one`: its value at `q = 1` is `2` (characteristic ≠ 3).
4. `sym_sub_two`, `sym_second_order`: `q^k + q^{-k} − 2 = (q − 1)²·(Σ_{i<k} qⁱ)²·q^{-k}`. Any
   factor built from such bar-invariant pieces and equal to 1 at `q = 1` differs from 1 only at
   second order in `q − 1`. Quantum-dimension ratios `[n]/n` are of this kind.
5. `quantumPerState_split_zero`: dividing each sector's pivotal trace by its pivotal dimension
   (`w·t / (3w)`) gives the zero split for every pivotal weight `w`.

6. `unitF_eq_repIndep`: the current unit `1/f` is the representative-independent unit `1/(a h)`
   times `(q² + q⁻²)·q⁻³`. `cellRepIndep_eq`: with `1/(a h)` the cell is `(t/3)·q²`.

## What is NOT claimed

Which factor fixes the cell. The comparison with measurement is in the audit, not here.
-/

namespace QOU.Nuclear.NPSplitR2Structure

variable {K : Type*} [Field K]

/-- The intertwiner polynomial of `FlavourWeightSplit`. -/
def P (q : K) : K := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

/-- The plain trace of `V³` on a nucleon weight space. -/
def t (q : K) : K := -P q / q ^ 6

/-- `ε_flavour(V³)`, closed form of `FlavourWeightSplit.epsFlavour_V3_eq`. -/
def epsFlavour (q : K) : K := (q ^ 2 - 1) * P q / (q ^ 4 * (q ^ 2 + 1) ^ 3)

/-- The R2 cell in units of `m_e`: `−(per-state ε)·(class unit)·(tower)`. -/
def cell (q : K) : K :=
  -((q ^ 2 + 1) ^ 3 / (3 * q ^ 3) * epsFlavour q) *
    ((q ^ 4 + 1) / (q ^ 2 * (q ^ 2 - 1))) * (q ^ 2 / (2 * q - 1))

/-- The cell with the pole of the unit cancelled: bar-invariant part times handed pieces. -/
def cellReg (q : K) : K := t q / 3 * (q ^ 2 + q⁻¹ ^ 2) * q⁻¹ * (q ^ 2 / (2 * q - 1))

theorem t_bar {q : K} (hq : q ≠ 0) : t q⁻¹ = t q := by
  unfold t P
  field_simp
  ring

theorem t_one : t (1 : K) = 3 := by
  unfold t P; norm_num

theorem cell_eq {q : K} (hq : q ≠ 0) (h2 : q ^ 2 - 1 ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    cell q = cellReg q := by
  unfold cell cellReg epsFlavour t
  field_simp

theorem cellReg_one (h3 : (3 : K) ≠ 0) : cellReg (1 : K) = 2 := by
  unfold cellReg t P; norm_num; field_simp

/-- `q^k + q^{-k} − 2 = (q^k − 1)²·q^{-k}`. -/
theorem sym_sub_two {q : K} (hq : q ≠ 0) (k : ℕ) :
    q ^ k + q⁻¹ ^ k - 2 = (q ^ k - 1) ^ 2 * q⁻¹ ^ k := by
  have hk : q ^ k ≠ 0 := pow_ne_zero k hq
  rw [inv_pow]
  field_simp
  ring

/-- Second order: `q^k + q^{-k} − 2 = (q − 1)²·(Σ_{i<k} qⁱ)²·q^{-k}`. -/
theorem sym_second_order {q : K} (hq : q ≠ 0) (k : ℕ) :
    q ^ k + q⁻¹ ^ k - 2 = (q - 1) ^ 2 * (∑ i ∈ Finset.range k, q ^ i) ^ 2 * q⁻¹ ^ k := by
  rw [sym_sub_two hq k, ← geom_sum_mul]
  ring

/-- Dividing each sector's pivotal trace by its pivotal dimension gives the zero split. -/
theorem quantumPerState_split_zero {w s : K} (hw : w ≠ 0) :
    w * s / (3 * w) - w⁻¹ * s / (3 * w⁻¹) = 0 := by
  have hw' : w⁻¹ ≠ 0 := inv_ne_zero hw
  field_simp
  ring

/-! ### Part 2: the handedness of the unit

`f = q²(q²−1)/(q⁴+1)` is the electron's rewrite fraction (`E0BraidClassUnit`), and the current
unit is `1/f`. The representative-independent unit of T11 is `1/(a h)`, `a = q⁻²`, `h = q − q⁻¹`.
They differ by the electron's class mass `[4]/q³` over `[2]`: a bar-invariant factor `q² + q⁻²`
(value 2 at `q = 1`) and the handed `q⁻³`, the framing part of the electron's class mass. -/

/-- `1/f = (1/(a h))·(q² + q⁻²)·q⁻³`. -/
theorem unitF_eq_repIndep {q : K} (hq : q ≠ 0) (h2 : q ^ 2 - 1 ≠ 0) :
    (q ^ 4 + 1) / (q ^ 2 * (q ^ 2 - 1)) =
      1 / (q⁻¹ ^ 2 * (q - q⁻¹)) * (q ^ 2 + q⁻¹ ^ 2) * q⁻¹ ^ 3 := by
  have h3 : q - q⁻¹ ≠ 0 := by
    intro h; apply h2
    have : q ^ 2 - 1 = q * (q - q⁻¹) := by field_simp
    rw [this, h, mul_zero]
  field_simp

/-- With the representative-independent unit the R2 cell (no tower) is `(t/3)·q²`: handedness
`+2`, value `1` at `q = 1`. -/
theorem cellRepIndep_eq {q : K} (hq : q ≠ 0) (h2 : q ^ 2 - 1 ≠ 0) :
    (q - q⁻¹) * t q / 3 * (1 / (q⁻¹ ^ 2 * (q - q⁻¹))) = t q / 3 * q ^ 2 := by
  have h3 : q - q⁻¹ ≠ 0 := by
    intro h; apply h2
    have : q ^ 2 - 1 = q * (q - q⁻¹) := by field_simp
    rw [this, h, mul_zero]
  field_simp

end QOU.Nuclear.NPSplitR2Structure
