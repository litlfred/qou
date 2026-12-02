import QOU.MassTheory.YoungTL6
import QOU.MassTheory.PairOddWindow

/-!
# Pair characters in the Hecke block `(4,2)`, computed on `TL₆` — `[Field K]` Rational Layer

`0` `ℝ`/`ℂ` imports, `0` `Real.sqrt`, `0` `Real.logb`, `0 sorry`!

Transports the `TL₆` 2-defect pair traces (`PairCharsTL6`, `PairOddBound`, `PairOddWindow`) to
Young's rational seminormal model `young42Field` of the `H₆(q)` irreducible `(4,2)` over **any
strict ordered field `K`** (`ℚ`, `ℚ(q)`), using the `[CommRing R]` polynomial intertwiners
`intertwineP_1..5`, `tl42Iso_mul_adj`, `tl42Iso_adj_mul` from `YoungTL6`:

* `young42Field_quadratic`: `young42Field k q * youngInvField k q = 1`.
* `pair_trace_eq_field`: `tr(heckePrefixField q * heckeBondField q ^ m) = tr(pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ m)`.
* `hecke_pair_trace_one_field`, `hecke_pair_trace_two_field`, `hecke_pair_trace_three_field`.
* `hecke_pair_odd_fail_field` (Archimedean ordered field), `hecke_pair_odd_fail_rat_explicit_field`
  (explicit rational threshold), and `hecke_pair_all_odd_fail_ordField` (`2/3 ≤ (q - q⁻¹)²`).

Hoefsmit's `Real.sqrt`-rescaled orthogonal basis `orth42` and the `Real.logb`/`Real.sqrt` window
wrappers live behind `QOU/Transcendental/MassTheory/HeckePairTracesReal.lean`.
-/

namespace QOU.Mass.HeckePairTraces

open QOU.Mass.BondCubicTL6 QOU.Mass.YoungTL6 QOU.Mass.PairCharsTL6

/-! ### Transport along an intertwiner -/

section Transport

variable {n : Type*} [Fintype n] [DecidableEq n] {K : Type*} [Field K]

/-- An intertwiner with a two-sided inverse up to a nonzero scalar preserves traces. -/
theorem trace_eq_of_intertwine {T S A B : Matrix n n K} {c : K} (hc : c ≠ 0)
    (hTS : T * S = c • 1) (hST : S * T = c • 1) (h : T * A = B * T) :
    Matrix.trace A = Matrix.trace B := by
  have h1 : Matrix.trace (S * T * A) = c * Matrix.trace A := by
    rw [hST, Matrix.smul_mul, one_mul, Matrix.trace_smul, smul_eq_mul]
  have h2 : Matrix.trace (S * T * A) = c * Matrix.trace B := by
    rw [mul_assoc, h, ← mul_assoc, Matrix.trace_mul_comm, ← mul_assoc, hTS, Matrix.smul_mul,
      one_mul, Matrix.trace_smul, smul_eq_mul]
  exact mul_left_cancel₀ hc (h1.symm.trans h2)

omit [DecidableEq n] in
theorem intertwine_mul {T A B A' B' : Matrix n n K} (hA : T * A = A' * T) (hB : T * B = B' * T) :
    T * (A * B) = A' * B' * T := by
  rw [← mul_assoc, hA, mul_assoc, hB, mul_assoc]

theorem intertwine_pow {T A A' : Matrix n n K} (hA : T * A = A' * T) (m : ℕ) :
    T * A ^ m = A' ^ m * T := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ, pow_succ, intertwine_mul ih hA]

end Transport

/-! ### Generic-Field Young Seminormal `(4,2)` Generators & Pair Words -/

/-- Young's rational seminormal `σ_{k+1}` on `(4,2)` over any field `K`. -/
def young42Field {K : Type*} [Field K] (k : Fin 5) (q : K) : Matrix (Fin 9) (Fin 9) K :=
  (dY q)⁻¹ • ![youngP_1 q, youngP_2 q, youngP_3 q, youngP_4 q, youngP_5 q] k

