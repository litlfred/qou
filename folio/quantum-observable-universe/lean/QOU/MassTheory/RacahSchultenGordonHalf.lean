/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.QuantumSixJ.RacahRecurrence
import QOU.MassTheory.RacahSumLoopVariableBridge

/-!
# The q-Schulten–Gordon recursion in Racah data, and half-integer spins

Human statement (see `docs/audits/2026-12-04-racah-schulten-gordon.md`, §Half-integer spins):

The Racah sum depends on the spins only through the four face sums `aᵢ` and three
opposite-pair sums `bₖ`, with `a₁+a₂+a₃+a₄ = b₁+b₂+b₃`. These are integers for half-integer
spins whose faces have integer perimeter. For every unit `q` of every commutative ring, with no
condition on `q`:

* `racahTermAB_mul_denominators`: each term is `[z+1]` times a balanced `q`-multinomial
  (integrality over `ℤ[q, q⁻¹]`), whenever `Σaᵢ = Σbₖ`.
* `qSchultenGordon_AB`: the recursion `cupAB · S⁺ + pAB · S + cdnAB · S⁻ = 0`. It is
  `MathlibExt.QuantumSixJ.racahSum_three_term` at `δ = q + q⁻¹`, which eliminates two sums from
  three contiguous relations. No triangle hypotheses.
* Half-integer spins: `racahSumHalf` (doubled labels `Jᵢ = 2jᵢ`), `racahSumHalf_even`
  (even labels give the integer-spin sum), `racahHalf_term_mul_denominators` and
  `qSchultenGordon_half`.

Taylor–Woodward Prop. 4.1.1 (Cited result: arxiv-math-0305113v3#proposition:4.1.1).
No `sorry`, no axiom, no `ℝ`/`ℂ`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.MassTheory.RacahSchultenGordon

open Finset MathlibExt.QuantumSixJ

section RacahData

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The balanced quantum integer at an integer index, `[-n] = -[n]`. -/
def qZ (n : ℤ) : R := zInt (loopOf q) n

theorem qZ_natCast (n : ℕ) : qZ q n = qintB q n := (qintB_eq_qInt q n).symm

/-- The seven factorial arguments in Racah data. -/
def partsAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ z : ℕ) : List ℕ :=
  [z - a₁, z - a₂, z - a₃, z - a₄, b₁ - z, b₂ - z, b₃ - z]

/-- Lower end of the range. -/
def loAB (a₁ a₂ a₃ a₄ : ℕ) : ℕ := max (max a₁ a₂) (max a₃ a₄)

/-- Upper end of the range. -/
def hiAB (b₁ b₂ b₃ : ℕ) : ℕ := min (min b₁ b₂) b₃

/-- The balanced Racah sum in Racah data (any face sums `aᵢ`, pair sums `bₖ`). -/
def racahSumAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℕ) : R :=
  ∑ z ∈ Icc (loAB a₁ a₂ a₃ a₄) (hiAB b₁ b₂ b₃),
    (-1 : R) ^ z * (qintB q (z + 1) * qmultB q (partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ z))

/-- The integer-spin Racah sum is the Racah-data sum at its face and pair sums. -/
theorem racahSumB_eq_AB (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) :
    racahSumB q j₁ j₂ j₃ j₄ j₅ j₆ = racahSumAB q (j₁ + j₂ + j₃) (j₁ + j₅ + j₆) (j₂ + j₄ + j₆)
      (j₃ + j₄ + j₅) (j₁ + j₂ + j₄ + j₅) (j₁ + j₃ + j₄ + j₆) (j₂ + j₃ + j₅ + j₆) := rfl

