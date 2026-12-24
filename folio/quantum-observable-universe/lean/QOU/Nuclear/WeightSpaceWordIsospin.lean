import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# Every nucleon word has the same trace on the proton and neutron weight spaces

Owner card 2026-12-07 (option A, "derive u/d"). Pure algebra over any commutative ring; no
physical reading.

Convention D fixes `u` and `d` as the two weights of `V = ⟨u, d⟩`
(`QOU.Confinement.OverStrandWeight`); the `J₄` label is the three-strand isospin multiplicity,
not `n` vs `p` (`QOU.QuarkState.FlavourDoubletFour`, scoping note). On `V^{⊗3}` the Jimbo `Ř`
acts on the weight spaces `M_{+1}` (proton, basis `uud, udu, duu`) and `M_{−1}` (neutron,
basis `ddu, dud, udd`) by the matrices below; they are `sPlus0, sPlus1, sMinus0, sMinus1` of
`QOU.QBeta.WeightSpaceNucleon`, written here over a commutative ring with `h` a ring element
and the Hecke relation `q² = hq + 1` as a hypothesis.

* `intertwine0`, `intertwine1`: the unitriangular `P = [[1, h, hq], [0, 1, h], [0, 0, 1]]`
  satisfies `P · sPlus_i = sMinus_i · P`.
* `word_trace_eq`: so every word in letters `σ_i + c·1` (averaged letters included) has
  `tr_{M_{+1}} = tr_{M_{−1}}`. This extends `trace_plus_eq_minus` (`β_Bor` only) to every word.

Reading: with flavour carried by the weight (as convention D requires) rather than by the
orientation of a letter, the Hecke trace of a nucleon word cannot tell `p` from `n`. The only
`n`–`p` difference left is the pivotal weight `q^{2T³}`; under `E = −E₀ ln(q^m T)` it gives
`E_n − E_p = 2E₀ ln q > 0` (`WeightSpaceNucleonReal.np_eq_cell`). `Ř` acts on `uu` and on `dd`
by the same eigenvalue `q`, so the production rule "`dd` crossing = `σ⁻¹`" does not come from
this representation.
-/

namespace QOU.QBeta.WeightSpaceWordIsospin

open Matrix

variable {R : Type*} [CommRing R]

/-- `σ₀` on `M_{+1}`. -/
def sP0 (q h : R) : Matrix (Fin 3) (Fin 3) R := !![q, 0, 0; 0, 0, 1; 0, 1, h]
/-- `σ₁` on `M_{+1}`. -/
def sP1 (q h : R) : Matrix (Fin 3) (Fin 3) R := !![0, 1, 0; 1, h, 0; 0, 0, q]
/-- `σ₀` on `M_{−1}`. -/
def sM0 (q h : R) : Matrix (Fin 3) (Fin 3) R := !![q, 0, 0; 0, h, 1; 0, 1, 0]
/-- `σ₁` on `M_{−1}`. -/
def sM1 (q h : R) : Matrix (Fin 3) (Fin 3) R := !![h, 1, 0; 1, 0, 0; 0, 0, q]

/-- The intertwiner `M_{+1} → M_{−1}`. -/
def P (q h : R) : Matrix (Fin 3) (Fin 3) R := !![1, h, h * q; 0, 1, h; 0, 0, 1]

/-- Its inverse. -/
def Pinv (q h : R) : Matrix (Fin 3) (Fin 3) R := !![1, -h, h ^ 2 - h * q; 0, 1, -h; 0, 0, 1]

