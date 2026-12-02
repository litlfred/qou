import QOU.MassTheory.HeckePairTraces
import QOU.Transcendental.MassTheory.HoefsmitOrth42Real
import QOU.Transcendental.MassTheory.PairOddWindowReal

/-!
# QOU.Transcendental.MassTheory.HeckePairTracesReal — `ℝ` Orthogonal & `Real.sqrt`/`logb` Layer

Transports the `[Field K]` Young seminormal pair traces of `QOU/MassTheory/HeckePairTraces.lean`
to Hoefsmit's `Real.sqrt`-rescaled orthogonal basis `orth42` (`HoefsmitOrth42Real`) and
instantiates the `Real.logb` (`PairOddBoundReal`) and `Real.sqrt` (`PairOddWindowReal`) wrappers.
-/

namespace QOU.Mass.HeckePairTraces

open QOU.Mass.BondCubicTL6 QOU.Mass.YoungTL6 QOU.Mass.PairCharsTL6 QOU.Mass.HoefsmitOrth42

/-- `σ_k⁻¹` on `(4,2)` over `ℝ`. -/
noncomputable abbrev youngInv (k : Fin 5) (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  youngInvField k q

/-- Two-nucleon prefix `(σ₁σ₂⁻¹)³(σ₄σ₅⁻¹)³` on `(4,2)` over `ℝ`. -/
noncomputable abbrev heckePrefix (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  heckePrefixField q

/-- Bond `σ₃σ₄⁻¹σ₂σ₃⁻¹` on `(4,2)` over `ℝ`. -/
noncomputable abbrev heckeBond (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  heckeBondField q

/-- Temperley–Lieb generator `E_{k+1}` on `(4,2)` over `ℝ`. -/
noncomputable abbrev tlE (k : Fin 5) (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  tlEField k q

theorem tlE_sq (q : ℝ) (k : Fin 5) : tlE k q * tlE k q = (q + q⁻¹) • tlE k q :=
  tlEField_sq q k

section Real

variable (q : ℝ) (hq : 1 < q)
include hq

theorem intertwine_sigma (k : Fin 5) :
    tl42Iso q * (q • 1 - tlE k q) = young42 k q * tl42Iso q :=
  intertwineField_sigma q hq k

theorem intertwine_sigmaInv (k : Fin 5) :
    tl42Iso q * (q⁻¹ • 1 - tlE k q) = youngInv k q * tl42Iso q :=
  intertwineField_sigmaInv q hq k

theorem young42_quadratic (k : Fin 5) : young42 k q * youngInv k q = 1 :=
  young42Field_quadratic q hq k

theorem pair_trace_eq (m : ℕ) :
    Matrix.trace (heckePrefix q * heckeBond q ^ m) =
      Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ m) :=
  pair_trace_eq_field q hq m

theorem hecke_pair_trace_one :
    Matrix.trace (heckePrefix q * heckeBond q ^ 1) =
      QOU.Mass.PairOddFails.chi42_1 ((q - q⁻¹) ^ 2) :=
  hecke_pair_trace_one_field q hq

theorem hecke_pair_trace_two :
    Matrix.trace (heckePrefix q * heckeBond q ^ 2) =
      QOU.Mass.PairOddFails.chi42_2 ((q - q⁻¹) ^ 2) :=
  hecke_pair_trace_two_field q hq

theorem hecke_pair_trace_three :
    Matrix.trace (heckePrefix q * heckeBond q ^ 3) =
      QOU.Mass.PairOddFails.chi42_3 ((q - q⁻¹) ^ 2) :=
  hecke_pair_trace_three_field q hq

theorem hecke_pair_odd_fail :
    ∃ K : ℕ, ∀ k ≥ K, Even k → Matrix.trace (heckePrefix q * heckeBond q ^ (k + 1)) < 0 :=
  hecke_pair_odd_fail_field q hq

theorem hecke_pair_odd_fail_explicit {k : ℕ} (he : Even k)
    (hk : QOU.Mass.PairOddBound.pairThreshold ((q - q⁻¹) ^ 2) < k) :
    Matrix.trace (heckePrefix q * heckeBond q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq q hq]; exact QOU.Mass.PairOddBound.pair42_odd_fail_explicit q hq he hk

theorem hecke_pair_all_odd_fail_window
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    Matrix.trace (heckePrefix q * heckeBond q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq q hq]
  exact QOU.Mass.PairOddWindow.pair42_all_odd_fail_window q hq hlo hhi he

end Real

/-! ### Hoefsmit's orthogonal form over `ℝ` -/

noncomputable def orthInv (k : Fin 5) (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  orth42 k q - (q - q⁻¹) • 1

noncomputable def orthPrefix (q : ℝ) : Matrix (Fin 9) (Fin 9) ℝ :=
  (orth42 0 q * orthInv 1 q) ^ 3 * (orth42 3 q * orthInv 4 q) ^ 3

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
  change hoefsmitD q * (young42 k q - (q - q⁻¹) • 1) = orthInv k q * hoefsmitD q
  rw [orthInv, mul_sub, orth_sigma q hq k, sub_mul, Matrix.mul_smul, Matrix.smul_mul,
    mul_one, one_mul]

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

theorem orth_pair_odd_fail :
    ∃ K : ℕ, ∀ k ≥ K, Even k → Matrix.trace (orthPrefix q * orthBond q ^ (k + 1)) < 0 := by
  obtain ⟨K, hK⟩ := hecke_pair_odd_fail q hq
  exact ⟨K, fun k hk he => (orth_trace_eq q hq _).symm ▸ hK k hk he⟩

theorem orth_pair_odd_fail_explicit {k : ℕ} (he : Even k)
    (hk : QOU.Mass.PairOddBound.pairThreshold ((q - q⁻¹) ^ 2) < k) :
    Matrix.trace (orthPrefix q * orthBond q ^ (k + 1)) < 0 := by
  rw [orth_trace_eq q hq]; exact hecke_pair_odd_fail_explicit q hq he hk

theorem orth_pair_all_odd_fail_window
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    Matrix.trace (orthPrefix q * orthBond q ^ (k + 1)) < 0 := by
  rw [orth_trace_eq q hq]; exact hecke_pair_all_odd_fail_window q hq hlo hhi he

end Orth

end QOU.Mass.HeckePairTraces