/-- **Integrality in Racah data.** If `a₁+a₂+a₃+a₄ = b₁+b₂+b₃`, each term
`[z+1] · qmultB(parts)` clears the seven factorials: it equals `[z+1]! / Π [part]!`. -/
theorem racahTermAB_mul_denominators (a₁ a₂ a₃ a₄ b₁ b₂ b₃ z : ℕ)
    (hsum : a₁ + a₂ + a₃ + a₄ = b₁ + b₂ + b₃)
    (hz : z ∈ Icc (loAB a₁ a₂ a₃ a₄) (hiAB b₁ b₂ b₃)) :
    qintB q (z + 1) * qmultB q (partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ z)
        * ((partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ z).map (qfactB q)).prod = qfactB q (z + 1) := by
  have hs : (partsAB a₁ a₂ a₃ a₄ b₁ b₂ b₃ z).sum = z := by
    simp only [loAB, hiAB, mem_Icc, max_le_iff, le_min_iff] at hz
    simp only [partsAB, List.sum_cons, List.sum_nil]
    omega
  rw [mul_assoc, qmultB_mul_prod, hs, qfactB_succ]

/-- The Racah-data sum is the loop-variable Racah sum at `δ = q + q⁻¹`. -/
theorem racahSumAB_eq_racahSum (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℕ) :
    racahSumAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ = racahSum (loopOf q) ![a₁, a₂, a₃, a₄] ![b₁, b₂, b₃] := by
  have hlo : loAB a₁ a₂ a₃ a₄ = racahLo ![a₁, a₂, a₃, a₄] := by simp [loAB, racahLo]
  have hhi : hiAB b₁ b₂ b₃ = racahHi ![b₁, b₂, b₃] := by simp [hiAB, racahHi]
  unfold racahSumAB racahSum
  rw [hlo, hhi]
  refine sum_congr rfl fun z _ => ?_
  rw [racahTerm, qintB_eq_qInt, qmultB_eq_qMult]
  simp [partsAB, racahParts, List.ofFn_succ]

/-- The Racah-data sum with the third face sum moved to the front. -/
theorem racahSumAB_eq_racahSum' (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℕ) :
    racahSumAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ = racahSum (loopOf q) ![a₃, a₁, a₂, a₄] ![b₁, b₂, b₃] := by
  rw [racahSumAB_eq_racahSum, ← racahSum_comp_perm _ ![a₃, a₁, a₂, a₄] ![b₁, b₂, b₃]
    (Equiv.swap 0 1 * Equiv.swap 1 2) 1]
  congr 1
  funext i
  fin_cases i <;> rfl

/-- Leading coefficient in Racah data: `[J][b₁-a₄+1][b₂-a₃+1][b₁-a₃+1][b₂-a₄+1]`,
`J = a₁ + a₂ - b₃ = 2j`. -/
def cupAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℤ) : R := qZ q (a₁ + a₂ - b₃) * qZ q (b₁ - a₄ + 1) * qZ q (b₂ - a₃ + 1) * qZ q (b₁ - a₃ + 1) * qZ q (b₂ - a₄ + 1)

/-- Trailing coefficient in Racah data: `[J+2][b₃-a₂+1][a₁+1][b₃-a₁+1][a₂+1]`. -/
def cdnAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℤ) : R := qZ q (a₁ + a₂ - b₃ + 2) * qZ q (b₃ - a₂ + 1) * qZ q (a₁ + 1) * qZ q (b₃ - a₁ + 1) * qZ q (a₂ + 1)

/-- Middle coefficient in Racah data (Taylor–Woodward's `P`). -/
def pAB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℤ) : R :=
  (qZ q (a₁ + a₂ - b₃) * qZ q (a₁ + a₂ - b₃ + 1) * qZ q (a₁ + a₂ - b₃ + 2) * qZ q (a₄ + 1) * qZ q (b₃ - a₃) - qZ q (a₁ + a₂ - b₃) * qZ q (b₃ - a₂) * qZ q (b₁ - a₄ + 1) * qZ q (b₃ - a₁) * qZ q (b₂ - a₄ + 1) - qZ q (a₁ + a₂ - b₃ + 2) * qZ q (a₁ + 1) * qZ q (b₂ - a₃) * qZ q (a₂ + 1) * qZ q (b₁ - a₃))

/-- **The q-Schulten–Gordon recursion in Racah data** (no triangle hypotheses). For natural
face sums `aᵢ` and pair sums `bₖ` with `a₁+a₂+a₃+a₄ = b₁+b₂+b₃` and `a₁, a₂, b₁, b₂ ≥ 1`,
moving the edge `j` by `±1` (which moves `a₁, a₂, b₁, b₂` together) gives
`cupAB · S⁺ + pAB · S + cdnAB · S⁻ = 0`.

