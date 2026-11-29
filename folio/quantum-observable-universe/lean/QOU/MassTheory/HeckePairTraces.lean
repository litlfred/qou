import QOU.MassTheory.HoefsmitOrth42
import QOU.MassTheory.PairOddWindow

/-!
# Pair characters in the Hecke block `(4,2)`, computed on `TL₆`

`QOU.Mass.PairCharsTL6`, `QOU.Mass.PairOddBound` and `QOU.Mass.PairOddWindow` prove their
results for traces on the 2-defect Temperley–Lieb module of `TL₆`. `QOU.Mass.YoungTL6` gives
an invertible intertwiner from that module to Hoefsmit's seminormal model of the `H₆(q)`
irreducible `(4,2)`, in Young's normalisation. This file transports the results: every pair
word `P·Bᵐ` has the same trace in both models, so the statements hold for the Hecke character
`χ_{(4,2)}` itself.

On the Hecke side `σ_k` is `young42 (k-1) q` and `σ_k⁻¹` is `σ_k − (q − q⁻¹)`, the quadratic
relation; `young42_quadratic` checks that this really is the inverse. `QOU.Mass.HoefsmitOrth42`
conjugates Young's form to Hoefsmit's orthogonal form `orth42`, the model the corpus computes in
(`computations/hoefsmit_mpmath.py`), so the final statements (`orth_pair_*`) are about the
corpus's own matrices.
-/

namespace QOU.Mass.HeckePairTraces

open QOU.Mass.BondCubicTL6 QOU.Mass.YoungTL6 QOU.Mass.PairCharsTL6 QOU.Mass.HoefsmitOrth42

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

/-! ### The Hecke-side words -/

