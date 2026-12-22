import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Algebra.Algebra.Basic

/-!
# QOU.Observations.ZeemanLande — the Landé factor on the spin-orbit block

Paper block `prop:zeeman-lande-spin-half`.  Ring-first, no measured value, no basis.

Fix an orbital weight space `V_ℓ` and the spin `V_{1/2}`.  At total magnetic quantum number
`m = u + 1/2`, the product `V_ℓ ⊗ V_{1/2}` has the two-dimensional weight block spanned by
`|m_ℓ = u, ↑⟩` and `|m_ℓ = u + 1, ↓⟩`.  Its operators are spanned by four matrix units
`e i j` (`e i j * e k l = δ_jk e i l`) in any algebra `E` over a commutative ring `K`, for
instance the endomorphisms of `V_ℓ ⊗ V_{1/2}`; nothing below fixes a basis or a matrix
realisation.  Write `blk a b c d = a e₀₀ + b e₀₁ + c e₁₀ + d e₁₁`.  On the block, twice the
spin-orbit operator `2 L·S` is

  `D = blk u β β (−(u + 1))`,   with   `β² = (ℓ − u)(ℓ + u + 1)`

(the off-diagonal entry is the ladder element; only its square is used, so no square root
enters).  Twice the magnetic moment `2μ_z = 2(g_ℓ L_z + g_s S_z)` is

  `M = blk (2 g_ℓ u + g_s) 0 0 (2 g_ℓ (u + 1) − g_s)`.

Results (all cleared, over any commutative ring), with `I = e₀₀ + e₁₁` the block identity:

1. `spinOrbit_split`: `(D + (ℓ+1) I)(D − ℓ I) = 0`, so `2 L·S` has the two values `ℓ` and
   `−(ℓ + 1)`, i.e. `J² = L² + S² + 2 L·S` has `j = ℓ ± 1/2`.
2. `Qplus_idem`, `Qminus_idem`: `Q₊ = D + (ℓ+1) I` and `Q₋ = D − ℓ I` satisfy
   `Q₊² = (2ℓ+1) Q₊`, `Q₋² = −(2ℓ+1) Q₋`; so `Q₊/(2ℓ+1)` and `−Q₋/(2ℓ+1)` are the two
   projectors when `2ℓ + 1` is a unit.
3. `lande_plus`, `lande_minus` (the projection theorem on the block):
   `Q₊ M Q₊ = 2m (2ℓ g_ℓ + g_s) Q₊` and `Q₋ M Q₋ = −2m ((2ℓ+2) g_ℓ − g_s) Q₋`.
   So on `j = ℓ + 1/2`, `μ_z = g₊ m` with `(2ℓ+1) g₊ = 2ℓ g_ℓ + g_s`, and on `j = ℓ − 1/2`,
   `μ_z = g₋ m` with `(2ℓ+1) g₋ = (2ℓ+2) g_ℓ − g_s`.
4. `lande_formula_plus`, `lande_formula_minus`: these agree with Landé's formula
   `2 j(j+1) g_J = g_ℓ (j(j+1) + ℓ(ℓ+1) − s(s+1)) + g_s (j(j+1) − ℓ(ℓ+1) + s(s+1))`
   at `s = 1/2`, written with `J = 2j` to clear the halves.
5. `normal_zeeman`: if `g_s = g_ℓ`, then `M = g_ℓ (2m) I` on the block, independent of `j`.
   At `g_ℓ = 1`, `g_s = 2`, item 3 gives `(2ℓ+1) g₊ = 2ℓ + 2` and `(2ℓ+1) g₋ = 2ℓ`.

The values `g_ℓ = 1`, `g_s = 2` are inputs here; their derivation from one Dirac square is
`QOU.Observations.PauliSpinFactor.g_factor_statement`.
-/

namespace QOU.Observations.ZeemanLande

variable {K E : Type*} [CommRing K] [Ring E] [Algebra K E]

/-- Four matrix units `e i j * e k l = δ_jk e i l` in a `K`-algebra: the operators of a
two-dimensional block, with no basis chosen for the ambient space. -/
structure Units2 (K E : Type*) [CommRing K] [Ring E] [Algebra K E] where
  e : Fin 2 → Fin 2 → E
  mul : ∀ i j k l, e i j * e k l = if j = k then e i l else 0

variable (U : Units2 K E)

/-- The block operator `a e₀₀ + b e₀₁ + c e₁₀ + d e₁₁`. -/
def blk (a b c d : K) : E := a • U.e 0 0 + b • U.e 0 1 + c • U.e 1 0 + d • U.e 1 1

lemma blk_mul (a b c d a' b' c' d' : K) :
    blk U a b c d * blk U a' b' c' d'
      = blk U (a * a' + b * c') (a * b' + b * d') (c * a' + d * c') (c * b' + d * d') := by
  simp only [blk, add_mul, mul_add, smul_mul_smul_comm, U.mul]
  simp only [Fin.isValue, Fin.reduceEq, if_true, if_false, smul_zero, add_zero, zero_add]
  module