/-- `σ_{k+1}⁻¹ = σ_{k+1} − (q − q⁻¹)` over any field `K`. -/
def youngInvField {K : Type*} [Field K] (k : Fin 5) (q : K) : Matrix (Fin 9) (Fin 9) K :=
  young42Field k q - (q - q⁻¹) • 1

/-- Two-nucleon prefix `(σ₁σ₂⁻¹)³(σ₄σ₅⁻¹)³` on `(4,2)` over any field `K`. -/
def heckePrefixField {K : Type*} [Field K] (q : K) : Matrix (Fin 9) (Fin 9) K :=
  (young42Field 0 q * youngInvField 1 q) ^ 3 * (young42Field 3 q * youngInvField 4 q) ^ 3

/-- Bond word `σ₃σ₄⁻¹σ₂σ₃⁻¹` on `(4,2)` over any field `K`. -/
def heckeBondField {K : Type*} [Field K] (q : K) : Matrix (Fin 9) (Fin 9) K :=
  young42Field 2 q * youngInvField 3 q * young42Field 1 q * youngInvField 2 q

/-- Temperley–Lieb generator `E_{k+1}` on the 2-defect module at `qi = q⁻¹` over any field `K`. -/
def tlEField {K : Type*} [Field K] (k : Fin 5) (q : K) : Matrix (Fin 9) (Fin 9) K :=
  ![tlE1S6D2 q q⁻¹, tlE2S6D2 q q⁻¹, tlE3S6D2 q q⁻¹, tlE4S6D2 q q⁻¹, tlE5S6D2 q q⁻¹] k

set_option maxHeartbeats 4000000 in
/-- `E² = (q + qi)·E` on the 2-defect module over any `[CommRing R]`. -/
theorem tlE_sq' {R : Type*} [CommRing R] (q qi : R) :
    tlE1S6D2 q qi * tlE1S6D2 q qi = (q + qi) • tlE1S6D2 q qi ∧
    tlE2S6D2 q qi * tlE2S6D2 q qi = (q + qi) • tlE2S6D2 q qi ∧
    tlE3S6D2 q qi * tlE3S6D2 q qi = (q + qi) • tlE3S6D2 q qi ∧
    tlE4S6D2 q qi * tlE4S6D2 q qi = (q + qi) • tlE4S6D2 q qi ∧
    tlE5S6D2 q qi * tlE5S6D2 q qi = (q + qi) • tlE5S6D2 q qi := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [tlE1S6D2, tlE2S6D2, tlE3S6D2, tlE4S6D2, tlE5S6D2, Matrix.mul_apply,
      Fin.sum_univ_succ]

theorem tlEField_sq {K : Type*} [Field K] (q : K) (k : Fin 5) :
    tlEField k q * tlEField k q = (q + q⁻¹) • tlEField k q := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := tlE_sq' q q⁻¹
  fin_cases k
  exacts [h1, h2, h3, h4, h5]

section OrderedField

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable (q : K) (hq : 1 < q)
include hq

theorem dYField_ne_zero : dY q ≠ 0 := by
  have h0 : q ≠ 0 := by positivity
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q ^ 4 + 1 ≠ 0 := by positivity
  have h3 : q ^ 2 - q + 1 ≠ 0 := by nlinarith [sq_nonneg (q - 1)]
  have h4 : q ^ 2 + q + 1 ≠ 0 := by positivity
  simp [dY, h0, h1, h2, h3, h4]

theorem dTField_ne_zero : dT q ≠ 0 := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : q ^ 4 + 1 ≠ 0 := by positivity
  have h3 : q ^ 2 - q + 1 ≠ 0 := by nlinarith [sq_nonneg (q - 1)]
  have h4 : q ^ 2 + q + 1 ≠ 0 := by positivity
  simp [dT, h1, h2, h3, h4]

