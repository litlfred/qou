import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The converting strand of a β⁻ chain: exact traced volumes

Diagnostic for bean `qou-sq2r` (2026-12-11). In the chains of
`computations/spectral_decomposition_qvalue_d.py` (protons first), the converting
nucleon's own generator carries `T_nn^(N−1)` in the parent and `T_mix^(N−1)` in the
daughter. Its traced volume is the second-row readout `V̂ = z·M₂₁ + M₂₂`
(`QOU.Interactions.CorrectedReadout.readout`): the chain is run on the row `(0, 1)`
and read as `z·a + b`.

Stated over a commutative ring `R` with a unit `q` (`q * qi = 1`), `h = q − qi`,
`[2] = q + qi`, on rows `(a, b)` (no matrices). The mixed crossing is used doubled,
`2·T_mix = [[h, 2], [2, −h]]`, so no `1/2` appears.

* `nn_row`: after `k` nn crossings, `[2]·a = qi^k − (−q)^k`, `[2]·b = qi^(k+1) + q·(−q)^k`
  (the spectral projectors of `T_nn`, eigenvalues `qi` and `−q`; the Hecke generator has
  eigenvalues `q`, `−q⁻¹`, Jones 1987).
* `nn_readout`: `[2]·V̂(T_nn^k) = (z + qi)·qi^k + (q − z)·(−q)^k`.
* `mix2_twice`: two doubled mixed crossings multiply the row by `[2]²`: the eigenvalues
  `±[2]/2` of `T_mix` have equal size.
* `mix2_even_readout`, `mix2_odd_readout`: `V̂((2T_mix)^(2m)) = [2]^(2m)`,
  `V̂((2T_mix)^(2m+1)) = [2]^(2m)·(2z − h)`.

So the converting strand's volume ratio depends on the parity of `N − 1`, and for large
`k` the sign of `V̂(T_nn^k)` is that of `(q − z)(−1)^k`.
-/

namespace QOU.Nuclear.ConvertingStrand

variable {R : Type*} [CommRing R]

/-- One nn crossing on a row: `(a, b) ↦ (a, b)·[[0, 1], [1, −h]] = (b, a − h b)`. -/
def nnStep (q qi : R) (v : R × R) : R × R := (v.2, v.1 - (q - qi) * v.2)

/-- One doubled mixed crossing: `(a, b) ↦ (a, b)·[[h, 2], [2, −h]]`. -/
def mix2Step (q qi : R) (v : R × R) : R × R :=
  ((q - qi) * v.1 + 2 * v.2, 2 * v.1 - (q - qi) * v.2)

/-- The row `(0, 1)` after `k` nn crossings: the second row of `T_nn^k`. -/
def nnRow (q qi : R) : ℕ → R × R
  | 0 => (0, 1)
  | k + 1 => nnStep q qi (nnRow q qi k)

/-- The row `(0, 1)` after `k` doubled mixed crossings: the second row of `(2T_mix)^k`. -/
def mix2Row (q qi : R) : ℕ → R × R
  | 0 => (0, 1)
  | k + 1 => mix2Step q qi (mix2Row q qi k)

/-- Second-row readout `V̂ = z·a + b`. -/
def readout (z : R) (v : R × R) : R := z * v.1 + v.2

theorem nn_row (q qi : R) (hq : q * qi = 1) (k : ℕ) :
    (q + qi) * (nnRow q qi k).1 = qi ^ k - (-q) ^ k ∧
      (q + qi) * (nnRow q qi k).2 = qi ^ (k + 1) + q * (-q) ^ k := by
  induction k with
  | zero => exact ⟨by simp [nnRow], by simp [nnRow]; ring⟩
  | succ k ih =>
    obtain ⟨h0, h1⟩ := ih
    simp only [nnRow, nnStep]
    constructor
    · rw [h1]; ring
    · linear_combination h0 - (q - qi) * h1 - (qi ^ k - (-q) ^ k) * hq

theorem nn_readout (q qi z : R) (hq : q * qi = 1) (k : ℕ) :
    (q + qi) * readout z (nnRow q qi k) = (z + qi) * qi ^ k + (q - z) * (-q) ^ k := by
  obtain ⟨h0, h1⟩ := nn_row q qi hq k
  unfold readout
  linear_combination z * h0 + h1

theorem mix2_twice (q qi : R) (hq : q * qi = 1) (v : R × R) :
    mix2Step q qi (mix2Step q qi v) = ((q + qi) ^ 2 * v.1, (q + qi) ^ 2 * v.2) := by
  simp only [mix2Step, Prod.mk.injEq]
  constructor
  · linear_combination (-4 * v.1) * hq
  · linear_combination (-4 * v.2) * hq

theorem mix2_even_row (q qi : R) (hq : q * qi = 1) (m : ℕ) :
    mix2Row q qi (2 * m) = (0, (q + qi) ^ (2 * m)) := by
  induction m with
  | zero => simp [mix2Row]
  | succ m ih =>
    have : 2 * (m + 1) = 2 * m + 1 + 1 := by ring
    rw [this]
    simp only [mix2Row]
    rw [mix2_twice q qi hq, ih]
    simp only [mul_zero, Prod.mk.injEq, true_and]
    ring

theorem mix2_even_readout (q qi z : R) (hq : q * qi = 1) (m : ℕ) :
    readout z (mix2Row q qi (2 * m)) = (q + qi) ^ (2 * m) := by
  rw [mix2_even_row q qi hq]; simp [readout]

theorem mix2_odd_readout (q qi z : R) (hq : q * qi = 1) (m : ℕ) :
    readout z (mix2Row q qi (2 * m + 1)) = (q + qi) ^ (2 * m) * (2 * z - (q - qi)) := by
  simp only [mix2Row]
  rw [mix2_even_row q qi hq]
  simp only [readout, mix2Step]
  ring

end QOU.Nuclear.ConvertingStrand