lemma blk_smul (r a b c d : K) : r • blk U a b c d = blk U (r * a) (r * b) (r * c) (r * d) := by
  simp only [blk, smul_add, smul_smul]

lemma blk_zero : blk U 0 0 0 0 = 0 := by simp [blk]

/-- The block identity `I = e₀₀ + e₁₁`. -/
def one2 : E := blk U 1 0 0 1

/-- Twice the spin-orbit operator on the weight block `m = u + 1/2`. -/
def spinOrbit2 (u β : K) : E := blk U u β β (-(u + 1))

/-- Twice the magnetic moment `2(g_ℓ L_z + g_s S_z)` on the same block. -/
def moment2 (u gl gs : K) : E := blk U (2 * gl * u + gs) 0 0 (2 * gl * (u + 1) - gs)

/-- `Q₊ = 2L·S + (ℓ + 1) I`. -/
def Qplus (ℓ u β : K) : E := spinOrbit2 U u β + (ℓ + 1) • one2 U

/-- `Q₋ = 2L·S − ℓ I`. -/
def Qminus (ℓ u β : K) : E := spinOrbit2 U u β - ℓ • one2 U

lemma Qplus_eq (ℓ u β : K) : Qplus U ℓ u β = blk U (u + (ℓ + 1)) β β (-(u + 1) + (ℓ + 1)) := by
  simp only [Qplus, spinOrbit2, one2, blk]; module

lemma Qminus_eq (ℓ u β : K) : Qminus U ℓ u β = blk U (u - ℓ) β β (-(u + 1) - ℓ) := by
  simp only [Qminus, spinOrbit2, one2, blk]; module

