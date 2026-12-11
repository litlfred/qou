import QOU.Core.DenominatorFreeCommRingFormulations
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# The K-weight exponent of the nucleon split is forced, on every level of the tower

Owner, 2026-11-27: *"make sure you work on all strands on the full tower"*, *"dervie k-weight
expoentn"*, *"dont look at leadgin term only"*. Beans `qou-myts`, `qou-99qc`, `qou-6a2z`.

The Gibbs map of PR #9475 gives `m_n − m_p = E·log(τ_p/τ_n)`, and every route so far has had
`τ_p/τ_n = q²` from the `K`-weight `K = diag(q, q⁻¹)` of the convention-D trace
`Tr(K^{⊗n} ·)/[2]^n`. This file asks where the exponent `2` comes from and whether anything on
the tower can change it, working purely over `[CommRing R]` with `q : Rˣ` and
`QouUniversalInput R` (`0` `[Field]`, `0` `field_simp`).

## What is proved

1. `markov_forces_K`: over **any** `[CommRing R]` and `q : Rˣ`, on one strand pair with the corpus
   braiding `Ř` (`Ř(u⊗u) = q·u⊗u`, `Ř(d⊗d) = q·d⊗d`, `Ř(u⊗d) = d⊗u`,
   `Ř(d⊗u) = u⊗d + h·d⊗u`, `h = q − q⁻¹`), let `K` be **any** `2 × 2` matrix over `R`. If the
   `K`-weighted partial trace has the Markov property `ptr_K(Ř) = z·ptr_K(1)`, then `K` is
   diagonal and `q²·K_dd = K_uu`.
2. `markov_forces_z_cleared` & `markov_forces_z`: over `[CommRing R]`,
   `(z (q² + 1) - q³) K_uu = 0`; over `I : QouUniversalInput R` whenever `K_uu` is a unit,
   `z = I.convDWeightZ = q³(q² + 1)⁻¹ ∈ R` (Convention D). `markov_K_exists` shows the diagonal
   weight `diag(a, a q⁻²)` satisfies the Markov property over every `QouUniversalInput R`.
3. `mirror_forces_K`: with the mirror braiding, `q²·K_uu = K_dd`.
4. `strandWeight_flip`: on `n = a + b + 1` strands, turning one `d` strand into a `u` strand
   multiplies the `K^{⊗n}` eigenvalue by `q²`, for every `a, b`.
5. `spectator_ratio_cleared` & `spectator_ratio`: spectator strands enter as a tensor factor and
   cancel cross-multiplicatively (`Tr(Ap ⊗ B) · Tr(An) = Tr(Ap) · Tr(An ⊗ B)`) over every
   `[CommRing R]` (and cancel `Tr(B)` directly when `Tr(B) ∈ Rˣ`).
6. `gibbs_split_full_tower`: uses `Real.log` and lives behind the transcendental boundary in
   `QOU.Transcendental.Nuclear.NucleonSplitFullTowerGibbs`.
7. `left_markov_forces_K`, `no_two_sided_markov`: the partial trace over the FIRST strand is
   Markov only for the inverse weight (`q²·K_uu = K_dd`), so `(q⁴ - 1) K_uu = 0` for any two-sided
   Markov weight over `[CommRing R]`.

## What is NOT claimed

* Nothing about `E` (the scale) or about distinct elements for the two nucleons (route 2).
* No numerical value enters. Generic `[CommRing R]` throughout (§7c).

-- Ref: [leitner2026] docs/audits/2026-11-27-nucleon-split-full-tower.md
-- Ref: [leitner2026] docs/audits/2026-11-27-nucleon-split-single-element-theorem.md
-/

namespace QOU.Nuclear.NucleonSplitFullTower

open Matrix QOU.Core.DenominatorFreeCommRingFormulations

section Generic

variable {R : Type*} [CommRing R]

