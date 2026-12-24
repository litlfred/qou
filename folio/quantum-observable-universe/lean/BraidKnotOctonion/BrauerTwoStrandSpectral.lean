import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

/-!
# The spectral decomposition of a Brauer pair `P, K`

In any algebra `R` over a commutative ring `k`, let `P, K ∈ R` satisfy the two-strand Brauer
relations `P² = 1`, `K² = N K`, `P K = K P = ε K` with `ε² = 1`, and let `2` and `N` be units
of `k` (given by inverses `i₂`, `i_N`). Then

* `e₀ = K / N`, `e_S = ½(1 + P) − ½(1 + ε) e₀`, `e_A = ½(1 − P) − ½(1 − ε) e₀`
  are orthogonal idempotents with sum `1`;
* `P` acts on them by `1, −1, ε`;
* `½(P − K) = ½ e_S − ½ e_A + ½(ε − N) e₀`.

For `P` the flip and `K` the contraction of a nondegenerate form of sign `ε` on `V ⊗ V`
(`KohnoBCDCasimir.e0`, `eS`, `eA`), this is the decomposition into the symmetric, antisymmetric
and trivial parts, and `½(P − K)` is the split Casimir of `so(N)` (`ε = 1`) or `sp(N)` (`ε = −1`)
(`KohnoBCDCasimir.casimirOp_eq_spectral`). Stated for an abstract algebra so that the same
lemma serves every pair of strands of the KZ system. No field, no analysis.
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BrauerSpectral

variable {k R : Type*} [CommRing k] [Ring R] [Algebra k R]

/-- The hypotheses: a two-strand Brauer pair with `2` and `N` invertible. -/
structure BrauerPair (P K : R) (ε nN i2 iN : k) : Prop where
  pp : P * P = 1
  kk : K * K = nN • K
  pk : P * K = ε • K
  kp : K * P = ε • K
  εε : ε * ε = 1
  two : 2 * i2 = 1
  enN : nN * iN = 1

variable (P K : R) (ε nN i2 iN : k)

/-- `p = ½(1 + P)`, the projection onto the `P = 1` part. -/
def pS : R := i2 • (1 + P)
/-- `c = ½(1 + ε)`: `1` for a symmetric form, `0` for an alternating one. -/
def cS : k := i2 * (1 + ε)
/-- `e₀ = K / N`. -/
def e0 : R := iN • K
/-- `e_S = p − c e₀ = ½(1 + P) − ½(1 + ε) e₀`. -/
def eS : R := pS P i2 - cS ε i2 • e0 K iN
/-- `e_A = (1 − p) − (1 − c) e₀ = ½(1 − P) − ½(1 − ε) e₀`. -/
def eA : R := (1 - pS P i2) - (1 - cS ε i2) • e0 K iN

/-- The family `(e_S, e_A, e₀)`. -/
def fam : Fin 3 → R := ![eS P K ε i2 iN, eA P K ε i2 iN, e0 K iN]

/-- The eigenvalues `(½, −½, ½(ε − N))` of `½(P − K)`. -/
def lamF : Fin 3 → k := ![i2, -i2, i2 * (ε - nN)]

/-- The eigenvalues `(1, −1, ε)` of `P`. -/
def pF : Fin 3 → k := ![1, -1, ε]

variable {P K ε nN i2 iN}

section Base
variable (h : BrauerPair P K ε nN i2 iN)
include h

theorem pS_mul_pS : pS P i2 * pS P i2 = pS P i2 := by
  have h2 := h.two
  simp only [pS, smul_mul_smul_comm, mul_add, add_mul, one_mul, mul_one, h.pp]
  match_scalars <;> linear_combination i2 * h2

theorem e0_mul_e0 : e0 K iN * e0 K iN = e0 K iN := by
  have hN := h.enN
  simp only [e0, smul_mul_smul_comm, h.kk, smul_smul]
  match_scalars; linear_combination iN * hN

