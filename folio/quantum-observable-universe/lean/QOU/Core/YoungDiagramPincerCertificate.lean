import HeckeTemperleyLieb.YoungDiagramKernel
import HeckeTemperleyLieb.YoungDiagramTransposeBridge
import Mathlib.Tactic.IntervalCases

/-!
# The integer certificate for the Young-diagram kernel pincer, `3 ≤ k ≤ 14`

Integer side of `QOU.Transcendental.BraidsAndKnots.YoungDiagramPincerRemainderBounds`:

* `binLogFloor`: the floor of `log₂ x` by structural recursion with fuel, with the two power
  bounds `pow_binLogFloor_le` and `lt_pow_binLogFloor_succ`;
* `factorial_lt_two_pow_sq`: `n! < 2^{n² + 1}`, so `sytDim_pow_lt_two_pow`: `(f^λ)^Q < 2^{Q(k² + 1) + 1}`
  for every partition `λ ⊢ k`, which bounds the fuel needed;
* `PincerCertProp Q k`: a decidable conjunction of integer inequalities, and
  `pincerCertProp_eight_of_le_fourteen`: it holds at `Q = 8` for `3 ≤ k ≤ 14`, by evaluation.

Everything here is about natural numbers and integers. The comparison with the real logarithm,
`ln 2 > 0.6931471803`, is the archimedean step and stays in the transcendental module.
-/

set_option autoImplicit false

namespace QOU.Core.YoungDiagramPincerCertificate

open QOU.BraidsAndKnots QOU.BraidsAndKnots.YoungDiagramKernel QOU.BraidsAndKnots.YoungDiagramTransposeBridge

/-- Structural-recursion floor of `log₂ x` with fuel `fuel` (pure kernel `iota`-reducible). -/
def binLogFloor : ℕ → ℕ → ℕ
  | 0, _ => 0
  | _ + 1, 0 => 0
  | _ + 1, 1 => 0
  | fuel + 1, x => binLogFloor fuel (x / 2) + 1


/-- Lower power bound: `2 ^ binLogFloor fuel x ≤ x` for every `fuel` and `1 ≤ x`. -/
theorem pow_binLogFloor_le : ∀ (fuel x : ℕ), 1 ≤ x → 2 ^ binLogFloor fuel x ≤ x
  | 0, x, hx => by simp [binLogFloor, hx]
  | fuel + 1, 0, hx => by omega
  | fuel + 1, 1, _ => by simp [binLogFloor]
  | fuel + 1, x + 2, _ => by
      have hdiv : 1 ≤ (x + 2) / 2 := by omega
      have ih := pow_binLogFloor_le fuel ((x + 2) / 2) hdiv
      have hstep : binLogFloor (fuel + 1) (x + 2) = binLogFloor fuel ((x + 2) / 2) + 1 := rfl
      rw [hstep, Nat.pow_succ]
      omega


/-- Upper power bound: `x < 2 ^ (binLogFloor fuel x + 1)` whenever `x < 2 ^ (fuel + 1)`. -/
theorem lt_pow_binLogFloor_succ :
    ∀ (fuel x : ℕ), x < 2 ^ (fuel + 1) → x < 2 ^ (binLogFloor fuel x + 1)
  | 0, x, hx => by simpa [binLogFloor] using hx
  | fuel + 1, 0, _ => by simp [binLogFloor]
  | fuel + 1, 1, _ => by simp [binLogFloor]
  | fuel + 1, x + 2, hx => by
      have hpow : 2 ^ (fuel + 1 + 1) = 2 ^ (fuel + 1) * 2 := Nat.pow_succ 2 (fuel + 1)
      have hdiv_lt : (x + 2) / 2 < 2 ^ (fuel + 1) := by omega
      have ih := lt_pow_binLogFloor_succ fuel ((x + 2) / 2) hdiv_lt
      have hstep : binLogFloor (fuel + 1) (x + 2) = binLogFloor fuel ((x + 2) / 2) + 1 := rfl
      rw [hstep, Nat.pow_succ]
      omega