/-- The corpus braiding `Ř` on `R² ⊗ R²` for `q : Rˣ`, index `(strand₁, strand₂)` with
`0 = u`, `1 = d`. -/
def rCheck (q : Rˣ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R := fun a b =>
  if a = (0, 0) ∧ b = (0, 0) then (q : R)
  else if a = (1, 1) ∧ b = (1, 1) then (q : R)
  else if a = (1, 0) ∧ b = (0, 1) then 1
  else if a = (0, 1) ∧ b = (1, 0) then 1
  else if a = (1, 0) ∧ b = (1, 0) then (q : R) - ((q⁻¹ : Rˣ) : R)
  else 0

/-- The mirror braiding: the skein term on the other off-diagonal entry. -/
def rMirror (q : Rˣ) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R := fun a b =>
  if a = (0, 0) ∧ b = (0, 0) then (q : R)
  else if a = (1, 1) ∧ b = (1, 1) then (q : R)
  else if a = (1, 0) ∧ b = (0, 1) then 1
  else if a = (0, 1) ∧ b = (1, 0) then 1
  else if a = (0, 1) ∧ b = (0, 1) then (q : R) - ((q⁻¹ : Rˣ) : R)
  else 0

/-- `K`-weighted partial trace over the second strand: `(id ⊗ Tr)((1 ⊗ K)·M)`. -/
def ptrK (K : Matrix (Fin 2) (Fin 2) R) (M : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) :
    Matrix (Fin 2) (Fin 2) R :=
  fun i j => ∑ k : Fin 2, ∑ m : Fin 2, K k m * M (i, m) (j, k)

theorem ptrK_one (K : Matrix (Fin 2) (Fin 2) R) (i j : Fin 2) :
    ptrK K 1 i j = if i = j then K 0 0 + K 1 1 else 0 := by
  fin_cases i <;> fin_cases j <;>
    simp [ptrK, Fin.sum_univ_two, Matrix.one_apply]

theorem ptrK_rCheck (q : Rˣ) (K : Matrix (Fin 2) (Fin 2) R) :
    ptrK K (rCheck q) 0 0 = (q : R) * K 0 0 ∧ ptrK K (rCheck q) 0 1 = K 0 1 ∧
    ptrK K (rCheck q) 1 0 = K 1 0 ∧
    ptrK K (rCheck q) 1 1 = ((q : R) - ((q⁻¹ : Rˣ) : R)) * K 0 0 + (q : R) * K 1 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [ptrK, rCheck, Fin.sum_univ_two] <;> ring

theorem ptrK_rMirror (q : Rˣ) (K : Matrix (Fin 2) (Fin 2) R) :
    ptrK K (rMirror q) 0 0 = (q : R) * K 0 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) * K 1 1 ∧
    ptrK K (rMirror q) 0 1 = K 0 1 ∧ ptrK K (rMirror q) 1 0 = K 1 0 ∧
    ptrK K (rMirror q) 1 1 = (q : R) * K 1 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [ptrK, rMirror, Fin.sum_univ_two] <;> ring

/-- **The Markov property forces the `K`-weight (`[CommRing R]`).** Any `K` whose weighted partial
trace is Markov for the corpus braiding is diagonal with `q²·K_dd = K_uu`. -/
theorem markov_forces_K (q : Rˣ) (z : R) (K : Matrix (Fin 2) (Fin 2) R)
    (hM : ∀ i j, ptrK K (rCheck q) i j = z * ptrK K 1 i j) :
    K 0 1 = 0 ∧ K 1 0 = 0 ∧ (q : R) ^ 2 * K 1 1 = K 0 0 := by
  obtain ⟨h00, h01, h10, h11⟩ := ptrK_rCheck q K
  have e00 := hM 0 0; have e01 := hM 0 1; have e10 := hM 1 0; have e11 := hM 1 1
  rw [ptrK_one] at e00 e01 e10 e11
  simp at e00 e01 e10 e11
  refine ⟨by rw [← h01, e01], by rw [← h10, e10], ?_⟩
  have key : (q : R) * K 0 0 = ((q : R) - ((q⁻¹ : Rˣ) : R)) * K 0 0 + (q : R) * K 1 1 := by
    rw [← h00, ← h11, e00, e11]
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  linear_combination (-(q : R)) * key + K 0 0 * hqi