theorem pS_mul_e0 : pS P i2 * e0 K iN = cS ε i2 • e0 K iN := by
  simp only [pS, cS, e0, smul_mul_smul_comm, add_mul, one_mul, h.pk, smul_smul]
  match_scalars; ring

theorem e0_mul_pS : e0 K iN * pS P i2 = cS ε i2 • e0 K iN := by
  simp only [pS, cS, e0, smul_mul_smul_comm, mul_add, mul_one, h.kp, smul_smul]
  match_scalars; ring

theorem cS_mul_cS : cS ε i2 * cS ε i2 = cS ε i2 := by
  have h2 := h.two; have hε := h.εε
  simp only [cS]; linear_combination i2 ^ 2 * hε + i2 * (1 + ε) * h2

end Base

theorem fam_sum : ∑ j, fam P K ε i2 iN j = 1 := by
  simp only [fam, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, eS, eA]
  module

theorem fam_mul (h : BrauerPair P K ε nN i2 iN) (i j : Fin 3) :
    fam P K ε i2 iN i * fam P K ε i2 iN j = if i = j then fam P K ε i2 iN j else 0 := by
  have hc := cS_mul_cS h
  fin_cases i <;> fin_cases j <;>
  simp only [fam, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, eS, eA,
    mul_sub, sub_mul, smul_mul_smul_comm, mul_smul_comm, smul_mul_assoc, one_mul, mul_one,
    pS_mul_pS h, e0_mul_e0 h, pS_mul_e0 h, e0_mul_pS h, smul_smul, if_true, if_false,
    Fin.reduceEq] <;>
  match_scalars <;> first | ring1 | linear_combination hc | linear_combination -hc

theorem P_mul_pS (h : BrauerPair P K ε nN i2 iN) : P * pS P i2 = pS P i2 := by
  simp only [pS, mul_smul_comm, mul_add, mul_one, h.pp, add_comm P]

theorem P_mul_one_sub_pS (h : BrauerPair P K ε nN i2 iN) :
    P * (1 - pS P i2) = -(1 - pS P i2) := by
  have h2 := h.two
  rw [mul_sub, mul_one, P_mul_pS h]
  simp only [pS]
  match_scalars <;> first | linear_combination h2 | linear_combination -h2

theorem P_mul_e0 (h : BrauerPair P K ε nN i2 iN) : P * e0 K iN = ε • e0 K iN := by
  simp only [e0, mul_smul_comm, h.pk, smul_smul, mul_comm iN]

theorem P_mul_fam (h : BrauerPair P K ε nN i2 iN) (j : Fin 3) :
    P * fam P K ε i2 iN j = pF ε j • fam P K ε i2 iN j := by
  have h2 := h.two; have hε := h.εε
  fin_cases j <;>
  simp only [fam, pF, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, eS, eA,
    mul_sub, mul_smul_comm, P_mul_pS h, P_mul_one_sub_pS h, P_mul_e0 h, smul_smul, cS] <;>
  match_scalars <;> first | ring1 | linear_combination i2 * hε | linear_combination -(i2 * hε) |
    linear_combination (1 + ε) * h2 - i2 * hε | linear_combination -((1 + ε) * h2) + i2 * hε |
    linear_combination (1 + ε) * h2 + i2 * hε | linear_combination -((1 + ε) * h2) - i2 * hε

theorem half_sub_eq (h : BrauerPair P K ε nN i2 iN) :
    i2 • (P - K) = ∑ j, lamF ε nN i2 j • fam P K ε i2 iN j := by
  have h2 := h.two; have hN := h.enN
  simp only [fam, lamF, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, eS, eA, e0, pS, cS]
  match_scalars <;> grind

theorem comm_half_sub (h : BrauerPair P K ε nN i2 iN) :
    P * (i2 • (P - K)) = (i2 • (P - K)) * P := by
  simp only [mul_smul_comm, smul_mul_assoc, mul_sub, sub_mul, h.pp, h.pk, h.kp]

end QOU.KohnoBCD.BrauerSpectral
