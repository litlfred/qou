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
* `table_forced`, `forced_modular_data`: the table is the only symmetric invertible one with first
  row `r, r, r` and the modular relation with `T`, so the split entries need not be put in by hand.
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

/-- **The table is forced.** Let `ω² + ω + 1 = 0`. Let `A` be a symmetric invertible `3 × 3` table whose first row is
`r, r, r`, with `A T A = y T⁻¹ A T⁻¹` for `T = diag(1, ω, ω)` (written without inverses as `hT`). Then `A = S ω r` and
`y = x ω r`. If moreover the first diagonal entry of `A²` is `1`, then `3 r² = 1`. -/
theorem table_forced {ω r y : R} (hω : ω ^ 2 + ω + 1 = 0) {A B : Tab3 R} (hsym : ∀ i j, A i j = A j i)
    (hrow : ∀ j, A 0 j = r) (hinv : mul3 A B = one3)
    (hT : ∀ i j, (∑ l : Fin 3, A i l * (if l = 0 then 1 else ω) * A l j) *
      ((if i = 0 then 1 else ω) * (if j = 0 then 1 else ω)) = y * A i j) :
    A = S ω r ∧ y = x ω r ∧ (mul3 A A 0 0 = 1 → 3 * r ^ 2 = 1) := by
  have h0 : ∀ j, A j 0 = r := fun j => (hsym j 0).trans (hrow j)
  have h21 : A 2 1 = A 1 2 := hsym 2 1
  have hω3 : ω ^ 3 = 1 := by linear_combination (ω - 1) * hω
  have e00 := hT 0 0
  have e01 := hT 0 1
  have e02 := hT 0 2
  have e11 := hT 1 1
  have e12 := hT 1 2
  have i00 := congrFun (congrFun hinv 0) 0
  have i11 := congrFun (congrFun hinv 1) 1
  have i21 := congrFun (congrFun hinv 2) 1
  simp only [mul3, one3, Fin.sum_univ_three, Fin.isValue, hrow, h0, h21, if_true, if_false,
    show (1 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 0 by decide] at e00 e01 e02 e11 e12 i00 i11 i21
  generalize h11 : A 1 1 = a at e01 e11 e12 i11 i21
  generalize h12 : A 1 2 = b at e01 e02 e11 e12 i11 i21
  generalize h22 : A 2 2 = d at e02 e12 i21
  generalize B 0 1 = c0 at i11 i21
  generalize B 1 1 = c1 at i11 i21
  generalize B 2 1 = c2 at i11 i21
  -- `r` is invertible
  have hr : ∃ s, s * r = 1 := ⟨B 0 0 + B 1 0 + B 2 0, by linear_combination i00⟩
  obtain ⟨s, hs⟩ := hr
  have hy : y = r * (1 + 2 * ω) := by linear_combination (-y + r * (1 + 2 * ω)) * hs - s * e00
  have cancel : ∀ z : R, r * z = 0 → z = 0 := fun z hz => by linear_combination s * hz - z * hs
  -- the two rows of the block have sum `-r`
  have hab : a + b = -r := by
    have h := cancel (ω * r + ω ^ 2 * (a + b) - r * (1 + 2 * ω)) (by linear_combination e01 + r * hy)
    linear_combination ω * h - (a + b + r) * hω3 + r * ω * hω
  have hbd : b + d = -r := by
    have h := cancel (ω * r + ω ^ 2 * (b + d) - r * (1 + 2 * ω)) (by linear_combination e02 + r * hy)
    linear_combination ω * h - (b + d + r) * hω3 + r * ω * hω
  obtain rfl : d = a := by linear_combination hbd - hab
  -- the difference of the two entries is invertible, and it is a root of `z² = y z`
  have hu : (d - b) * (c1 - c2) = 1 := by linear_combination i11 - i21
  have hz : (d - b) * (d - b - y) = 0 := by
    linear_combination e11 - e12 - (d - b) ^ 2 * hω3
  have hdb : d - b = y := by linear_combination (c1 - c2) * hz - (d - b - y) * hu
  -- so `2 (d - r ω) = 0` and `y (d - r ω) = 0`
  have h2 : 2 * (d - r * ω) = 0 := by linear_combination hab + hdb + hy
  have hq : (2 * d + r) * (d - r * ω) = 0 := by
    obtain rfl : b = -r - d := by linear_combination hab
    linear_combination e11 + d * hy - r ^ 2 * hω - (d ^ 2 + (-r - d) ^ 2) * hω3
  have hd : d = r * ω := by
    have := cancel (d - r * ω) (by linear_combination hq - d * h2)
    linear_combination this
  have hb : b = r * ω ^ 2 := by linear_combination hab - hd - r * hω
  refine ⟨funext fun i => funext fun j => ?_, by unfold x; linear_combination hy, fun h => ?_⟩
  · fin_cases i <;> fin_cases j <;> simp only [S, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Fin.isValue]
    · exact hrow 0
    · exact hrow 1
    · exact hrow 2
    · exact h0 1
    · exact h11.trans hd
    · exact h12.trans hb
    · exact h0 2
    · exact h21.trans (h12.trans hb)
    · exact h22.trans hd
  · simp only [mul3, Fin.sum_univ_three, Fin.isValue, hrow, h0] at h
    linear_combination h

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

/-- **`prop:su2-level-four-local-modules`.** A symmetric invertible table with first row `r, r, r`, with
`A T A = y T⁻¹ A T⁻¹` and with first diagonal entry of `A²` equal to `1`, is the resolved table `S ω r`, with
`3 r² = 1` and `y = x ω r`, and it has all the properties of `local_module_modular_data`. -/
theorem forced_modular_data {ω r y : R} (hω : ω ^ 2 + ω + 1 = 0) {A B : Tab3 R} (hsym : ∀ i j, A i j = A j i)
    (hrow : ∀ j, A 0 j = r) (hinv : mul3 A B = one3)
    (hT : ∀ i j, (∑ l : Fin 3, A i l * (if l = 0 then 1 else ω) * A l j) *
      ((if i = 0 then 1 else ω) * (if j = 0 then 1 else ω)) = y * A i j) (h1 : mul3 A A 0 0 = 1) :
    (A = S ω r ∧ y = x ω r ∧ 3 * r ^ 2 = 1) ∧
    x ω r ^ 2 = -1 ∧
    mul3 A A = C ∧
    mul3 A (Sbar ω r) = one3 ∧
    mul3 (mul3 (mul3 A (T ω)) (mul3 A (T ω))) (mul3 A (T ω)) = smul3 (x ω r) (mul3 A A) ∧
    (fusion ω r 1 1 0 = 0 ∧ fusion ω r 1 1 1 = 0 ∧ fusion ω r 1 1 2 = 1) ∧
    (fusion ω r 1 2 0 = 1 ∧ fusion ω r 1 2 1 = 0 ∧ fusion ω r 1 2 2 = 0) := by
  obtain ⟨rfl, hy, hr⟩ := table_forced hω hsym hrow hinv hT
  exact ⟨⟨rfl, hy, hr h1⟩, (local_module_modular_data ω r hω (hr h1)).2⟩

end QOU.EightfoldWay.FlavourLocalModuleSU3LevelOne