/-- `σ_k⁻¹` on `(4,2)`: `σ_k − (q − q⁻¹)`. -/
noncomputable def youngInv (k : Fin 5) (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  young42 k q - (q - q⁻¹) • 1

/-- The two-nucleon prefix `(σ₁σ₂⁻¹)³(σ₄σ₅⁻¹)³` on `(4,2)`. -/
noncomputable def heckePrefix (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  (young42 0 q * youngInv 1 q) ^ 3 * (young42 3 q * youngInv 4 q) ^ 3

/-- The bond `σ₃σ₄⁻¹σ₂σ₃⁻¹` on `(4,2)`. -/
noncomputable def heckeBond (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  young42 2 q * youngInv 3 q * young42 1 q * youngInv 2 q

/-- The Temperley–Lieb generator `E_{k+1}` on the 2-defect module, at `qi = q⁻¹`. -/
noncomputable def tlE (k : Fin 5) (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  ![tlE1S6D2 q q⁻¹, tlE2S6D2 q q⁻¹, tlE3S6D2 q q⁻¹, tlE4S6D2 q q⁻¹, tlE5S6D2 q q⁻¹] k

set_option maxHeartbeats 4000000 in
/-- `E² = (q + qi)·E` on the 2-defect module, for each generator. -/
theorem tlE_sq' {R : Type*} [CommRing R] (q qi : R) :
    tlE1S6D2 q qi * tlE1S6D2 q qi = (q + qi) • tlE1S6D2 q qi ∧
    tlE2S6D2 q qi * tlE2S6D2 q qi = (q + qi) • tlE2S6D2 q qi ∧
    tlE3S6D2 q qi * tlE3S6D2 q qi = (q + qi) • tlE3S6D2 q qi ∧
    tlE4S6D2 q qi * tlE4S6D2 q qi = (q + qi) • tlE4S6D2 q qi ∧
    tlE5S6D2 q qi * tlE5S6D2 q qi = (q + qi) • tlE5S6D2 q qi := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [tlE1S6D2, tlE2S6D2, tlE3S6D2, tlE4S6D2, tlE5S6D2, Matrix.mul_apply,
      Fin.sum_univ_succ]

/-- `E² = (q + q⁻¹)·E`. -/
theorem tlE_sq (q : ℝ) (k : Fin 5) : tlE k q * tlE k q = (q + q⁻¹) • tlE k q := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := tlE_sq' q q⁻¹
  fin_cases k
  exacts [h1, h2, h3, h4, h5]

section Real

variable (q : ℝ) (hq : 1 < q)
include hq

theorem intertwine_sigma (k : Fin 5) :
    tl42Iso q * (q • 1 - tlE k q) = young42 k q * tl42Iso q := by
  fin_cases k
  · exact intertwine_1 q hq
  · exact intertwine_2 q hq
  · exact intertwine_3 q hq
  · exact intertwine_4 q hq
  · exact intertwine_5 q hq

theorem intertwine_sigmaInv (k : Fin 5) :
    tl42Iso q * (q⁻¹ • 1 - tlE k q) = youngInv k q * tl42Iso q := by
  have hsplit : q⁻¹ • (1 : Matrix (Fin 9) (Fin 9) ℝ) - tlE k q =
      (q • 1 - tlE k q) - (q - q⁻¹) • 1 := by
    rw [sub_smul]; abel
  rw [hsplit, mul_sub, intertwine_sigma q hq k, youngInv, sub_mul, Matrix.mul_smul,
    Matrix.smul_mul, mul_one, one_mul]

/-- **The quadratic relation**: `youngInv k` is the inverse of `young42 k`. -/
theorem young42_quadratic (k : Fin 5) : young42 k q * youngInv k q = 1 := by
  have hq0 : q ≠ 0 := by positivity
  have hE : (q • 1 - tlE k q) * (q⁻¹ • 1 - tlE k q) = 1 := by
    simp only [sub_mul, mul_sub, Matrix.smul_mul, Matrix.mul_smul, one_mul, mul_one, smul_smul,
      inv_mul_cancel₀ hq0, one_smul, tlE_sq q k, add_smul]
    abel
  have h := congrArg (tl42Iso q * ·) hE
  simp only [mul_one] at h
  rw [← mul_assoc, intertwine_sigma q hq k, mul_assoc, intertwine_sigmaInv q hq k,
    ← mul_assoc] at h
  have hc := dT_ne_zero q hq
  have h2 := congrArg (· * tl42IsoAdj q) h
  simp only [mul_assoc, tl42Iso_mul_adj, Matrix.mul_smul, mul_one] at h2
  have h3 := congrArg ((dT q)⁻¹ • ·) h2
  simp only [smul_smul, inv_mul_cancel₀ hc, one_smul] at h3
  exact h3

/-- **Every pair word has the same trace in both models.** -/
theorem pair_trace_eq (m : ℕ) :
    Matrix.trace (heckePrefix q * heckeBond q ^ m) =
      Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ m) := by
  have s := intertwine_sigma q hq
  have si := intertwine_sigmaInv q hq
  have hA : tl42Iso q * vtxA q q⁻¹ = (young42 0 q * youngInv 1 q) * tl42Iso q :=
    intertwine_mul (s 0) (si 1)
  have hB : tl42Iso q * vtxB q q⁻¹ = (young42 3 q * youngInv 4 q) * tl42Iso q :=
    intertwine_mul (s 3) (si 4)
  have hP : tl42Iso q * pairPrefix q q⁻¹ = heckePrefix q * tl42Iso q :=
    intertwine_mul (intertwine_pow hA 3) (intertwine_pow hB 3)
  have hBd : tl42Iso q * bondS6D2 q q⁻¹ = heckeBond q * tl42Iso q :=
    intertwine_mul (intertwine_mul (intertwine_mul (s 2) (si 3)) (s 1)) (si 2)
  exact (trace_eq_of_intertwine (dT_ne_zero q hq) (tl42Iso_mul_adj q) (tl42Iso_adj_mul q)
    (intertwine_mul hP (intertwine_pow hBd m))).symm

/-! ### The pair results, for the Hecke character -/

theorem hecke_pair_trace_one :
    Matrix.trace (heckePrefix q * heckeBond q ^ 1) =
      QOU.Mass.PairOddFails.chi42_1 ((q - q⁻¹) ^ 2) := by
  rw [pair_trace_eq q hq]; exact pair42_trace_one q q⁻¹ (mul_inv_cancel₀ (by positivity))

theorem hecke_pair_trace_two :
    Matrix.trace (heckePrefix q * heckeBond q ^ 2) =
      QOU.Mass.PairOddFails.chi42_2 ((q - q⁻¹) ^ 2) := by
  rw [pair_trace_eq q hq]; exact pair42_trace_two q q⁻¹ (mul_inv_cancel₀ (by positivity))

theorem hecke_pair_trace_three :
    Matrix.trace (heckePrefix q * heckeBond q ^ 3) =
      QOU.Mass.PairOddFails.chi42_3 ((q - q⁻¹) ^ 2) := by
  rw [pair_trace_eq q hq]; exact pair42_trace_three q q⁻¹ (mul_inv_cancel₀ (by positivity))

/-- **Odd pairs eventually fail**, for `χ_{(4,2)}`. -/
theorem hecke_pair_odd_fail :
    ∃ K : ℕ, ∀ k ≥ K, Even k → Matrix.trace (heckePrefix q * heckeBond q ^ (k + 1)) < 0 := by
  obtain ⟨K, hK⟩ := pair42_odd_fail q hq
  exact ⟨K, fun k hk he => (pair_trace_eq q hq _).symm ▸ hK k hk he⟩

/-- **Explicit threshold**, for `χ_{(4,2)}`. -/
theorem hecke_pair_odd_fail_explicit {k : ℕ} (he : Even k)
    (hk : QOU.Mass.PairOddBound.pairThreshold ((q - q⁻¹) ^ 2) < k) :
    Matrix.trace (heckePrefix q * heckeBond q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq q hq]; exact QOU.Mass.PairOddBound.pair42_odd_fail_explicit q hq he hk

/-- **Every odd pair fails on the window**, for `χ_{(4,2)}`. -/
theorem hecke_pair_all_odd_fail_window
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    Matrix.trace (heckePrefix q * heckeBond q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq q hq]
  exact QOU.Mass.PairOddWindow.pair42_all_odd_fail_window q hq hlo hhi he

end Real

/-! ### Hoefsmit's orthogonal form, the corpus's model -/

/-- `σ_k⁻¹` in the orthogonal form. -/
noncomputable def orthInv (k : Fin 5) (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  orth42 k q - (q - q⁻¹) • 1

/-- The prefix `(σ₁σ₂⁻¹)³(σ₄σ₅⁻¹)³` in the orthogonal form. -/
noncomputable def orthPrefix (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  (orth42 0 q * orthInv 1 q) ^ 3 * (orth42 3 q * orthInv 4 q) ^ 3

/-- The bond `σ₃σ₄⁻¹σ₂σ₃⁻¹` in the orthogonal form. -/
noncomputable def orthBond (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  orth42 2 q * orthInv 3 q * orth42 1 q * orthInv 2 q

section Orth

variable (q : ℝ) (hq : 1 < q)
include hq

theorem orth_sigma (k : Fin 5) : hoefsmitD q * young42 k q = orth42 k q * hoefsmitD q := by
  fin_cases k
  · exact orth_intertwine_1 q hq
  · exact orth_intertwine_2 q hq
  · exact orth_intertwine_3 q hq
  · exact orth_intertwine_4 q hq
  · exact orth_intertwine_5 q hq

theorem orth_sigmaInv (k : Fin 5) : hoefsmitD q * youngInv k q = orthInv k q * hoefsmitD q := by
  rw [youngInv, orthInv, mul_sub, orth_sigma q hq k, sub_mul, Matrix.mul_smul, Matrix.smul_mul,
    mul_one, one_mul]

/-- **The orthogonal and the Young pair words have the same trace.** -/
theorem orth_trace_eq (m : ℕ) :
    Matrix.trace (orthPrefix q * orthBond q ^ m) = Matrix.trace (heckePrefix q * heckeBond q ^ m) := by
  have s := orth_sigma q hq
  have si := orth_sigmaInv q hq
  have hP : hoefsmitD q * heckePrefix q = orthPrefix q * hoefsmitD q :=
    intertwine_mul (intertwine_pow (intertwine_mul (s 0) (si 1)) 3)
      (intertwine_pow (intertwine_mul (s 3) (si 4)) 3)
  have hBd : hoefsmitD q * heckeBond q = orthBond q * hoefsmitD q :=
    intertwine_mul (intertwine_mul (intertwine_mul (s 2) (si 3)) (s 1)) (si 2)
  exact (trace_eq_of_intertwine one_ne_zero (by rw [one_smul]; exact hoefsmitD_mul_inv q hq)
    (by rw [one_smul]; exact hoefsmitD_inv_mul q hq) (intertwine_mul hP (intertwine_pow hBd m))).symm

/-- **The corpus's pair characters are the `TL₆` traces.** -/
theorem orth_pair_trace_eq_tl (m : ℕ) :
    Matrix.trace (orthPrefix q * orthBond q ^ m) =
      Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ m) := by
  rw [orth_trace_eq q hq, pair_trace_eq q hq]

theorem orth_pair_trace_one :
    Matrix.trace (orthPrefix q * orthBond q ^ 1) = QOU.Mass.PairOddFails.chi42_1 ((q - q⁻¹) ^ 2) := by
  rw [orth_trace_eq q hq]; exact hecke_pair_trace_one q hq

theorem orth_pair_trace_two :
    Matrix.trace (orthPrefix q * orthBond q ^ 2) = QOU.Mass.PairOddFails.chi42_2 ((q - q⁻¹) ^ 2) := by
  rw [orth_trace_eq q hq]; exact hecke_pair_trace_two q hq

theorem orth_pair_trace_three :
    Matrix.trace (orthPrefix q * orthBond q ^ 3) = QOU.Mass.PairOddFails.chi42_3 ((q - q⁻¹) ^ 2) := by
  rw [orth_trace_eq q hq]; exact hecke_pair_trace_three q hq

/-- **Odd pairs eventually fail**, in the corpus's model. -/
theorem orth_pair_odd_fail :
    ∃ K : ℕ, ∀ k ≥ K, Even k → Matrix.trace (orthPrefix q * orthBond q ^ (k + 1)) < 0 := by
  obtain ⟨K, hK⟩ := hecke_pair_odd_fail q hq
  exact ⟨K, fun k hk he => (orth_trace_eq q hq _).symm ▸ hK k hk he⟩

/-- **Explicit threshold**, in the corpus's model. -/
theorem orth_pair_odd_fail_explicit {k : ℕ} (he : Even k)
    (hk : QOU.Mass.PairOddBound.pairThreshold ((q - q⁻¹) ^ 2) < k) :
    Matrix.trace (orthPrefix q * orthBond q ^ (k + 1)) < 0 := by
  rw [orth_trace_eq q hq]; exact hecke_pair_odd_fail_explicit q hq he hk

/-- **Every odd pair fails on the window**, in the corpus's model. -/
theorem orth_pair_all_odd_fail_window
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    Matrix.trace (orthPrefix q * orthBond q ^ (k + 1)) < 0 := by
  rw [orth_trace_eq q hq]; exact hecke_pair_all_odd_fail_window q hq hlo hhi he

end Orth

end QOU.Mass.HeckePairTraces