/-- Cleared Markov-parameter relation `(z (q² + 1) - q³) K_uu = 0` over any `[CommRing R]`. -/
theorem markov_forces_z_cleared (q : Rˣ) (z : R) (K : Matrix (Fin 2) (Fin 2) R)
    (hM : ∀ i j, ptrK K (rCheck q) i j = z * ptrK K 1 i j) :
    (z * ((q : R) ^ 2 + 1) - (q : R) ^ 3) * K 0 0 = 0 := by
  obtain ⟨-, -, hd⟩ := markov_forces_K q z K hM
  obtain ⟨h00, -, -, -⟩ := ptrK_rCheck q K
  have e00 := hM 0 0
  rw [ptrK_one, h00] at e00
  simp at e00
  have hq2 : (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2) = 1 := by
    calc (q : R) ^ 2 * (((q⁻¹ : Rˣ) : R) ^ 2)
        = ((q : R) * ((q⁻¹ : Rˣ) : R)) ^ 2 := by ring
      _ = 1 := by rw [q.mul_inv, one_pow]
  have hd_inv : K 1 1 = (((q⁻¹ : Rˣ) : R) ^ 2) * K 0 0 := by
    calc K 1 1 = (((q⁻¹ : Rˣ) : R) ^ 2 * (q : R) ^ 2) * K 1 1 := by
            rw [mul_comm (((q⁻¹ : Rˣ) : R) ^ 2), hq2, one_mul]
      _ = (((q⁻¹ : Rˣ) : R) ^ 2) * ((q : R) ^ 2 * K 1 1) := by ring
      _ = (((q⁻¹ : Rˣ) : R) ^ 2) * K 0 0 := by rw [hd]
  rw [hd_inv] at e00
  linear_combination (-(q : R) ^ 2) * e00 - (z * K 0 0) * hq2

/-- Over `QouUniversalInput R`, whenever `K 0 0` is a unit, the Markov parameter is forced to equal
Convention D's `I.convDWeightZ = q³ (q² + 1)⁻¹ ∈ R`. -/
theorem markov_forces_z (I : QouUniversalInput R) (z : R)
    (K : Matrix (Fin 2) (Fin 2) R) (hK : IsUnit (K 0 0))
    (hM : ∀ i j, ptrK K (rCheck I.q) i j = z * ptrK K 1 i j) :
    z = I.convDWeightZ := by
  have hcl := markov_forces_z_cleared I.q z K hM
  have hzero : z * ((I.q : R) ^ 2 + 1) - (I.q : R) ^ 3 = 0 :=
    hK.mul_left_eq_zero.mp hcl
  have hsqi : ((I.q : R) ^ 2 + 1) * ((I.qSqAddOne⁻¹ : Rˣ) : R) = 1 := by
    rw [← I.val_qSqAddOne]; exact I.qSqAddOne.mul_inv
  unfold QouUniversalInput.convDWeightZ
  linear_combination ((I.qSqAddOne⁻¹ : Rˣ) : R) * hzero - z * hsqi