/-- Elementary factorial upper bound `n! < 2 ^ (n * n + 1)`. -/
theorem factorial_lt_two_pow_sq : ∀ n : ℕ, n.factorial < 2 ^ (n * n + 1)
  | 0 => by decide
  | n + 1 => by
      have ih := factorial_lt_two_pow_sq n
      have hn : n + 1 ≤ 2 ^ (n + 1) := le_of_lt (Nat.lt_two_pow_self)
      have hmul : (n + 1) * n.factorial < 2 ^ (n + 1) * 2 ^ (n * n + 1) :=
        Nat.mul_lt_mul_of_le_of_lt hn ih (Nat.pos_of_ne_zero (by positivity))
      have hexp : (n + 1) + (n * n + 1) ≤ (n + 1) * (n + 1) + 1 := by
        have e : n + 1 + (n * n + 1) + n = (n + 1) * (n + 1) + 1 := by ring
        omega
      have hpow : 2 ^ ((n + 1) + (n * n + 1)) ≤ 2 ^ ((n + 1) * (n + 1) + 1) :=
        Nat.pow_le_pow_right (by decide : 1 ≤ 2) hexp
      rw [← Nat.pow_add] at hmul
      rw [Nat.factorial_succ]
      exact lt_of_lt_of_le hmul hpow


/-- For any `l ∈ partsOf k`, `(sytDim l)^Q < 2 ^ (Q * (k * k + 1) + 1)`. -/
theorem sytDim_pow_lt_two_pow (Q k : ℕ) (l : List ℕ) (hl : l ∈ partsOf k) :
    sytDim l ^ Q < 2 ^ (Q * (k * k + 1) + 1) := by
  obtain ⟨hsum, _, _⟩ := partsOf_facts k l hl
  have hdim_le : sytDim l ≤ k.factorial := by
    unfold sytDim
    rw [hsum]
    exact Nat.div_le_self k.factorial (hookProd l)
  have hlt : sytDim l < 2 ^ (k * k + 1) := lt_of_le_of_lt hdim_le (factorial_lt_two_pow_sq k)
  by_cases hQ0 : Q = 0
  · subst hQ0
    simp
  · have hpow_lt : sytDim l ^ Q < (2 ^ (k * k + 1)) ^ Q :=
      Nat.pow_lt_pow_left hlt hQ0
    rw [← Nat.pow_mul, Nat.mul_comm] at hpow_lt
    exact lt_of_lt_of_le hpow_lt
      (Nat.pow_le_pow_right (by decide : 1 ≤ 2) (Nat.le_succ _))


/-- Branch-signed structural binary-logarithm numerator coefficient at fuel `fuel`. -/
def log2UpperCoeff (Q fuel f : ℕ) (w3 : ℤ) : ℕ :=
  if f ≤ 1 then 0
  else if 0 ≤ w3 then binLogFloor fuel (f ^ Q) + 1
  else binLogFloor fuel (f ^ Q)


/-- Computable integer upper-bound numerator for `Q · k! · covLnF k / ln 2` at fuel `Q * (k * k + 1)`. -/
def covLnUpperNum (Q k : ℕ) : ℤ :=
  let fuel := Q * (k * k + 1)
  ((partsOf k).map (fun l =>
    (sytDim l : ℤ) ^ 2 * omega3 k l
      * (log2UpperCoeff Q fuel (sytDim l) (omega3 k l) : ℤ))).sum


/-- Kernel-decidable pure-`ℤ` proposition certifying both strict pincer legs at resolution `Q`. -/
def PincerCertProp (Q k : ℕ) : Prop :=
  kernelValue k < 0 ∧ covLnUpperNum Q k < 0 ∧
    2 * covLnUpperNum Q k * 6931471803 * cubeSum k <
      kernelValue k * (Q : ℤ) * (k.factorial : ℤ) * 10000000000


/-- Decidability instance for `PincerCertProp Q k` (pure `ℤ` inequality conjunction). -/
instance instDecidablePincerCertProp (Q k : ℕ) : Decidable (PincerCertProp Q k) := by
  unfold PincerCertProp
  infer_instance


set_option maxRecDepth 1000000 in
set_option maxHeartbeats 16000000 in
/-- **Kernel-evaluated `Q = 8` binary-logarithm certificate across `3 ≤ k ≤ 14`.** -/
theorem pincerCertProp_eight_of_le_fourteen (k : ℕ) (hk3 : 3 ≤ k) (hk14 : k ≤ 14) :
    PincerCertProp 8 k := by
  interval_cases k <;> decide



end QOU.Core.YoungDiagramPincerCertificate
