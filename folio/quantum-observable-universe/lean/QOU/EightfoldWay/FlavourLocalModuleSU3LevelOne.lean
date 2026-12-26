import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# The flavour `W` as a local module: `SU(2)₄ → SU(3)₁`

Over a commutative ring `R` with `ω² + ω + 1 = 0` and `3 r² = 1` (`r = 1/√3`), this file
checks the modular data of the local modules of the `D₄` algebra `A = L₀ ⊕ L₄` in
`SU(2)₄`. The fixed point `L₂` splits into `f₊, f₋`.

* `resolved_entries`: the fixed-point entries `(S_ff ± x)/2` of the resolved `S`-matrix, with
  `S_ff = -r` read from the `SU(2)₄` data and `x = r(2ω + 1)`, are `r ω` and `r ω²`.
* `phase_sq`: `x² = -1`, so the resolved phase is a square root of `-1`.
* `S_sq_eq_C`: `S² = C`, the permutation that swaps `f₊` and `f₋`: the pair is
  non-self-dual.
* `S_mul_Sbar`: `S · S̄ = 1` (unitarity, with `S̄` the entrywise conjugate `ω ↦ ω²`).
* `ST_cube`: `(S T)³ = x · S²` with `T = diag(1, ω, ω)` (twist `e^{2πi/3}`, `h = 1/3`).
* `fusion_11_c`, `fusion_12_c`: Verlinde fusion `f₊ ⊗ f₊ = f₋`,
  `f₊ ⊗ f₋ = 𝟙`. In particular `Hom(𝟙, f₊ ⊗ f₊) = 0`, the flavour condition.

Generic `[CommRing R]`; no `Matrix`, no `Field`, no ordering. Probe:
`computations/eightfold_way/condensed_flavour_w_local_modules_probe.py`.

-- Ref: [kirillov-ostrik2002] local modules of commutative algebras in SU(2)_k.
-/

namespace QOU.EightfoldWay.FlavourLocalModuleSU3LevelOne

open Finset

variable {R : Type*} [CommRing R]

/-- A `3 × 3` table over `R`. -/
abbrev Tab3 (R : Type*) := Fin 3 → Fin 3 → R

/-- Product of two tables. -/
def mul3 (A B : Tab3 R) : Tab3 R := fun i j => ∑ k : Fin 3, A i k * B k j

/-- The resolved `S`-matrix in the basis `(𝟙, f₊, f₋)`. -/
def S (ω r : R) : Tab3 R := fun i j =>
  match i, j with
  | 0, 0 => r
  | 0, 1 => r
  | 0, 2 => r
  | 1, 0 => r
  | 1, 1 => r * ω
  | 1, 2 => r * ω ^ 2
  | 2, 0 => r
  | 2, 1 => r * ω ^ 2
  | 2, 2 => r * ω

/-- Its entrywise conjugate (`ω ↦ ω²`). -/
def Sbar (ω r : R) : Tab3 R := fun i j =>
  match i, j with
  | 0, 0 => r
  | 0, 1 => r
  | 0, 2 => r
  | 1, 0 => r
  | 1, 1 => r * ω ^ 2
  | 1, 2 => r * ω
  | 2, 0 => r
  | 2, 1 => r * ω
  | 2, 2 => r * ω ^ 2

/-- Charge conjugation: swaps `f₊` and `f₋`. -/
def C : Tab3 R := fun i j =>
  match i, j with
  | 0, 0 => 1
  | 0, 1 => 0
  | 0, 2 => 0
  | 1, 0 => 0
  | 1, 1 => 0
  | 1, 2 => 1
  | 2, 0 => 0
  | 2, 1 => 1
  | 2, 2 => 0

/-- The identity table. -/
def one3 : Tab3 R := fun i j =>
  match i, j with
  | 0, 0 => 1
  | 0, 1 => 0
  | 0, 2 => 0
  | 1, 0 => 0
  | 1, 1 => 1
  | 1, 2 => 0
  | 2, 0 => 0
  | 2, 1 => 0
  | 2, 2 => 1