/-- The diagonal weight `diag(a, a q⁻²)` is Markov with `z = I.convDWeightZ = q³(q² + 1)⁻¹`
over **every** `[CommRing R]` and `I : QouUniversalInput R`: the forcing theorem is non-vacuous. -/
theorem markov_K_exists (I : QouUniversalInput R) (a : R) :
    ∀ i j,
      ptrK (!![a, 0; 0, a * (((I.q⁻¹ : Rˣ) : R) ^ 2)]) (rCheck I.q) i j =
        I.convDWeightZ * ptrK (!![a, 0; 0, a * (((I.q⁻¹ : Rˣ) : R) ^ 2)]) 1 i j := by
  intro i j
  have hqi : (I.q : R) * ((I.q⁻¹ : Rˣ) : R) = 1 := I.q.mul_inv
  have hsqi : ((I.q : R) ^ 2 + 1) * ((I.qSqAddOne⁻¹ : Rˣ) : R) = 1 := by
    rw [← I.val_qSqAddOne]; exact I.qSqAddOne.mul_inv
  fin_cases i <;> fin_cases j <;>
    simp [ptrK, rCheck, Fin.sum_univ_two, QouUniversalInput.convDWeightZ]
  · linear_combination -(a * (I.q : R)) * hsqi -
      (a * (I.q : R) * ((I.qSqAddOne⁻¹ : Rˣ) : R) * ((I.q : R) * ((I.q⁻¹ : Rˣ) : R) + 1)) * hqi
  · linear_combination -(a * (I.q : R)) * hsqi -
      (a * (I.q : R) * ((I.qSqAddOne⁻¹ : Rˣ) : R) * ((I.q : R) * ((I.q⁻¹ : Rˣ) : R) + 1) -
        a * ((I.q⁻¹ : Rˣ) : R)) * hqi

/-- **Mirror orientation**: the same magnitude, with `u` and `d` exchanged. -/
theorem mirror_forces_K (q : Rˣ) (z : R) (K : Matrix (Fin 2) (Fin 2) R)
    (hM : ∀ i j, ptrK K (rMirror q) i j = z * ptrK K 1 i j) :
    K 0 1 = 0 ∧ K 1 0 = 0 ∧ (q : R) ^ 2 * K 0 0 = K 1 1 := by
  obtain ⟨h00, h01, h10, h11⟩ := ptrK_rMirror q K
  have e00 := hM 0 0; have e01 := hM 0 1; have e10 := hM 1 0; have e11 := hM 1 1
  rw [ptrK_one] at e00 e01 e10 e11
  simp at e00 e01 e10 e11
  refine ⟨by rw [← h01, e01], by rw [← h10, e10], ?_⟩
  have key : (q : R) * K 0 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) * K 1 1 = (q : R) * K 1 1 := by
    rw [← h00, ← h11, e00, e11]
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  linear_combination (q : R) * key + K 1 1 * hqi

/-- `K`-weighted partial trace over the FIRST strand: `(Tr ⊗ id)((K ⊗ 1)·M)`. -/
def ptrKL (K : Matrix (Fin 2) (Fin 2) R) (M : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R) :
    Matrix (Fin 2) (Fin 2) R :=
  fun i j => ∑ k : Fin 2, ∑ m : Fin 2, K k m * M (m, i) (k, j)

theorem ptrKL_one (K : Matrix (Fin 2) (Fin 2) R) (i j : Fin 2) :
    ptrKL K 1 i j = if i = j then K 0 0 + K 1 1 else 0 := by
  fin_cases i <;> fin_cases j <;>
    simp [ptrKL, Fin.sum_univ_two, Matrix.one_apply]

