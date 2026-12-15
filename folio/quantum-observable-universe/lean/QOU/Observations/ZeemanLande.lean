import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# QOU.Observations.ZeemanLande — the Landé factor on the spin-orbit block

Paper block `prop:zeeman-lande-spin-half`.  Ring-first, no measured value.

Fix an orbital weight space `V_ℓ` and the spin `V_{1/2}`.  At total magnetic quantum number
`m = u + 1/2`, the product `V_ℓ ⊗ V_{1/2}` has the two-dimensional weight block spanned by
`|m_ℓ = u, ↑⟩` and `|m_ℓ = u + 1, ↓⟩`.  On it, twice the spin-orbit operator `2 L·S` is

  `D = !![u, β; β, −(u + 1)]`,   with   `β² = (ℓ − u)(ℓ + u + 1)`

(the off-diagonal entry is the ladder matrix element; only its square is used, so no square
root enters).  Twice the magnetic moment `2μ_z = 2(g_ℓ L_z + g_s S_z)` is diagonal,

  `M = diag(2 g_ℓ u + g_s, 2 g_ℓ (u + 1) − g_s)`.

Results (all cleared, over any commutative ring):

1. `spinOrbit_split`: `(D + (ℓ+1))(D − ℓ) = 0`, so `2 L·S` has the two values `ℓ` and
   `−(ℓ + 1)`, i.e. `J² = L² + S² + 2 L·S` has `j = ℓ ± 1/2`.
2. `Qplus_idem`, `Qminus_idem`: `Q₊ = D + (ℓ+1)` and `Q₋ = D − ℓ` satisfy
   `Q₊² = (2ℓ+1) Q₊`, `Q₋² = −(2ℓ+1) Q₋`; so `Q₊/(2ℓ+1)` and `−Q₋/(2ℓ+1)` are the two
   projectors when `2ℓ + 1` is a unit.
3. `lande_plus`, `lande_minus` (the projection theorem on the block):
   `Q₊ M Q₊ = 2m (2ℓ g_ℓ + g_s) Q₊` and `Q₋ M Q₋ = −2m ((2ℓ+2) g_ℓ − g_s) Q₋`.
   So on `j = ℓ + 1/2`, `μ_z = g₊ m` with `(2ℓ+1) g₊ = 2ℓ g_ℓ + g_s`, and on `j = ℓ − 1/2`,
   `μ_z = g₋ m` with `(2ℓ+1) g₋ = (2ℓ+2) g_ℓ − g_s`.
4. `lande_formula_plus`, `lande_formula_minus`: these agree with Landé's formula
   `2 j(j+1) g_J = g_ℓ (j(j+1) + ℓ(ℓ+1) − s(s+1)) + g_s (j(j+1) − ℓ(ℓ+1) + s(s+1))`
   at `s = 1/2`, written with `2j` to clear the halves.
5. `normal_zeeman`: if `g_s = g_ℓ`, then `2μ_z = g_ℓ (2m)` on the block, independent of `j`.
   At `g_ℓ = 1`, `g_s = 2`, item 3 gives `(2ℓ+1) g₊ = 2ℓ + 2` and `(2ℓ+1) g₋ = 2ℓ`.

The value `g_s = 2` is an input here; its derivation is the twisted Dirac square
(`QOU.Observations.TwistedCellDirac`).
-/

namespace QOU.Observations.ZeemanLande

open Matrix

variable {K : Type*} [CommRing K]

/-- Twice the spin-orbit operator on the weight block `m = u + 1/2`. -/
def spinOrbit2 (u β : K) : Matrix (Fin 2) (Fin 2) K := !![u, β; β, -(u + 1)]

/-- Twice the magnetic moment `2(g_ℓ L_z + g_s S_z)` on the same block. -/
def moment2 (u gl gs : K) : Matrix (Fin 2) (Fin 2) K :=
  !![2 * gl * u + gs, 0; 0, 2 * gl * (u + 1) - gs]