/-- Twist matrix `T = diag(1, ω, ω)`. -/
def T (ω : R) : Tab3 R := fun i j =>
  match i, j with
  | 0, 0 => 1
  | 0, 1 => 0
  | 0, 2 => 0
  | 1, 0 => 0
  | 1, 1 => ω
  | 1, 2 => 0
  | 2, 0 => 0
  | 2, 1 => 0
  | 2, 2 => ω

/-- The resolved fixed-point phase `x = r(2ω + 1)`. -/
def x (ω r : R) : R := r * (2 * ω + 1)

/-- The resolved entries `(S_ff ± x)/2`, written without division: with `S_ff = -r`,
`-r + x = 2 r ω` and `-r - x = 2 r ω²`. -/
theorem resolved_entries (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) :
    -r + x ω r = 2 * (r * ω) ∧ -r - x ω r = 2 * (r * ω ^ 2) := by
  unfold x
  constructor
  · ring
  · linear_combination (-2 * r) * hω

/-- The resolved phase squares to `-1`. -/
theorem phase_sq (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    x ω r ^ 2 = -1 := by
  unfold x
  linear_combination (4 * r ^ 2) * hω - hr

/-- `S² = C`: charge conjugation swaps `f₊` and `f₋`, so the pair is non-self-dual. -/
theorem S_sq_eq_C (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    mul3 (S ω r) (S ω r) = C := by
  funext i j
  fin_cases i <;> fin_cases j
  · simp [mul3, S, C, Fin.sum_univ_three]
    linear_combination (0) * hω + (1) * hr
  · simp [mul3, S, C, Fin.sum_univ_three]
    linear_combination (r^2) * hω + (0) * hr
  · simp [mul3, S, C, Fin.sum_univ_three]
    linear_combination (r^2) * hω + (0) * hr
  · simp [mul3, S, C, Fin.sum_univ_three]
    linear_combination (r^2) * hω + (0) * hr
  · simp [mul3, S, C, Fin.sum_univ_three]
    linear_combination (r^2*ω^2 - r^2*ω + r^2) * hω + (0) * hr
  · simp [mul3, S, C, Fin.sum_univ_three]
    linear_combination (2*r^2*ω - 2*r^2) * hω + (1) * hr
  · simp [mul3, S, C, Fin.sum_univ_three]
    linear_combination (r^2) * hω + (0) * hr
  · simp [mul3, S, C, Fin.sum_univ_three]
    linear_combination (2*r^2*ω - 2*r^2) * hω + (1) * hr
  · simp [mul3, S, C, Fin.sum_univ_three]
    linear_combination (r^2*ω^2 - r^2*ω + r^2) * hω + (0) * hr


/-- Unitarity: `S · S̄ = 1`. -/
theorem S_mul_Sbar (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    mul3 (S ω r) (Sbar ω r) = one3 := by
  funext i j
  fin_cases i <;> fin_cases j
  · simp [mul3, S, Sbar, one3, Fin.sum_univ_three]
    linear_combination (0) * hω + (1) * hr
  · simp [mul3, S, Sbar, one3, Fin.sum_univ_three]
    linear_combination (r^2) * hω + (0) * hr
  · simp [mul3, S, Sbar, one3, Fin.sum_univ_three]
    linear_combination (r^2) * hω + (0) * hr
  · simp [mul3, S, Sbar, one3, Fin.sum_univ_three]
    linear_combination (r^2) * hω + (0) * hr
  · simp [mul3, S, Sbar, one3, Fin.sum_univ_three]
    linear_combination (2*r^2*ω - 2*r^2) * hω + (1) * hr
  · simp [mul3, S, Sbar, one3, Fin.sum_univ_three]
    linear_combination (r^2*ω^2 - r^2*ω + r^2) * hω + (0) * hr
  · simp [mul3, S, Sbar, one3, Fin.sum_univ_three]
    linear_combination (r^2) * hω + (0) * hr
  · simp [mul3, S, Sbar, one3, Fin.sum_univ_three]
    linear_combination (r^2*ω^2 - r^2*ω + r^2) * hω + (0) * hr
  · simp [mul3, S, Sbar, one3, Fin.sum_univ_three]
    linear_combination (2*r^2*ω - 2*r^2) * hω + (1) * hr


/-- Scalar multiple of a table. -/
def smul3 (c : R) (A : Tab3 R) : Tab3 R := fun i j => c * A i j

/-- The modular relation `(S T)³ = x · S²`, with `T = diag(1, ω, ω)`. -/
theorem ST_cube (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    mul3 (mul3 (mul3 (S ω r) (T ω)) (mul3 (S ω r) (T ω))) (mul3 (S ω r) (T ω)) =
      smul3 (x ω r) (mul3 (S ω r) (S ω r)) := by
  funext i j
  fin_cases i <;> fin_cases j
  · simp [mul3, S, T, x, smul3, Fin.sum_univ_three]
    linear_combination (2*r^3*ω^2 - 2*r^3) * hω + (0) * hr
  · simp [mul3, S, T, x, smul3, Fin.sum_univ_three]
    linear_combination (r^3*ω^5 + r^3*ω^4 - r^3*ω^3 + r^3*ω^2 - r^3*ω - r^3) * hω + (0) * hr
  · simp [mul3, S, T, x, smul3, Fin.sum_univ_three]
    linear_combination (r^3*ω^5 + r^3*ω^4 - r^3*ω^3 + r^3*ω^2 - r^3*ω - r^3) * hω + (0) * hr
  · simp [mul3, S, T, x, smul3, Fin.sum_univ_three]
    linear_combination (r^3*ω^4 + r^3*ω^3 - r^3*ω^2 - r^3*ω) * hω + (0) * hr
  · simp [mul3, S, T, x, smul3, Fin.sum_univ_three]
    linear_combination (3*r^3*ω^6 - 3*r^3*ω^5 + r^3*ω^4 - r^3) * hω + (0) * hr
  · simp [mul3, S, T, x, smul3, Fin.sum_univ_three]
    linear_combination (r^3*ω^7 - r^3*ω^6 + 3*r^3*ω^5 - 2*r^3*ω^4 - r^3*ω^3 + r^3*ω^2 - r^3) * hω + (0) * hr
  · simp [mul3, S, T, x, smul3, Fin.sum_univ_three]
    linear_combination (r^3*ω^4 + r^3*ω^3 - r^3*ω^2 - r^3*ω) * hω + (0) * hr
  · simp [mul3, S, T, x, smul3, Fin.sum_univ_three]
    linear_combination (r^3*ω^7 - r^3*ω^6 + 3*r^3*ω^5 - 2*r^3*ω^4 - r^3*ω^3 + r^3*ω^2 - r^3) * hω + (0) * hr
  · simp [mul3, S, T, x, smul3, Fin.sum_univ_three]
    linear_combination (3*r^3*ω^6 - 3*r^3*ω^5 + r^3*ω^4 - r^3) * hω + (0) * hr


/-- Verlinde fusion coefficient `N_{ab}^c = Σ_m S_am S_bm S̄_cm / S_0m`, with `1/S_0m = 3r`. -/
def fusion (ω r : R) (a b c : Fin 3) : R :=
  ∑ m : Fin 3, S ω r a m * S ω r b m * Sbar ω r c m * (3 * r)

theorem fusion_11_0 (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    fusion ω r 1 1 0 = 0 := by
  simp [fusion, S, Sbar, Fin.sum_univ_three]
  linear_combination (3*r^4*ω^2 - 3*r^4*ω + 3*r^4) * hω + (0) * hr

theorem fusion_11_1 (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    fusion ω r 1 1 1 = 0 := by
  simp [fusion, S, Sbar, Fin.sum_univ_three]
  linear_combination (3*r^4*ω^3 - 3*r^4*ω + 3*r^4) * hω + (0) * hr

theorem fusion_11_2 (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    fusion ω r 1 1 2 = 1 := by
  simp [fusion, S, Sbar, Fin.sum_univ_three]
  linear_combination (3*r^4*ω^4 - 3*r^4*ω^3 + 6*r^4*ω - 6*r^4) * hω + (3*r^2 + 1) * hr

theorem fusion_12_0 (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    fusion ω r 1 2 0 = 1 := by
  simp [fusion, S, Sbar, Fin.sum_univ_three]
  linear_combination (6*r^4*ω - 6*r^4) * hω + (3*r^2 + 1) * hr

theorem fusion_12_1 (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    fusion ω r 1 2 1 = 0 := by
  simp [fusion, S, Sbar, Fin.sum_univ_three]
  linear_combination (3*r^4*ω^3 - 3*r^4*ω + 3*r^4) * hω + (0) * hr

theorem fusion_12_2 (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    fusion ω r 1 2 2 = 0 := by
  simp [fusion, S, Sbar, Fin.sum_univ_three]
  linear_combination (3*r^4*ω^3 - 3*r^4*ω + 3*r^4) * hω + (0) * hr

/-- `Hom(𝟙, f₊ ⊗ f₊) = 0`: the local module `f₊` meets the flavour condition. -/
theorem flavour_condition (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    fusion ω r 1 1 0 = 0 := fusion_11_0 ω r hω hr

/-- The whole conclusion of `prop:su2-level-four-local-modules` in one statement. Given the
cited input (the three local modules `𝟙, f₊, f₋` and the resolved entries `(S_ff ± x)/2`), the
resolved table has: the entries `r ω`, `r ω²`; `x² = -1`; `S² = C`; `S S̄ = 1`;
`(S T)³ = x S²`; and the Verlinde fusion `f₊ ⊗ f₊ = f₋`, `f₊ ⊗ f₋ = 𝟙`, so
`Hom(𝟙, f₊ ⊗ f₊) = 0`. -/
theorem local_module_modular_data (ω r : R) (hω : ω ^ 2 + ω + 1 = 0) (hr : 3 * r ^ 2 = 1) :
    (-r + x ω r = 2 * (r * ω) ∧ -r - x ω r = 2 * (r * ω ^ 2)) ∧
    x ω r ^ 2 = -1 ∧
    mul3 (S ω r) (S ω r) = C ∧
    mul3 (S ω r) (Sbar ω r) = one3 ∧
    mul3 (mul3 (mul3 (S ω r) (T ω)) (mul3 (S ω r) (T ω))) (mul3 (S ω r) (T ω)) =
      smul3 (x ω r) (mul3 (S ω r) (S ω r)) ∧
    (fusion ω r 1 1 0 = 0 ∧ fusion ω r 1 1 1 = 0 ∧ fusion ω r 1 1 2 = 1) ∧
    (fusion ω r 1 2 0 = 1 ∧ fusion ω r 1 2 1 = 0 ∧ fusion ω r 1 2 2 = 0) :=
  ⟨resolved_entries ω r hω, phase_sq ω r hω hr, S_sq_eq_C ω r hω hr, S_mul_Sbar ω r hω hr,
    ST_cube ω r hω hr,
    ⟨fusion_11_0 ω r hω hr, fusion_11_1 ω r hω hr, fusion_11_2 ω r hω hr⟩,
    ⟨fusion_12_0 ω r hω hr, fusion_12_1 ω r hω hr, fusion_12_2 ω r hω hr⟩⟩

end QOU.EightfoldWay.FlavourLocalModuleSU3LevelOne