local macro "mat3" : tactic =>
  `(tactic| (simp only [Matrix.mul_fin_three, Matrix.one_fin_three] <;> ext i j <;>
    fin_cases i <;> fin_cases j <;> simp))

theorem P_mul_Pinv (q h : R) : P q h * Pinv q h = 1 := by
  unfold P Pinv; mat3 <;> ring

theorem Pinv_mul_P (q h : R) : Pinv q h * P q h = 1 := by
  unfold P Pinv; mat3 <;> ring

theorem intertwine0 (q h : R) (hq : q * q = h * q + 1) :
    P q h * sP0 q h = sM0 q h * P q h := by
  unfold P sP0 sM0; simp only [Matrix.mul_fin_three]
  ext i j; fin_cases i <;> fin_cases j <;> simp
  all_goals first
    | ring1
    | linear_combination h * hq
    | linear_combination (-h) * hq

theorem intertwine1 (q h : R) (hq : q * q = h * q + 1) :
    P q h * sP1 q h = sM1 q h * P q h := by
  unfold P sP1 sM1; simp only [Matrix.mul_fin_three]
  ext i j; fin_cases i <;> fin_cases j <;> simp
  all_goals first
    | ring1
    | linear_combination h * hq
    | linear_combination (-h) * hq

/-- A letter `σ_g + c·1` on `M_{+1}` (`g = false` is `σ₀`, `true` is `σ₁`). -/
def letterPlus (q h : R) : Bool × R → Matrix (Fin 3) (Fin 3) R
  | (false, c) => sP0 q h + c • 1
  | (true, c) => sP1 q h + c • 1

/-- The same letter on `M_{−1}`. -/
def letterMinus (q h : R) : Bool × R → Matrix (Fin 3) (Fin 3) R
  | (false, c) => sM0 q h + c • 1
  | (true, c) => sM1 q h + c • 1

theorem intertwine_letter (q h : R) (hq : q * q = h * q + 1) (l : Bool × R) :
    P q h * letterPlus q h l = letterMinus q h l * P q h := by
  rcases l with ⟨g, c⟩
  cases g
  · simp only [letterPlus, letterMinus, mul_add, add_mul, intertwine0 q h hq, Matrix.mul_smul,
      Matrix.smul_mul, mul_one, one_mul]
  · simp only [letterPlus, letterMinus, mul_add, add_mul, intertwine1 q h hq, Matrix.mul_smul,
      Matrix.smul_mul, mul_one, one_mul]

/-- The word on `M_{+1}`, a product of letters. -/
def wordPlus (q h : R) (w : List (Bool × R)) : Matrix (Fin 3) (Fin 3) R :=
  (w.map (letterPlus q h)).prod

/-- The word on `M_{−1}`. -/
def wordMinus (q h : R) (w : List (Bool × R)) : Matrix (Fin 3) (Fin 3) R :=
  (w.map (letterMinus q h)).prod

theorem intertwine_word (q h : R) (hq : q * q = h * q + 1) (w : List (Bool × R)) :
    P q h * wordPlus q h w = wordMinus q h w * P q h := by
  induction w with
  | nil => simp [wordPlus, wordMinus]
  | cons l w ih =>
    simp only [wordPlus, wordMinus, List.map_cons, List.prod_cons] at ih ⊢
    rw [← mul_assoc, intertwine_letter q h hq, mul_assoc, ih, mul_assoc]

/-- **Every nucleon word has equal trace on the proton and neutron weight spaces.** -/
theorem word_trace_eq (q h : R) (hq : q * q = h * q + 1) (w : List (Bool × R)) :
    trace (wordPlus q h w) = trace (wordMinus q h w) := by
  have e := intertwine_word q h hq w
  calc trace (wordPlus q h w) = trace (Pinv q h * (P q h * wordPlus q h w)) := by
        rw [← mul_assoc, Pinv_mul_P, one_mul]
    _ = trace (Pinv q h * (wordMinus q h w * P q h)) := by rw [e]
    _ = trace (P q h * (Pinv q h * wordMinus q h w)) := by
        rw [← mul_assoc, Matrix.trace_mul_comm]
    _ = trace (wordMinus q h w) := by rw [← mul_assoc, P_mul_Pinv, one_mul]

end QOU.QBeta.WeightSpaceWordIsospin