/-- **The left partial trace is Markov only for the INVERSE weight.** -/
theorem left_markov_forces_K (q : Rˣ) (z : R) (K : Matrix (Fin 2) (Fin 2) R)
    (hM : ∀ i j, ptrKL K (rCheck q) i j = z * ptrKL K 1 i j) :
    K 0 1 = 0 ∧ K 1 0 = 0 ∧ (q : R) ^ 2 * K 0 0 = K 1 1 := by
  have h00 : ptrKL K (rCheck q) 0 0 =
      (q : R) * K 0 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) * K 1 1 := by
    simp [ptrKL, rCheck, Fin.sum_univ_two]; ring
  have h01 : ptrKL K (rCheck q) 0 1 = K 0 1 := by simp [ptrKL, rCheck, Fin.sum_univ_two]
  have h10 : ptrKL K (rCheck q) 1 0 = K 1 0 := by simp [ptrKL, rCheck, Fin.sum_univ_two]
  have h11 : ptrKL K (rCheck q) 1 1 = (q : R) * K 1 1 := by
    simp [ptrKL, rCheck, Fin.sum_univ_two]; ring
  have e00 := hM 0 0; have e01 := hM 0 1; have e10 := hM 1 0; have e11 := hM 1 1
  rw [ptrKL_one] at e00 e01 e10 e11
  simp at e00 e01 e10 e11
  refine ⟨by rw [← h01, e01], by rw [← h10, e10], ?_⟩
  have key : (q : R) * K 0 0 + ((q : R) - ((q⁻¹ : Rˣ) : R)) * K 1 1 = (q : R) * K 1 1 := by
    rw [← h00, ← h11, e00, e11]
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  linear_combination (q : R) * key + K 1 1 * hqi

/-- **No two-sided Markov weight (`[CommRing R]`).** -/
theorem no_two_sided_markov (q : Rˣ) (z w : R) (K : Matrix (Fin 2) (Fin 2) R)
    (hR : ∀ i j, ptrK K (rCheck q) i j = z * ptrK K 1 i j)
    (hL : ∀ i j, ptrKL K (rCheck q) i j = w * ptrKL K 1 i j) :
    ((q : R) ^ 4 - 1) * K 0 0 = 0 := by
  obtain ⟨-, -, hr⟩ := markov_forces_K q z K hR
  obtain ⟨-, -, hl⟩ := left_markov_forces_K q w K hL
  linear_combination (q : R) ^ 2 * hl + hr

/-- `K^{⊗n}` eigenvalue on a strand configuration with `a` up and `b` down strands. -/
def strandWeight (ku kd : R) (a b : ℕ) : R := ku ^ a * kd ^ b

/-- **Tower independence.** With the forced weight `q²·k_d = k_u`, turning one `d` strand into a
`u` strand multiplies the `K^{⊗n}` eigenvalue by `q²`, for every `a, b`. -/
theorem strandWeight_flip (q ku kd : R) (hd : q ^ 2 * kd = ku) (a b : ℕ) :
    strandWeight ku kd (a + 1) b = q ^ 2 * strandWeight ku kd a (b + 1) := by
  unfold strandWeight; rw [← hd]; ring

/-- Division-free cross-multiplied spectator tensor cancellation over any `[CommRing R]`. -/
theorem spectator_ratio_cleared {m k : Type*} [Fintype m] [Fintype k]
    (Ap An : Matrix m m R) (B : Matrix k k R) :
    trace (kroneckerMap (· * ·) Ap B) * trace An =
      trace Ap * trace (kroneckerMap (· * ·) An B) := by
  rw [trace_kronecker, trace_kronecker]
  ring

/-- Unit-cancelled spectator trace ratio over any `[CommRing R]` when `trace B` and `trace An`
are units (`uB`, `uAn`). -/
theorem spectator_ratio {m k : Type*} [Fintype m] [Fintype k]
    (Ap An : Matrix m m R) (B : Matrix k k R)
    (uAn uB : Rˣ) (hAn : (uAn : R) = trace An) (hB : (uB : R) = trace B) :
    trace (kroneckerMap (· * ·) Ap B) * (((uAn * uB)⁻¹ : Rˣ) : R) =
      trace Ap * ((uAn⁻¹ : Rˣ) : R) := by
  have _ := hAn
  have hBinv : trace B * ((uB⁻¹ : Rˣ) : R) = 1 := by rw [← hB]; exact uB.mul_inv
  rw [trace_kronecker, _root_.mul_inv_rev, Units.val_mul]
  linear_combination (trace Ap * ((uAn⁻¹ : Rˣ) : R)) * hBinv

end Generic

end QOU.Nuclear.NucleonSplitFullTower