Cited result: arxiv-math-0305113v3#proposition:4.1.1 -/
theorem qSchultenGordon_AB (a₁ a₂ a₃ a₄ b₁ b₂ b₃ : ℕ)
    (hsum : a₁ + a₂ + a₃ + a₄ = b₁ + b₂ + b₃) (h₁ : 1 ≤ a₁) (h₂ : 1 ≤ a₂) (h₃ : 1 ≤ b₁)
    (h₄ : 1 ≤ b₂) :
    cupAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * racahSumAB q (a₁ + 1) (a₂ + 1) a₃ a₄ (b₁ + 1) (b₂ + 1) b₃
      + pAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * racahSumAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃
      + cdnAB q a₁ a₂ a₃ a₄ b₁ b₂ b₃ * racahSumAB q (a₁ - 1) (a₂ - 1) a₃ a₄ (b₁ - 1) (b₂ - 1) b₃
    = 0 := by
  have r := racahSum_three_term (loopOf q) (α := a₃) (A := a₁) (B := a₂) (C := a₄) (P := b₁)
    (Q := b₂) (S := b₃) (by omega) h₁ h₂ h₃ h₄
  simp only [racahSumAB_eq_racahSum']
  unfold recUp recMid recDown at r
  unfold cupAB pAB cdnAB qZ
  linear_combination r

/-! ### Half-integer spins (doubled labels) -/

/-- The Racah sum for half-integer spins `jᵢ = Jᵢ/2`, from doubled labels `Jᵢ ∈ ℕ`.
Meaningful when each face sum `J + J₂ + J₃`, … is even. -/
def racahSumHalf (J J₂ J₃ J₄ J₅ J₆ : ℕ) : R :=
  racahSumAB q ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2) ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2)
    ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2) ((J₂ + J₃ + J₅ + J₆) / 2)

/-- Even doubled labels recover the integer-spin Racah sum. -/
theorem racahSumHalf_even (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) :
    racahSumHalf q (2 * j₁) (2 * j₂) (2 * j₃) (2 * j₄) (2 * j₅) (2 * j₆)
      = racahSumB q j₁ j₂ j₃ j₄ j₅ j₆ := by
  rw [racahSumB_eq_AB, racahSumHalf]
  congr 1 <;> omega

/-- **Half-integer integrality.** With every face sum even, each term of the half-integer
Racah sum is `[z+1]` times a balanced `q`-multinomial, clearing the seven factorials. -/
theorem racahHalf_term_mul_denominators (J J₂ J₃ J₄ J₅ J₆ z : ℕ)
    (p₁ : (J + J₂ + J₃) % 2 = 0) (p₂ : (J + J₅ + J₆) % 2 = 0) (p₃ : (J₂ + J₄ + J₆) % 2 = 0)
    (p₄ : (J₃ + J₄ + J₅) % 2 = 0)
    (hz : z ∈ Icc (loAB ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2) ((J₂ + J₄ + J₆) / 2)
      ((J₃ + J₄ + J₅) / 2)) (hiAB ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2)
      ((J₂ + J₃ + J₅ + J₆) / 2))) :
    qintB q (z + 1) * qmultB q (partsAB ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2)
        ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2) ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2)
        ((J₂ + J₃ + J₅ + J₆) / 2) z)
      * ((partsAB ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2) ((J₂ + J₄ + J₆) / 2)
        ((J₃ + J₄ + J₅) / 2) ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2)
        ((J₂ + J₃ + J₅ + J₆) / 2) z).map (qfactB q)).prod = qfactB q (z + 1) :=
  racahTermAB_mul_denominators q _ _ _ _ _ _ _ z (by omega) hz

/-- **The q-Schulten–Gordon recursion for half-integer spins.** Doubled labels `J, J₂, …, J₆`
with every face sum even and `J ≥ 2` (edge `j = J/2 ≥ 1`); moving `j` by `±1` moves `J` by
`±2`. The coefficients are `cupAB`, `pAB`, `cdnAB` at the face sums `aᵢ` and pair sums `bₖ`
(halves of the doubled sums); in spin form they are Taylor–Woodward's `[2j]·…`, `P`,
`[2j+2]·…`. No triangle hypotheses are needed for the plain sums.