theorem intertwineField_sigma (k : Fin 5) :
    tl42Iso q * (q • 1 - tlEField k q) = young42Field k q * tl42Iso q := by
  have hq0 : q ≠ 0 := by positivity
  have hdY := dYField_ne_zero q hq
  fin_cases k
  · change tl42Iso q * (q • 1 - tlE1S6D2 q q⁻¹) = (dY q)⁻¹ • youngP_1 q * tl42Iso q
    have h := intertwineP_1 q q⁻¹ (mul_inv_cancel₀ hq0)
    rw [Matrix.mul_smul] at h
    rw [Matrix.smul_mul, ← h, smul_smul, inv_mul_cancel₀ hdY, one_smul]
  · change tl42Iso q * (q • 1 - tlE2S6D2 q q⁻¹) = (dY q)⁻¹ • youngP_2 q * tl42Iso q
    have h := intertwineP_2 q q⁻¹ (mul_inv_cancel₀ hq0)
    rw [Matrix.mul_smul] at h
    rw [Matrix.smul_mul, ← h, smul_smul, inv_mul_cancel₀ hdY, one_smul]
  · change tl42Iso q * (q • 1 - tlE3S6D2 q q⁻¹) = (dY q)⁻¹ • youngP_3 q * tl42Iso q
    have h := intertwineP_3 q q⁻¹ (mul_inv_cancel₀ hq0)
    rw [Matrix.mul_smul] at h
    rw [Matrix.smul_mul, ← h, smul_smul, inv_mul_cancel₀ hdY, one_smul]
  · change tl42Iso q * (q • 1 - tlE4S6D2 q q⁻¹) = (dY q)⁻¹ • youngP_4 q * tl42Iso q
    have h := intertwineP_4 q q⁻¹ (mul_inv_cancel₀ hq0)
    rw [Matrix.mul_smul] at h
    rw [Matrix.smul_mul, ← h, smul_smul, inv_mul_cancel₀ hdY, one_smul]
  · change tl42Iso q * (q • 1 - tlE5S6D2 q q⁻¹) = (dY q)⁻¹ • youngP_5 q * tl42Iso q
    have h := intertwineP_5 q q⁻¹ (mul_inv_cancel₀ hq0)
    rw [Matrix.mul_smul] at h
    rw [Matrix.smul_mul, ← h, smul_smul, inv_mul_cancel₀ hdY, one_smul]

theorem intertwineField_sigmaInv (k : Fin 5) :
    tl42Iso q * (q⁻¹ • 1 - tlEField k q) = youngInvField k q * tl42Iso q := by
  have hsplit : q⁻¹ • (1 : Matrix (Fin 9) (Fin 9) K) - tlEField k q =
      (q • 1 - tlEField k q) - (q - q⁻¹) • 1 := by
    rw [sub_smul]; abel
  rw [hsplit, mul_sub, intertwineField_sigma q hq k, youngInvField, sub_mul, Matrix.mul_smul,
    Matrix.smul_mul, mul_one, one_mul]

/-- Quadratic relation `young42Field k q * youngInvField k q = 1` over any strict ordered field `K`. -/
theorem young42Field_quadratic (k : Fin 5) : young42Field k q * youngInvField k q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hE : (q • 1 - tlEField k q) * (q⁻¹ • 1 - tlEField k q) = 1 := by
    simp only [sub_mul, mul_sub, Matrix.smul_mul, Matrix.mul_smul, one_mul, mul_one, smul_smul,
      inv_mul_cancel₀ hq0, one_smul, tlEField_sq q k, add_smul]
    abel
  have h := congrArg (tl42Iso q * ·) hE
  simp only [mul_one] at h
  rw [← mul_assoc, intertwineField_sigma q hq k, mul_assoc, intertwineField_sigmaInv q hq k,
    ← mul_assoc] at h
  have hc := dTField_ne_zero q hq
  have h2 := congrArg (· * tl42IsoAdj q) h
  simp only [mul_assoc, tl42Iso_mul_adj, Matrix.mul_smul, mul_one] at h2
  have h3 := congrArg ((dT q)⁻¹ • ·) h2
  simp only [smul_smul, inv_mul_cancel₀ hc, one_smul] at h3
  exact h3

