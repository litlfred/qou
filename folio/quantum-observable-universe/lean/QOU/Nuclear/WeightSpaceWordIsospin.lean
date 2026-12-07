import QOU.Nuclear.WeightSpaceNucleon
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# Every nucleon word has the same trace on the proton and neutron weight spaces

Owner card 2026-12-07 (option A, "derive u/d"). Pure algebra; no physical reading.

Convention D fixes `u` and `d` as the two weights of `V = ⟨u, d⟩`
(`QOU.Confinement.OverStrandWeight`); the `J₄` label is the three-strand isospin multiplicity,
not `n` vs `p` (`QOU.QuarkState.FlavourDoubletFour`, scoping note). On `V^{⊗3}` the Jimbo
`Ř` acts on the weight spaces `M_{+1}` (proton, `uud`) and `M_{−1}` (neutron, `udd`) by the
matrices `sPlus0, sPlus1` and `sMinus0, sMinus1` of `QOU.QBeta.WeightSpaceNucleon`.

* `intertwine0`, `intertwine1`: the unitriangular `P = [[1, h, hq], [0, 1, h], [0, 0, 1]]`
  satisfies `P · sPlus_i = sMinus_i · P` at `h = q − q⁻¹`.
* `word_trace_eq`: so for every word in the letters `σ_i + c·1` (any coefficients, so averaged
  letters included), `tr_{M_{+1}} = tr_{M_{−1}}`. This extends `trace_plus_eq_minus` (`β_Bor`
  only) to every word.

Reading: with flavour carried by the weight (as convention D requires) rather than by the
orientation of a letter, the Hecke trace of a nucleon word cannot tell `p` from `n`. The only
`n`–`p` difference left is the pivotal weight `q^{2T³}`, `q` for `p` and `q⁻¹` for `n`, and under
the energy map `E = −E₀ ln(q^m T)` that gives `E_n − E_p = 2E₀ ln q > 0`
(`WeightSpaceNucleonReal.np_eq_cell`): the neutron above the proton. Also, `Ř` acts on `uu`
and on `dd` by the same eigenvalue `q`, so the production rule "`dd` crossing = `σ⁻¹`" does not
come from this representation.
-/

namespace QOU.QBeta.WeightSpaceWordIsospin

open Matrix QOU.QBeta.WeightSpaceNucleon

variable {R : Type*} [Field R]

/-- The intertwiner `M_{+1} → M_{−1}`. -/
def P (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1, q - q⁻¹, (q - q⁻¹) * q; 0, 1, q - q⁻¹; 0, 0, 1]

/-- Its inverse. -/
def Pinv (q : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1, -(q - q⁻¹), (q - q⁻¹) ^ 2 - (q - q⁻¹) * q; 0, 1, -(q - q⁻¹); 0, 0, 1]

local macro "mat3" : tactic =>
  `(tactic| (simp only [Matrix.mul_fin_three, Matrix.one_fin_three] <;> ext i j <;>
    fin_cases i <;> fin_cases j <;> simp <;> (try field_simp) <;> ring))

theorem P_mul_Pinv (q : R) : P q * Pinv q = 1 := by unfold P Pinv; mat3

theorem Pinv_mul_P (q : R) : Pinv q * P q = 1 := by unfold P Pinv; mat3

theorem intertwine0 (q : R) (hq : q ≠ 0) :
    P q * sPlus0 q (q - q⁻¹) = sMinus0 q (q - q⁻¹) * P q := by
  unfold P sPlus0 sMinus0; mat3

theorem intertwine1 (q : R) (hq : q ≠ 0) :
    P q * sPlus1 q (q - q⁻¹) = sMinus1 q (q - q⁻¹) * P q := by
  unfold P sPlus1 sMinus1; mat3

/-- A letter `σ_g + c·1` on `M_{+1}` (`g = false` is `σ₀`, `true` is `σ₁`). -/
def letterPlus (q : R) : Bool × R → Matrix (Fin 3) (Fin 3) R
  | (false, c) => sPlus0 q (q - q⁻¹) + c • 1
  | (true, c) => sPlus1 q (q - q⁻¹) + c • 1

/-- The same letter on `M_{−1}`. -/
def letterMinus (q : R) : Bool × R → Matrix (Fin 3) (Fin 3) R
  | (false, c) => sMinus0 q (q - q⁻¹) + c • 1
  | (true, c) => sMinus1 q (q - q⁻¹) + c • 1

theorem intertwine_letter (q : R) (hq : q ≠ 0) (l : Bool × R) :
    P q * letterPlus q l = letterMinus q l * P q := by
  rcases l with ⟨g, c⟩
  cases g
  · simp only [letterPlus, letterMinus, mul_add, add_mul, intertwine0 q hq, Matrix.mul_smul,
      Matrix.smul_mul, mul_one, one_mul]
  · simp only [letterPlus, letterMinus, mul_add, add_mul, intertwine1 q hq, Matrix.mul_smul,
      Matrix.smul_mul, mul_one, one_mul]

/-- The word, a product of letters. -/
def wordPlus (q : R) (w : List (Bool × R)) : Matrix (Fin 3) (Fin 3) R := (w.map (letterPlus q)).prod

def wordMinus (q : R) (w : List (Bool × R)) : Matrix (Fin 3) (Fin 3) R :=
  (w.map (letterMinus q)).prod

theorem intertwine_word (q : R) (hq : q ≠ 0) (w : List (Bool × R)) :
    P q * wordPlus q w = wordMinus q w * P q := by
  induction w with
  | nil => simp [wordPlus, wordMinus]
  | cons l w ih =>
    simp only [wordPlus, wordMinus, List.map_cons, List.prod_cons] at ih ⊢
    rw [← mul_assoc, intertwine_letter q hq, mul_assoc, ih, mul_assoc]

/-- **Every nucleon word has equal trace on the proton and neutron weight spaces.** -/
theorem word_trace_eq (q : R) (hq : q ≠ 0) (w : List (Bool × R)) :
    trace (wordPlus q w) = trace (wordMinus q w) := by
  have h := intertwine_word q hq w
  calc trace (wordPlus q w) = trace (Pinv q * (P q * wordPlus q w)) := by
        rw [← mul_assoc, Pinv_mul_P, one_mul]
    _ = trace (Pinv q * (wordMinus q w * P q)) := by rw [h]
    _ = trace (P q * (Pinv q * wordMinus q w)) := by
        rw [← mul_assoc, Matrix.trace_mul_comm]
    _ = trace (wordMinus q w) := by rw [← mul_assoc, P_mul_Pinv, one_mul]

end QOU.QBeta.WeightSpaceWordIsospin