/-- **Spin-orbit splitting.**  `(2L·S + (ℓ + 1) I)(2L·S − ℓ I) = 0` on the block. -/
theorem spinOrbit_split (ℓ u β : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qplus U ℓ u β * Qminus U ℓ u β = 0 := by
  rw [Qplus_eq, Qminus_eq, blk_mul, ← blk_zero U]
  congr 1 <;> first | ring1 | linear_combination hβ

/-- `Q₊² = (2ℓ + 1) Q₊`. -/
theorem Qplus_idem (ℓ u β : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qplus U ℓ u β * Qplus U ℓ u β = (2 * ℓ + 1) • Qplus U ℓ u β := by
  rw [Qplus_eq, blk_mul, blk_smul]
  congr 1 <;> first | ring1 | linear_combination hβ

/-- `Q₋² = −(2ℓ + 1) Q₋`. -/
theorem Qminus_idem (ℓ u β : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qminus U ℓ u β * Qminus U ℓ u β = (-(2 * ℓ + 1)) • Qminus U ℓ u β := by
  rw [Qminus_eq, blk_mul, blk_smul]
  congr 1 <;> first | ring1 | linear_combination hβ

/-- `Q₋ Q₊ = 0`. -/
theorem Qminus_Qplus (ℓ u β : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qminus U ℓ u β * Qplus U ℓ u β = 0 := by
  rw [Qplus_eq, Qminus_eq, blk_mul, ← blk_zero U]
  congr 1 <;> first | ring1 | linear_combination hβ

/-- `Q₊ − Q₋ = (2ℓ + 1) I`. -/
theorem Qplus_sub_Qminus (ℓ u β : K) :
    Qplus U ℓ u β - Qminus U ℓ u β = (2 * ℓ + 1) • one2 U := by
  simp only [Qplus, Qminus, one2, blk]; module

/-- `D Q₊ = ℓ Q₊`. -/
theorem spinOrbit_Qplus (ℓ u β : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    spinOrbit2 U u β * Qplus U ℓ u β = ℓ • Qplus U ℓ u β := by
  rw [spinOrbit2, Qplus_eq, blk_mul, blk_smul]
  congr 1 <;> first | ring1 | linear_combination hβ

/-- `D Q₋ = −(ℓ + 1) Q₋`. -/
theorem spinOrbit_Qminus (ℓ u β : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    spinOrbit2 U u β * Qminus U ℓ u β = (-(ℓ + 1)) • Qminus U ℓ u β := by
  rw [spinOrbit2, Qminus_eq, blk_mul, blk_smul]
  congr 1 <;> first | ring1 | linear_combination hβ

/-- **Landé factor, `j = ℓ + 1/2`.**  `Q₊ (2μ_z) Q₊ = 2m (2ℓ g_ℓ + g_s) Q₊`, `2m = 2u + 1`. -/
theorem lande_plus (ℓ u β gl gs : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qplus U ℓ u β * moment2 U u gl gs * Qplus U ℓ u β
      = ((2 * u + 1) * (2 * ℓ * gl + gs)) • Qplus U ℓ u β := by
  rw [Qplus_eq, moment2, blk_mul, blk_mul, blk_smul]
  congr 1
  · linear_combination (2 * gl * u + 2 * gl - gs) * hβ
  · ring
  · ring
  · linear_combination (2 * gl * u + gs) * hβ

/-- **Landé factor, `j = ℓ − 1/2`.**  `Q₋ (2μ_z) Q₋ = −2m ((2ℓ+2) g_ℓ − g_s) Q₋`. -/
theorem lande_minus (ℓ u β gl gs : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qminus U ℓ u β * moment2 U u gl gs * Qminus U ℓ u β
      = (-((2 * u + 1) * ((2 * ℓ + 2) * gl - gs))) • Qminus U ℓ u β := by
  rw [Qminus_eq, moment2, blk_mul, blk_mul, blk_smul]
  congr 1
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

/-- **Normal Zeeman effect.**  If `g_s = g_ℓ`, the moment is `g_ℓ (2m) I` on the whole block:
the splitting does not depend on `j`. -/
theorem normal_zeeman (u gl : K) : moment2 U u gl gl = (gl * (2 * u + 1)) • one2 U := by
  rw [moment2, one2, blk_smul]
  congr 1 <;> ring

/-- **Statement of `prop:zeeman-lande-spin-half`.**  On the weight block `m = u + 1/2` of
`V_ℓ ⊗ V_{1/2}` with `β² = (ℓ − u)(ℓ + u + 1)`: the spin-orbit split, the two idempotent
relations, the Landé factors of both multiplets, their agreement with Landé's formula
(cleared, `J = 2j`), and the normal Zeeman effect. -/
theorem zeeman_lande_statement (ℓ u β gl gs : K) (hβ : β ^ 2 = (ℓ - u) * (ℓ + u + 1)) :
    Qplus U ℓ u β * Qminus U ℓ u β = 0
      ∧ Qplus U ℓ u β * Qplus U ℓ u β = (2 * ℓ + 1) • Qplus U ℓ u β
      ∧ Qminus U ℓ u β * Qminus U ℓ u β = (-(2 * ℓ + 1)) • Qminus U ℓ u β
      ∧ Qminus U ℓ u β * Qplus U ℓ u β = 0
      ∧ Qplus U ℓ u β - Qminus U ℓ u β = (2 * ℓ + 1) • one2 U
      ∧ spinOrbit2 U u β * Qplus U ℓ u β = ℓ • Qplus U ℓ u β
      ∧ spinOrbit2 U u β * Qminus U ℓ u β = (-(ℓ + 1)) • Qminus U ℓ u β
      ∧ Qplus U ℓ u β * moment2 U u gl gs * Qplus U ℓ u β
          = ((2 * u + 1) * (2 * ℓ * gl + gs)) • Qplus U ℓ u β
      ∧ Qminus U ℓ u β * moment2 U u gl gs * Qminus U ℓ u β
          = (-((2 * u + 1) * ((2 * ℓ + 2) * gl - gs))) • Qminus U ℓ u β
      ∧ (∀ g : K, (2 * ℓ + 1) * g = 2 * ℓ * gl + gs →
          2 * ((2 * ℓ + 1) * ((2 * ℓ + 1) + 2)) * g
            = gl * ((2 * ℓ + 1) * ((2 * ℓ + 1) + 2) + 4 * ℓ * (ℓ + 1) - 3)
              + gs * ((2 * ℓ + 1) * ((2 * ℓ + 1) + 2) - 4 * ℓ * (ℓ + 1) + 3))
      ∧ (∀ g : K, (2 * ℓ + 1) * g = (2 * ℓ + 2) * gl - gs →
          2 * ((2 * ℓ - 1) * ((2 * ℓ - 1) + 2)) * g
            = gl * ((2 * ℓ - 1) * ((2 * ℓ - 1) + 2) + 4 * ℓ * (ℓ + 1) - 3)
              + gs * ((2 * ℓ - 1) * ((2 * ℓ - 1) + 2) - 4 * ℓ * (ℓ + 1) + 3))
      ∧ moment2 U u gl gl = (gl * (2 * u + 1)) • one2 U :=
  ⟨spinOrbit_split U ℓ u β hβ, Qplus_idem U ℓ u β hβ, Qminus_idem U ℓ u β hβ,
    Qminus_Qplus U ℓ u β hβ, Qplus_sub_Qminus U ℓ u β, spinOrbit_Qplus U ℓ u β hβ,
    spinOrbit_Qminus U ℓ u β hβ,
    lande_plus U ℓ u β gl gs hβ, lande_minus U ℓ u β gl gs hβ,
    fun g hg => lande_formula_plus ℓ gl gs g hg, fun g hg => lande_formula_minus ℓ gl gs g hg,
    normal_zeeman U u gl⟩

end QOU.Observations.ZeemanLande