/-- Every pair word `P · B^m` has the same trace in Young's `(4,2)` model and on `TL₆`, over any
strict ordered field `K` (`1 < q`). -/
theorem pair_trace_eq_field (m : ℕ) :
    Matrix.trace (heckePrefixField q * heckeBondField q ^ m) =
      Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ m) := by
  have s := intertwineField_sigma q hq
  have si := intertwineField_sigmaInv q hq
  have hA : tl42Iso q * vtxA q q⁻¹ = (young42Field 0 q * youngInvField 1 q) * tl42Iso q :=
    intertwine_mul (s 0) (si 1)
  have hB : tl42Iso q * vtxB q q⁻¹ = (young42Field 3 q * youngInvField 4 q) * tl42Iso q :=
    intertwine_mul (s 3) (si 4)
  have hP : tl42Iso q * pairPrefix q q⁻¹ = heckePrefixField q * tl42Iso q :=
    intertwine_mul (intertwine_pow hA 3) (intertwine_pow hB 3)
  have hBd : tl42Iso q * bondS6D2 q q⁻¹ = heckeBondField q * tl42Iso q :=
    intertwine_mul (intertwine_mul (intertwine_mul (s 2) (si 3)) (s 1)) (si 2)
  exact (trace_eq_of_intertwine (dTField_ne_zero q hq) (tl42Iso_mul_adj q) (tl42Iso_adj_mul q)
    (intertwine_mul hP (intertwine_pow hBd m))).symm

theorem hecke_pair_trace_one_field :
    Matrix.trace (heckePrefixField q * heckeBondField q ^ 1) =
      QOU.Mass.PairOddFails.chi42_1 ((q - q⁻¹) ^ 2) := by
  rw [pair_trace_eq_field q hq]; exact pair42_trace_one q q⁻¹ (mul_inv_cancel₀ (by positivity))

theorem hecke_pair_trace_two_field :
    Matrix.trace (heckePrefixField q * heckeBondField q ^ 2) =
      QOU.Mass.PairOddFails.chi42_2 ((q - q⁻¹) ^ 2) := by
  rw [pair_trace_eq_field q hq]; exact pair42_trace_two q q⁻¹ (mul_inv_cancel₀ (by positivity))

theorem hecke_pair_trace_three_field :
    Matrix.trace (heckePrefixField q * heckeBondField q ^ 3) =
      QOU.Mass.PairOddFails.chi42_3 ((q - q⁻¹) ^ 2) := by
  rw [pair_trace_eq_field q hq]; exact pair42_trace_three q q⁻¹ (mul_inv_cancel₀ (by positivity))

/-- Explicit rational threshold for `χ_{(4,2)}` over any strict ordered field `K`. -/
theorem hecke_pair_odd_fail_rat_explicit_field {k : ℕ} (he : Even k)
    (hk : 2 * QOU.Mass.PairOddBound.ratPairThreshold ((q - q⁻¹) ^ 2) < (k : K)) :
    Matrix.trace (heckePrefixField q * heckeBondField q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq_field q hq]
  exact QOU.Mass.PairOddBound.pair42_odd_fail_rat_explicit q hq he hk

/-- Every odd pair fails on `2/3 ≤ (q - q⁻¹)²` for `χ_{(4,2)}` over any strict ordered field `K`. -/
theorem hecke_pair_all_odd_fail_ordField
    (hlo : (2 / 3 : K) ≤ (q - q⁻¹) ^ 2) {k : ℕ} (he : Even k) :
    Matrix.trace (heckePrefixField q * heckeBondField q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq_field q hq]
  exact QOU.Mass.PairOddWindow.pair42_all_odd_fail_ordField q hq hlo he

/-- Odd pairs eventually fail for `χ_{(4,2)}` over any Archimedean strict ordered field `K`. -/
theorem hecke_pair_odd_fail_field [Archimedean K] :
    ∃ N : ℕ, ∀ k ≥ N, Even k → Matrix.trace (heckePrefixField q * heckeBondField q ^ (k + 1)) < 0 := by
  obtain ⟨N, hN⟩ := exists_nat_gt (2 * QOU.Mass.PairOddBound.ratPairThreshold ((q - q⁻¹) ^ 2))
  refine ⟨N, fun k hk he => hecke_pair_odd_fail_rat_explicit_field q hq he ?_⟩
  exact lt_of_lt_of_le hN (Nat.cast_le.mpr hk)

end OrderedField

end QOU.Mass.HeckePairTraces