Cited result: arxiv-math-0305113v3#proposition:4.1.1 -/
theorem qSchultenGordon_half (J J₂ J₃ J₄ J₅ J₆ : ℕ) (hJ : 2 ≤ J)
    (p₁ : (J + J₂ + J₃) % 2 = 0) (p₂ : (J + J₅ + J₆) % 2 = 0) (p₃ : (J₂ + J₄ + J₆) % 2 = 0)
    (p₄ : (J₃ + J₄ + J₅) % 2 = 0) :
    cupAB q (((J + J₂ + J₃) / 2 : ℕ) : ℤ) ((J + J₅ + J₆) / 2 : ℕ) ((J₂ + J₄ + J₆) / 2 : ℕ)
        ((J₃ + J₄ + J₅) / 2 : ℕ) ((J + J₂ + J₄ + J₅) / 2 : ℕ) ((J + J₃ + J₄ + J₆) / 2 : ℕ)
        ((J₂ + J₃ + J₅ + J₆) / 2 : ℕ) * racahSumHalf q (J + 2) J₂ J₃ J₄ J₅ J₆
      + pAB q (((J + J₂ + J₃) / 2 : ℕ) : ℤ) ((J + J₅ + J₆) / 2 : ℕ) ((J₂ + J₄ + J₆) / 2 : ℕ)
        ((J₃ + J₄ + J₅) / 2 : ℕ) ((J + J₂ + J₄ + J₅) / 2 : ℕ) ((J + J₃ + J₄ + J₆) / 2 : ℕ)
        ((J₂ + J₃ + J₅ + J₆) / 2 : ℕ) * racahSumHalf q J J₂ J₃ J₄ J₅ J₆
      + cdnAB q (((J + J₂ + J₃) / 2 : ℕ) : ℤ) ((J + J₅ + J₆) / 2 : ℕ) ((J₂ + J₄ + J₆) / 2 : ℕ)
        ((J₃ + J₄ + J₅) / 2 : ℕ) ((J + J₂ + J₄ + J₅) / 2 : ℕ) ((J + J₃ + J₄ + J₆) / 2 : ℕ)
        ((J₂ + J₃ + J₅ + J₆) / 2 : ℕ) * racahSumHalf q (J - 2) J₂ J₃ J₄ J₅ J₆ = 0 := by
  have r := qSchultenGordon_AB q ((J + J₂ + J₃) / 2) ((J + J₅ + J₆) / 2)
    ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2) ((J + J₂ + J₄ + J₅) / 2) ((J + J₃ + J₄ + J₆) / 2)
    ((J₂ + J₃ + J₅ + J₆) / 2) (by omega) (by omega) (by omega) (by omega) (by omega)
  have e1 : racahSumHalf q (J + 2) J₂ J₃ J₄ J₅ J₆ = racahSumAB q ((J + J₂ + J₃) / 2 + 1)
      ((J + J₅ + J₆) / 2 + 1) ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2)
      ((J + J₂ + J₄ + J₅) / 2 + 1) ((J + J₃ + J₄ + J₆) / 2 + 1) ((J₂ + J₃ + J₅ + J₆) / 2) := by
    unfold racahSumHalf; congr 1 <;> omega
  have e2 : racahSumHalf q (J - 2) J₂ J₃ J₄ J₅ J₆ = racahSumAB q ((J + J₂ + J₃) / 2 - 1)
      ((J + J₅ + J₆) / 2 - 1) ((J₂ + J₄ + J₆) / 2) ((J₃ + J₄ + J₅) / 2)
      ((J + J₂ + J₄ + J₅) / 2 - 1) ((J + J₃ + J₄ + J₆) / 2 - 1) ((J₂ + J₃ + J₅ + J₆) / 2) := by
    unfold racahSumHalf; congr 1 <;> omega
  rw [e1, e2]
  exact r

end RacahData

end QOU.MassTheory.RacahSchultenGordon
