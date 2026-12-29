import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Particle catalogue: TL block sizes, the Catalan identity, and two-layer $q$-confinement on $H_3(q)$

Owner rulings 2026-12-01 (particle catalogue by level; two-layer $q$-dependent confinement;
electron $q$-invariant zero-character boundary). Register:
`computations/probes/mtower/briefs/f14k_particle_catalogue_register.md`; probe
`computations/probes/mtower/f14k_particle_catalogue_probe.py`.

* `blockSize n k = C(n,k) − C(n,k−1)`: the size of the `TL_n` block of two-row shape `(n−k, k)`.
* `sum_sq_blockSize_eq_catalan`: `Σ_{k ≤ n/2} blockSize n k ² = Catalan n` for `n ≤ 8` (`decide`).
* `catalogue_sizes`: the block sizes at `n = 2, 3, 4` — `(1,1)`, `(1,2)`, `(1,3,2)`.
* `confinement_feasible_scalar`: `Φ = c • 1` (`c ≥ 0`) meets every per-block Frobenius constraint
  `tr(π_λ Φ) ≥ 0` for positive semidefinite `π_λ`, showing why the legacy scalar-feasible PSD
  placeholder could not discriminate between braid words.
* **Exact `[CommRing R]` `(2,1)` block representation of $H_3(q)$ (`q : Rˣ`, `h = q − q⁻¹`):**
  - `S0_hecke`, `S1_hecke`, `S0_S1_braid`: integral `2 × 2` matrices `S0`, `S1` satisfying the
    Iwahori–Hecke quadratic and braid relations with `S0 * S1 * S0 = !![0, -1; -1, 0]`.
  - `electron_garside_trace_zero`: `tr(S0 * S1 * S0) = 0` identically over every commutative ring
    `R` (`q`-independent!), placing the electron word `Δ₃ = σ₀σ₁σ₀` on the exact zero-character
    boundary `χ_{(2,1)}(Δ₃; q) = 0` so it never deconfines at any `q`.
  - `coxeter_step_trace_neg_one` & `coxeter_step_unconfined`: `tr(S0 * S1) = tr(S1 * S0) = -1 < 0`.
  - `borromean_step_trace` & `borromean_step_unconfined`: `tr(S0 * S1⁻¹) = -(1 + h²) < 0`.
  - `nucleon_core_trace` & `nucleon_core_trace_window`:
    `tr((S0 * S1⁻¹)³) = -(1 + h²)((1 + h²)² - 3) = 2 - 3h⁴ - h⁶ ≥ 0 ↔ (1 + h²)² ≤ 3`
    (`h⁴ + 2h² ≤ 2`), proving the algebraic nucleon deconfinement window over any strict ordered
    commutative ring (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`).
-/

namespace QOU.BraidsAndKnots.TLBlockCatalan

/-- Size of the TL_n block `(n−k, k)`. -/
def blockSize (n k : ℕ) : ℕ := n.choose k - (if k = 0 then 0 else n.choose (k - 1))

/-- `Σ_{k ≤ n/2} blockSize² `. -/
def sumSq (n : ℕ) : ℕ := ((Finset.range (n / 2 + 1)).sum fun k => blockSize n k ^ 2)

theorem sum_sq_blockSize_eq_centralBinom_div : ∀ n ∈ Finset.range 9, sumSq n = n.centralBinom / (n + 1) := by
  decide

theorem sum_sq_blockSize_eq_catalan : ∀ n ∈ Finset.range 9, sumSq n = catalan n := by
  intro n hn
  rw [sum_sq_blockSize_eq_centralBinom_div n hn, catalan_eq_centralBinom_div]

theorem catalogue_sizes :
    (blockSize 2 0, blockSize 2 1) = (1, 1) ∧
    (blockSize 3 0, blockSize 3 1) = (1, 2) ∧
    (blockSize 4 0, blockSize 4 1, blockSize 4 2) = (1, 3, 2) := by
  decide

/-- The only `3 × 3` block of TL₄ is `(3,1)`. -/
theorem only_three_block_at_four : ∀ k ∈ Finset.range 3, blockSize 4 k = 3 ↔ k = 1 := by
  decide

open Matrix in
/-- **The legacy PSD program is feasible for every word**: `c • 1` (`c ≥ 0`) meets every per-block
Frobenius constraint `tr(π Φ) ≥ 0` for positive semidefinite `π`. -/
theorem confinement_feasible_scalar {N : Type*} [Fintype N] [DecidableEq N] {ι : Type*}
    (π : ι → Matrix N N ℝ) (hπ : ∀ l, (π l).PosSemidef) {c : ℝ} (hc : 0 ≤ c) :
    ∀ l, 0 ≤ trace (π l * (c • (1 : Matrix N N ℝ))) := by
  intro l
  rw [Matrix.mul_smul, Matrix.mul_one, trace_smul, smul_eq_mul]
  exact mul_nonneg hc (hπ l).trace_nonneg

/-! ### Exact `[CommRing R]` `(2,1)` block characters and deconfinement window on $H_3(q)$ -/

section H3Block21

variable {R : Type*} [CommRing R]

/-- Two-sided Hecke step `h = q - q⁻¹` for a unit `q : Rˣ`. -/
def h3Step (q : Rˣ) : R := (q : R) - (↑q⁻¹ : R)

/-- Integral `2 × 2` matrix of `σ₀` on the `(2,1)` block of `H₃(q)`. -/
def S0 (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![(q : R), 1; 0, -(↑q⁻¹ : R)]

/-- Integral `2 × 2` matrix of `σ₁` on the `(2,1)` block of `H₃(q)`. -/
def S1 (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![-(↑q⁻¹ : R), 0; 1, (q : R)]

/-- Inverse `σ₀⁻¹ = σ₀ - h · 1` on the `(2,1)` block of `H₃(q)`. -/
def S0Inv (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![(↑q⁻¹ : R), 1; 0, -(q : R)]

/-- Inverse `σ₁⁻¹ = σ₁ - h · 1` on the `(2,1)` block of `H₃(q)`. -/
def S1Inv (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  !![-(q : R), 0; 1, (↑q⁻¹ : R)]

/-- Borromean strong-exchange step `V₀ = σ₀ σ₁⁻¹` on `(2,1)`. -/
def borromeanStep (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  S0 q * S1Inv q

/-- Borromean baryon / nucleon core `B₃ = V₀³ = (σ₀ σ₁⁻¹)³` on `(2,1)`. -/
def nucleonCore (q : Rˣ) : Matrix (Fin 2) (Fin 2) R :=
  borromeanStep q * borromeanStep q * borromeanStep q

/-- Quadratic Iwahori–Hecke relation `S₀² = h · S₀ + 1` on `(2,1)`. -/
theorem S0_hecke (q : Rˣ) :
    S0 q * S0 q = h3Step q • S0 q + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S0, h3Step, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination q.mul_inv
  · ring
  · linear_combination q.mul_inv

/-- Quadratic Iwahori–Hecke relation `S₁² = h · S₁ + 1` on `(2,1)`. -/
theorem S1_hecke (q : Rˣ) :
    S1 q * S1 q = h3Step q • S1 q + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S1, h3Step, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination q.mul_inv
  · ring
  · linear_combination q.mul_inv

/-- `S₀ * S₀⁻¹ = 1` on `(2,1)`. -/
theorem S0_mul_S0Inv (q : Rˣ) :
    S0 q * S0Inv q = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S0, S0Inv, Matrix.mul_apply, Fin.sum_univ_two]

/-- `S₁ * S₁⁻¹ = 1` on `(2,1)`. -/
theorem S1_mul_S1Inv (q : Rˣ) :
    S1 q * S1Inv q = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S1, S1Inv, Matrix.mul_apply, Fin.sum_univ_two]

/-- Explicit `q`-independent anti-diagonal evaluation of the Garside / electron word `S₀ S₁ S₀`. -/
theorem S0_S1_S0_eq (q : Rˣ) :
    S0 q * S1 q * S0 q = !![(0 : R), -1; -1, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two]

/-- Braid relation `S₀ S₁ S₀ = S₁ S₀ S₁ = !![0, -1; -1, 0]` on `(2,1)`. -/
theorem S0_S1_braid (q : Rˣ) :
    S0 q * S1 q * S0 q = S1 q * S0 q * S1 q := by
  have hR : S1 q * S0 q * S1 q = !![(0 : R), -1; -1, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two]
  rw [S0_S1_S0_eq, hR]

/-- **Electron zero-character boundary (`χ_{(2,1)}(Δ₃; q) = 0`)**: the electron word
`Δ₃ = σ₀σ₁σ₀` has vanishing `(2,1)` character over **every** commutative ring `R`, independent of `q`. -/
theorem electron_garside_trace_zero (q : Rˣ) :
    Matrix.trace (S0 q * S1 q * S0 q) = 0 := by
  rw [S0_S1_S0_eq]
  simp [Matrix.trace, Matrix.diag, Fin.sum_univ_two]

/-- **Coxeter steps (`χ_{(2,1)}(L_±; q) = -1`)**: both cyclic steps `L₊ = σ₀σ₁` and
`L₋ = σ₁σ₀` have constant trace `-1` on `(2,1)`. -/
theorem coxeter_step_trace_neg_one (q : Rˣ) :
    Matrix.trace (S0 q * S1 q) = -1 ∧ Matrix.trace (S1 q * S0 q) = -1 := by
  constructor <;>
    simp [S0, S1, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two]

/-- **Borromean step (`χ_{(2,1)}(V₀; q) = -(1 + h²)`)**: a single chiral exchange step
`V₀ = σ₀σ₁⁻¹` has trace `-(1 + h²)` on `(2,1)`. -/
theorem borromean_step_trace (q : Rˣ) :
    Matrix.trace (borromeanStep q) = -(1 + h3Step q ^ 2) := by
  simp [borromeanStep, S0, S1Inv, h3Step, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Fin.sum_univ_two]
  linear_combination -2 * q.mul_inv

/-- Cayley–Hamilton identity `V₀² = -(1 + h²) • V₀ - 1` (`det V₀ = 1`) on `(2,1)`. -/
theorem borromeanStep_sq (q : Rˣ) :
    borromeanStep q * borromeanStep q = (-(1 + h3Step q ^ 2)) • borromeanStep q - 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [borromeanStep, S0, S1Inv, h3Step, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination -((q : R) * ↑q⁻¹ + 3 - 2 * (q : R) ^ 2) * q.mul_inv
  · linear_combination -(2 * (↑q⁻¹ : R)) * q.mul_inv
  · linear_combination (2 * (↑q⁻¹ : R)) * q.mul_inv
  · linear_combination -((q : R) * ↑q⁻¹ + 1 - 2 * (↑q⁻¹ : R) ^ 2) * q.mul_inv

/-- **Nucleon core `(2,1)` character (`χ_{(2,1)}(V₀³; q)`)**: factored Chebyshev cubic form
`-(1 + h²)((1 + h²)² - 3)`. -/
theorem nucleon_core_trace (q : Rˣ) :
    Matrix.trace (nucleonCore q) = -(1 + h3Step q ^ 2) * ((1 + h3Step q ^ 2) ^ 2 - 3) := by
  set t : R := -(1 + h3Step q ^ 2)
  have htr1 : Matrix.trace (1 : Matrix (Fin 2) (Fin 2) R) = 2 := by
    simp [Matrix.trace, Matrix.diag]
  have hcube : nucleonCore q = (t ^ 2 - 1) • borromeanStep q - t • (1 : Matrix (Fin 2) (Fin 2) R) := by
    unfold nucleonCore
    rw [Matrix.mul_assoc, borromeanStep_sq q, Matrix.mul_sub, Matrix.mul_smul, borromeanStep_sq q,
      Matrix.mul_one]
    ext i j
    simp [t]
    ring
  rw [hcube, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_smul, borromean_step_trace q, htr1]
  simp [t, smul_eq_mul]
  ring

/-- Expanded polynomial form `χ_{(2,1)}(V₀³; q) = 2 - 3h⁴ - h⁶`. -/
theorem nucleon_core_trace_expanded (q : Rˣ) :
    Matrix.trace (nucleonCore q) = 2 - 3 * h3Step q ^ 4 - h3Step q ^ 6 := by
  rw [nucleon_core_trace]
  ring

end H3Block21

section OrderedWindow

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

omit [IsStrictOrderedRing K] in
/-- The electron Garside word `Δ₃ = σ₀σ₁σ₀` satisfies `0 ≤ χ_{(2,1)}(Δ₃; q)` at **every** unit `q`
(never deconfines at any `q`). -/
theorem electron_garside_trace_nonneg (q : Kˣ) :
    0 ≤ Matrix.trace (S0 q * S1 q * S0 q) := by
  rw [electron_garside_trace_zero]

/-- Neither Coxeter step `L₊ = σ₀σ₁` nor `L₋ = σ₁σ₀` satisfies `(2,1)` character positivity alone. -/
theorem coxeter_step_unconfined (q : Kˣ) :
    Matrix.trace (S0 q * S1 q) < 0 ∧ Matrix.trace (S1 q * S0 q) < 0 := by
  rcases coxeter_step_trace_neg_one q with ⟨h1, h2⟩
  rw [h1, h2]
  exact ⟨by norm_num, by norm_num⟩

/-- A single Borromean step `V₀ = σ₀σ₁⁻¹` has strictly negative `(2,1)` character at every unit `q`. -/
theorem borromean_step_unconfined (q : Kˣ) :
    Matrix.trace (borromeanStep q) < 0 := by
  rw [borromean_step_trace]
  have hpos : (0 : K) < 1 + h3Step q ^ 2 :=
    add_pos_of_pos_of_nonneg zero_lt_one (sq_nonneg _)
  linarith

/-- **Polynomial single-nucleon confinement window**: `0 ≤ χ_{(2,1)}(V₀³; q)` holds if and only if
`(1 + h²)² ≤ 3` (`h² ≤ √3 − 1` over `ℝ`). -/
theorem nucleon_core_trace_window (q : Kˣ) :
    0 ≤ Matrix.trace (nucleonCore q) ↔ (1 + h3Step q ^ 2) ^ 2 ≤ 3 := by
  rw [nucleon_core_trace]
  have hpos : (0 : K) < 1 + h3Step q ^ 2 :=
    add_pos_of_pos_of_nonneg zero_lt_one (sq_nonneg _)
  have hmul :
      -(1 + h3Step q ^ 2) * ((1 + h3Step q ^ 2) ^ 2 - 3)
        = (1 + h3Step q ^ 2) * (3 - (1 + h3Step q ^ 2) ^ 2) := by ring
  rw [hmul, mul_nonneg_iff_of_pos_left hpos]
  exact ⟨fun h => by linarith, fun h => by linarith⟩

/-- Expanded polynomial form of the single-nucleon confinement window: `h⁴ + 2h² ≤ 2`. -/
theorem nucleon_core_trace_window_poly (q : Kˣ) :
    0 ≤ Matrix.trace (nucleonCore q) ↔ h3Step q ^ 4 + 2 * h3Step q ^ 2 ≤ 2 := by
  rw [nucleon_core_trace_window]
  constructor <;> intro h <;> linarith [show (1 + h3Step q ^ 2) ^ 2 = h3Step q ^ 4 + 2 * h3Step q ^ 2 + 1 by ring]

/-- Strict `(2,1)` stability window `0 < χ_{(2,1)}(V₀³; q) ↔ (1 + h²)² < 3`. -/
theorem nucleon_core_trace_pos_iff (q : Kˣ) :
    0 < Matrix.trace (nucleonCore q) ↔ (1 + h3Step q ^ 2) ^ 2 < 3 := by
  rw [nucleon_core_trace]
  have hpos : (0 : K) < 1 + h3Step q ^ 2 :=
    add_pos_of_pos_of_nonneg zero_lt_one (sq_nonneg _)
  have hmul :
      -(1 + h3Step q ^ 2) * ((1 + h3Step q ^ 2) ^ 2 - 3)
        = (1 + h3Step q ^ 2) * (3 - (1 + h3Step q ^ 2) ^ 2) := by ring
  rw [hmul, mul_pos_iff_of_pos_left hpos]
  exact ⟨fun h => by linarith, fun h => by linarith⟩

/-- Concrete rational deconfinement witness: at `q = 2 ∈ ℚˣ` (`h = 3/2`), `(1 + h²)² = 169/16 > 3`,
so the Borromean baryon core deconfines (`χ_{(2,1)}(V₀³; 2) < 0`) while `χ_{(2,1)}(Δ₃; 2) = 0`. -/
theorem nucleon_core_deconfined_at_two :
    Matrix.trace (nucleonCore (Units.mk0 (2 : ℚ) (by norm_num))) < 0 ∧
    Matrix.trace (S0 (Units.mk0 (2 : ℚ) (by norm_num)) *
      S1 (Units.mk0 (2 : ℚ) (by norm_num)) *
      S0 (Units.mk0 (2 : ℚ) (by norm_num))) = 0 := by
  refine ⟨?_, electron_garside_trace_zero _⟩
  rw [nucleon_core_trace]
  norm_num [h3Step]

end OrderedWindow

end QOU.BraidsAndKnots.TLBlockCatalan