/-- `Q₊ = 2L·S + (ℓ + 1)`. -/
def Qplus (ℓ u β : K) : Matrix (Fin 2) (Fin 2) K := spinOrbit2 u β + (ℓ + 1) • 1

/-- `Q₋ = 2L·S − ℓ`. -/
def Qminus (ℓ u β : K) : Matrix (Fin 2) (Fin 2) K := spinOrbit2 u β - ℓ • 1

lemma Qplus_eq (ℓ u β : K) : Qplus ℓ u β = !![u + (ℓ + 1), β; β, -(u + 1) + (ℓ + 1)] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Qplus, spinOrbit2]

lemma Qminus_eq (ℓ u β : K) : Qminus ℓ u β = !![u - ℓ, β; β, -(u + 1) - ℓ] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [Qminus, spinOrbit2]

/-- **Spin-orbit splitting.**  `(2L·S + ℓ + 1)(2L·S − ℓ) = 0` on the block. -/
theorem spinOrbit_split (ℓ u β : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qplus ℓ u β * Qminus ℓ u β = 0 := by
  rw [Qplus_eq, Qminus_eq, Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> first | ring1 | linear_combination hβ

/-- `Q₊² = (2ℓ + 1) Q₊`. -/
theorem Qplus_idem (ℓ u β : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qplus ℓ u β * Qplus ℓ u β = (2 * ℓ + 1) • Qplus ℓ u β := by
  rw [Qplus_eq, Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> first | ring1 | linear_combination hβ

/-- `Q₋² = −(2ℓ + 1) Q₋`. -/
theorem Qminus_idem (ℓ u β : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qminus ℓ u β * Qminus ℓ u β = (-(2 * ℓ + 1)) • Qminus ℓ u β := by
  rw [Qminus_eq, Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> first | ring1 | linear_combination hβ

/-- **Landé factor, `j = ℓ + 1/2`.**  `Q₊ (2μ_z) Q₊ = 2m (2ℓ g_ℓ + g_s) Q₊`, `2m = 2u + 1`. -/
theorem lande_plus (ℓ u β gl gs : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qplus ℓ u β * moment2 u gl gs * Qplus ℓ u β
      = ((2 * u + 1) * (2 * ℓ * gl + gs)) • Qplus ℓ u β := by
  rw [Qplus_eq, moment2, Matrix.mul_fin_two, Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp
  · linear_combination (2 * gl * u + 2 * gl - gs) * hβ
  · ring
  · ring
  · linear_combination (2 * gl * u + gs) * hβ

/-- **Landé factor, `j = ℓ − 1/2`.**  `Q₋ (2μ_z) Q₋ = −2m ((2ℓ+2) g_ℓ − g_s) Q₋`. -/
theorem lande_minus (ℓ u β gl gs : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qminus ℓ u β * moment2 u gl gs * Qminus ℓ u β
      = (-((2 * u + 1) * ((2 * ℓ + 2) * gl - gs))) • Qminus ℓ u β := by
  rw [Qminus_eq, moment2, Matrix.mul_fin_two, Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp
  · linear_combination (2 * gl * u + 2 * gl - gs) * hβ
  · ring
  · ring
  · linear_combination (2 * gl * u + gs) * hβ

/-- **Agreement with Landé's formula, `j = ℓ + 1/2`** (written with `J = 2j = 2ℓ + 1`,
`4 j(j+1) = J(J+2)`, `4 s(s+1) = 3`):
`2 J(J+2) g = g_ℓ (J(J+2) + 4ℓ(ℓ+1) − 3) + g_s (J(J+2) − 4ℓ(ℓ+1) + 3)`. -/
theorem lande_formula_plus (ℓ gl gs g : K) (hg : (2 * ℓ + 1) * g = 2 * ℓ * gl + gs) :
    let J := 2 * ℓ + 1
    2 * (J * (J + 2)) * g
      = gl * (J * (J + 2) + 4 * ℓ * (ℓ + 1) - 3) + gs * (J * (J + 2) - 4 * ℓ * (ℓ + 1) + 3) := by
  intro J
  simp only [J]
  linear_combination (2 * (2 * ℓ + 3)) * hg

/-- **Agreement with Landé's formula, `j = ℓ − 1/2`** (`J = 2j = 2ℓ − 1`). -/
theorem lande_formula_minus (ℓ gl gs g : K) (hg : (2 * ℓ + 1) * g = (2 * ℓ + 2) * gl - gs) :
    let J := 2 * ℓ - 1
    2 * (J * (J + 2)) * g
      = gl * (J * (J + 2) + 4 * ℓ * (ℓ + 1) - 3) + gs * (J * (J + 2) - 4 * ℓ * (ℓ + 1) + 3) := by
  intro J
  simp only [J]
  linear_combination (2 * (2 * ℓ - 1)) * hg

/-- **Normal Zeeman effect.**  If `g_s = g_ℓ`, the moment is `g_ℓ J_z` on the whole block:
`2μ_z = g_ℓ (2m)`, with no dependence on `j`; every level moves by `g_ℓ m` units. -/
theorem normal_zeeman (u gl : K) : moment2 u gl gl = (gl * (2 * u + 1)) • (1 : Matrix (Fin 2) (Fin 2) K) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [moment2] <;> ring

/-- **Statement of `prop:zeeman-lande-spin-half`.**  On the weight block `m = u + 1/2` of
`V_ℓ ⊗ V_{1/2}` with `β² = (ℓ − u)(ℓ + u + 1)`: the spin-orbit split, the two idempotent
relations, the Landé factors of both multiplets, their agreement with Landé's formula
(cleared, `J = 2j`), and the normal Zeeman effect. -/
theorem zeeman_lande_statement (ℓ u β gl gs : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qplus ℓ u β * Qminus ℓ u β = 0
      ∧ Qplus ℓ u β * Qplus ℓ u β = (2 * ℓ + 1) • Qplus ℓ u β
      ∧ Qminus ℓ u β * Qminus ℓ u β = (-(2 * ℓ + 1)) • Qminus ℓ u β
      ∧ Qplus ℓ u β * moment2 u gl gs * Qplus ℓ u β
          = ((2 * u + 1) * (2 * ℓ * gl + gs)) • Qplus ℓ u β
      ∧ Qminus ℓ u β * moment2 u gl gs * Qminus ℓ u β
          = (-((2 * u + 1) * ((2 * ℓ + 2) * gl - gs))) • Qminus ℓ u β
      ∧ (∀ g : K, (2 * ℓ + 1) * g = 2 * ℓ * gl + gs →
          2 * ((2 * ℓ + 1) * ((2 * ℓ + 1) + 2)) * g
            = gl * ((2 * ℓ + 1) * ((2 * ℓ + 1) + 2) + 4 * ℓ * (ℓ + 1) - 3)
              + gs * ((2 * ℓ + 1) * ((2 * ℓ + 1) + 2) - 4 * ℓ * (ℓ + 1) + 3))
      ∧ (∀ g : K, (2 * ℓ + 1) * g = (2 * ℓ + 2) * gl - gs →
          2 * ((2 * ℓ - 1) * ((2 * ℓ - 1) + 2)) * g
            = gl * ((2 * ℓ - 1) * ((2 * ℓ - 1) + 2) + 4 * ℓ * (ℓ + 1) - 3)
              + gs * ((2 * ℓ - 1) * ((2 * ℓ - 1) + 2) - 4 * ℓ * (ℓ + 1) + 3))
      ∧ moment2 u gl gl = (gl * (2 * u + 1)) • (1 : Matrix (Fin 2) (Fin 2) K) :=
  ⟨spinOrbit_split ℓ u β hβ, Qplus_idem ℓ u β hβ, Qminus_idem ℓ u β hβ,
    lande_plus ℓ u β gl gs hβ, lande_minus ℓ u β gl gs hβ,
    fun g hg => lande_formula_plus ℓ gl gs g hg, fun g hg => lande_formula_minus ℓ gl gs g hg,
    normal_zeeman u gl⟩

end QOU.Observations.ZeemanLande
