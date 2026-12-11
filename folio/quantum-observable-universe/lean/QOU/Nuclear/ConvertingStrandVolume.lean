import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# The converting strand of a β⁻ chain: exact traced volumes

Diagnostic for bean `qou-sq2r` (2026-12-11). In the chains of
`computations/spectral_decomposition_qvalue_d.py` (protons first), the converting
nucleon's own generator carries `T_nn^(N−1)` in the parent and `T_mix^(N−1)` in the
daughter. Its traced volume is the second-row readout `V̂ = z·M₂₁ + M₂₂`
(`QOU.Interactions.CorrectedReadout.readout`).

Everything is over a commutative ring `R` with a unit `q` (`q * qi = 1`), `h = q − qi`.
The mixed crossing is used doubled, `2·T_mix = [[h, 2], [2, −h]]`, so no `1/2` appears.

* `nn_pow_row`: `[2]·(T_nn^k)₂₁ = qi^k − (−q)^k`, `[2]·(T_nn^k)₂₂ = qi^(k+1) + q·(−q)^k`,
  `[2] = q + qi`. These are the spectral projectors of `T_nn` (eigenvalues `qi`, `−q`;
  the Hecke generator has eigenvalues `q`, `−q⁻¹`, Jones 1987).
* `nn_pow_readout`: `[2]·V̂(T_nn^k) = (z + qi)·qi^k + (q − z)·(−q)^k`.
* `mix2_sq`: `(2·T_mix)² = [2]²·1`: the two eigenvalues `±[2]/2` have equal size.
* `mix2_pow_even`, `mix2_pow_odd`: `V̂((2T_mix)^(2m)) = [2]^(2m)`,
  `V̂((2T_mix)^(2m+1)) = [2]^(2m)·(2z − h)`.

So the converting strand's volume ratio depends on the parity of `N − 1`, and for large
`k` the sign of `V̂(T_nn^k)` is that of `(q − z)(−1)^k`.
-/

namespace QOU.Nuclear.ConvertingStrand

open Matrix

variable {R : Type*} [CommRing R]

/-- `T_nn = [[0, 1], [1, −h]]`, `h = q − qi`. -/
def Tnn (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![0, 1; 1, -(q - qi)]

/-- Doubled mixed crossing `2·T_mix = [[h, 2], [2, −h]]`. -/
def Tmix2 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q - qi, 2; 2, -(q - qi)]

/-- Second-row readout `V̂ = z·M₂₁ + M₂₂`. -/
def readout (z : R) (M : Matrix (Fin 2) (Fin 2) R) : R := z * M 1 0 + M 1 1

theorem nn_pow_row (q qi : R) (hq : q * qi = 1) (k : ℕ) :
    (q + qi) * (Tnn q qi ^ k) 1 0 = qi ^ k - (-q) ^ k ∧
      (q + qi) * (Tnn q qi ^ k) 1 1 = qi ^ (k + 1) + q * (-q) ^ k := by
  induction k with
  | zero => exact ⟨by simp, by simp; ring⟩
  | succ k ih =>
    obtain ⟨h0, h1⟩ := ih
    have e0 : (Tnn q qi ^ (k + 1)) 1 0 = (Tnn q qi ^ k) 1 1 := by
      rw [pow_succ, mul_apply, Fin.sum_univ_two]; simp [Tnn]
    have e1 : (Tnn q qi ^ (k + 1)) 1 1 =
        (Tnn q qi ^ k) 1 0 - (q - qi) * (Tnn q qi ^ k) 1 1 := by
      rw [pow_succ, mul_apply, Fin.sum_univ_two]; simp [Tnn]; ring
    rw [e0, e1]
    constructor
    · rw [h1]; ring
    · linear_combination h0 - (q - qi) * h1 - (qi ^ k - (-q) ^ k) * hq

theorem nn_pow_readout (q qi z : R) (hq : q * qi = 1) (k : ℕ) :
    (q + qi) * readout z (Tnn q qi ^ k) = (z + qi) * qi ^ k + (q - z) * (-q) ^ k := by
  obtain ⟨h0, h1⟩ := nn_pow_row q qi hq k
  unfold readout
  linear_combination z * h0 + h1

theorem mix2_sq (q qi : R) (hq : q * qi = 1) :
    Tmix2 q qi ^ 2 = (q + qi) ^ 2 • (1 : Matrix (Fin 2) (Fin 2) R) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Tmix2, sq, mul_apply, Fin.sum_univ_two] <;>
    first | (linear_combination (4 : R) * hq) | (linear_combination (-4 : R) * hq) | ring

theorem mix2_pow_even (q qi : R) (hq : q * qi = 1) (m : ℕ) :
    Tmix2 q qi ^ (2 * m) = (q + qi) ^ (2 * m) • (1 : Matrix (Fin 2) (Fin 2) R) := by
  rw [pow_mul, mix2_sq q qi hq, smul_pow, one_pow, ← pow_mul]

theorem mix2_pow_even_readout (q qi z : R) (hq : q * qi = 1) (m : ℕ) :
    readout z (Tmix2 q qi ^ (2 * m)) = (q + qi) ^ (2 * m) := by
  rw [mix2_pow_even q qi hq]; simp [readout]

theorem mix2_pow_odd_readout (q qi z : R) (hq : q * qi = 1) (m : ℕ) :
    readout z (Tmix2 q qi ^ (2 * m + 1)) = (q + qi) ^ (2 * m) * (2 * z - (q - qi)) := by
  rw [pow_succ, mix2_pow_even q qi hq]
  simp [readout, Tmix2, mul_apply, Fin.sum_univ_two]
  ring

end QOU.Nuclear.ConvertingStrand
