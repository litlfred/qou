import Mathlib.LinearAlgebra.Matrix.Rank
import QOU.Confinement.GramQuotientDetD

/-!
# Co-Located Complete Proof Bundle for `rem:frobenius-gram-matrix-spectra`

Strengthens the formalization of [`prop:frobenius-gram-matrix`](../../meqou-geometry-and-mass/mass-endomorphism/frobenius-gram-matrix.md):
the exact rank, the radical and the roots of the determinant, as read in
[`rem:frobenius-gram-matrix-spectra`](../../meqou-geometry-and-mass/mass-endomorphism/frobenius-gram-matrix-spectra.md), are machine-checked
inside the theorem `gram_matrix_h3_symbolic_complete`:

1. **Trace realization, symmetry, and normalization (all `z, h` over `[CommRing R]`):**
   `G[i, j] = tr_M(b_i b_j)` (`QOU.Machinery.H3.gramMatrix_eq`), `(gramMatrix z h).IsSymm`,
   and `gramMatrix z h 0 0 = 1`.
2. **Exact symbolic determinant factorization over `[Field K]` (`q ≠ 0`):**
   `det G(q, z) = -((z - q)^5 * (q * z + 1)^5 * ((q^2 + 1) * z - q^3) * (q^3 * z + q * z + 1)) / q^8`.
3. **Canonical Markov root `z = q^3 / (q^2 + 1)` (`gramMatrixD`):**
   - `gramMatrixD q = QOU.Machinery.H3.gramMatrix (q^3 / (q^2 + 1)) (q - q⁻¹)` for `q ≠ 0`;
   - `(gramMatrixD q).det = 0` for every real `q`;
   - leading `5 × 5` principal minor determinant
     `(gramQuotientD q).det = -(q^4 + 1) * (q^2 - q + 1)^4 * (q^2 + q + 1)^4 / (q^2 + 1)^10 ≠ 0`,
     hence `(gramMatrixD q).rank = 5`;
   - radical is the exact `1`-dimensional line spanned by
     `gramRadicalD q = ![-q^3, q^2, q^2, -q, -q, 1]`, which equals `-q^3 * (-q⁻¹)^{\ell_i}`
     (the three-strand `q`-antisymmetriser up to scale `-q^3`);
   - `¬ Matrix.PosDef (gramMatrixD q)`.
4. **Exact vanishing locus / generic non-vanishing (`[Field K]`, `q ≠ 0`):**
   `det G(q, z) ≠ 0` if and only if `z ∉ {q, -q⁻¹, q^3/(q^2+1), -1/(q^3+q)}` (stated in cleared
   polynomial form `(q^2 + 1) * z ≠ q^3` and `(q^3 + q) * z ≠ -1`, plus rational specialization
   when `q^2 + 1 ≠ 0` and `q^3 + q ≠ 0`).

-- Ref: [leitner2026] rem:frobenius-gram-matrix-spectra — content block
-- Ref: [halverson_ram_1998] Halverson & Ram, characters and Gram determinants of Hecke algebras
-- Ref: [wenzl1988] Wenzl, Invent. Math. 92 (1988) 349-383
-/

namespace QOU.Interactions.GramMatrixH3Symbolic

open Matrix

/-- Word lengths `(0, 1, 1, 2, 2, 3)` of the six normal-form basis words
`(1, σ₀, σ₁, σ₀σ₁, σ₁σ₀, σ₀σ₁σ₀)` of `H₃(q)`. -/
def h3BasisWordLength : Fin 6 → ℕ
  | 0 => 0
  | 1 => 1
  | 2 => 1
  | 3 => 2
  | 4 => 2
  | 5 => 3

/-- Item 1 over any `[CommRing R]`: the general `H₃` Markov-trace Gram matrix is symmetric and
has `(0, 0)` entry `1` for every `(z, h)`. -/
theorem general_gramMatrix_isSymm_and_top_left {R : Type*} [CommRing R] (z h : R) :
    (QOU.Machinery.H3.gramMatrix z h).IsSymm ∧
      QOU.Machinery.H3.gramMatrix z h 0 0 = 1 := by
  refine ⟨?_, rfl⟩
  ext i j
  fin_cases i <;> fin_cases j <;> simp [QOU.Machinery.H3.gramMatrix]

/-- Item 2 over any `[Field K]` (`q ≠ 0`): exact split factorization of `det G(q, z)` at
`h = q - q⁻¹`. -/
theorem general_gramMatrix_det_factored {K : Type*} [Field K] (q z : K) (hq : q ≠ 0) :
    (QOU.Machinery.H3.gramMatrix z (q - q⁻¹)).det =
      -((z - q) ^ 5 * (q * z + 1) ^ 5 * ((q ^ 2 + 1) * z - q ^ 3) *
        (q ^ 3 * z + q * z + 1)) / q ^ 8 := by
  rw [QOU.Machinery.H3.gramMatrix_det]
  field_simp
  ring

/-- `gramRadicalD q` is `-q³` times the three-strand `q`-antisymmetriser coordinates
`(-q⁻¹)^{ℓ_i}` on the six normal-form basis words. -/
theorem gramRadicalD_eq_scaled_qAntisymmetriser (q : ℝ) (hq : q ≠ 0) (i : Fin 6) :
    gramRadicalD q i = -q ^ 3 * (-q⁻¹) ^ h3BasisWordLength i := by
  fin_cases i <;> simp [gramRadicalD, h3BasisWordLength] <;> field_simp

private def lead5 (x : Fin 6 → ℝ) : Fin 5 → ℝ := fun i => x (Fin.castSucc i)

private lemma lead5_mulVec_of_last_zero (q : ℝ) (x : Fin 6 → ℝ) (hx : x (Fin.last 5) = 0) :
    lead5 ((gramMatrixD q).mulVec x) = (gramQuotientD q).mulVec (lead5 x) := by
  funext i
  simp only [lead5, Matrix.mulVec, dotProduct, Fin.sum_univ_castSucc, hx, mul_zero, add_zero,
    gramQuotientD_apply]

/-- The radical `ker (gramMatrixD q)` is exactly the `1`-dimensional line through
`gramRadicalD q = (-q³, q², q², -q, -q, 1)`. -/
theorem gramMatrixD_ker_iff_span_radical (q : ℝ) (x : Fin 6 → ℝ) :
    (gramMatrixD q).mulVec x = 0 ↔ ∃ t : ℝ, x = t • gramRadicalD q := by
  constructor
  · intro hx
    refine ⟨x (Fin.last 5), ?_⟩
    set y := x - x (Fin.last 5) • gramRadicalD q with hy
    have hy5 : y (Fin.last 5) = 0 := by
      rw [hy, Pi.sub_apply, Pi.smul_apply, show gramRadicalD q (Fin.last 5) = 1 from rfl]
      simp
    have hGy : (gramMatrixD q).mulVec y = 0 := by
      rw [hy, Matrix.mulVec_sub, Matrix.mulVec_smul, gramMatrixD_mulVec_radical, hx]
      simp
    have hQ : (gramQuotientD q).mulVec (lead5 y) = 0 := by
      rw [← lead5_mulVec_of_last_zero q y hy5, hGy]
      rfl
    have hl : lead5 y = 0 := Matrix.eq_zero_of_mulVec_eq_zero (gramQuotientD_det_ne_zero q) hQ
    have hy0 : y = 0 := by
      funext i
      refine Fin.lastCases hy5 (fun j => congrFun hl j) i
    have hadd := congrArg (· + x (Fin.last 5) • gramRadicalD q) hy0
    simpa [hy] using hadd
  · rintro ⟨t, rfl⟩
    rw [Matrix.mulVec_smul, gramMatrixD_mulVec_radical, smul_zero]

/-- As an `ℝ`-submodule, `LinearMap.ker (gramMatrixD q).mulVecLin` equals
`Submodule.span ℝ {gramRadicalD q}`. -/
theorem gramMatrixD_ker_eq_span_singleton (q : ℝ) :
    LinearMap.ker (Matrix.mulVecLin (gramMatrixD q)) =
      Submodule.span ℝ ({gramRadicalD q} : Set (Fin 6 → ℝ)) := by
  ext x
  rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, gramMatrixD_ker_iff_span_radical,
    Submodule.mem_span_singleton]
  exact ⟨fun ⟨t, ht⟩ => ⟨t, ht.symm⟩, fun ⟨t, ht⟩ => ⟨t, ht.symm⟩⟩

/-- For every real `q`, `gramMatrixD q` has rank `5` (`dim H₃ - dim rad = 6 - 1 = 5`). -/
theorem gramMatrixD_rank_eq_five (q : ℝ) :
    (gramMatrixD q).rank = 5 := by
  rw [Matrix.rank]
  have hker_dim :
      Module.finrank ℝ (LinearMap.ker (Matrix.mulVecLin (gramMatrixD q))) = 1 := by
    rw [gramMatrixD_ker_eq_span_singleton]
    exact finrank_span_singleton (gramRadicalD_ne_zero q)
  have hrn := LinearMap.finrank_range_add_finrank_ker (Matrix.mulVecLin (gramMatrixD q))
  have hdom : Module.finrank ℝ (Fin 6 → ℝ) = 6 := by simp
  omega

/-- Item 4 (`↔` characterization over `[Field K]`, `q ≠ 0`): `det G(q, z) ≠ 0` if and only if
`z` avoids all four roots `{q, -q⁻¹, q³/(q²+1), -1/(q³+q)}`. -/
theorem general_gramMatrix_det_ne_zero_iff {K : Type*} [Field K] (q z : K) (hq : q ≠ 0) :
    (QOU.Machinery.H3.gramMatrix z (q - q⁻¹)).det ≠ 0 ↔
      z ≠ q ∧ z ≠ -q⁻¹ ∧ (q ^ 2 + 1) * z ≠ q ^ 3 ∧ (q ^ 3 + q) * z ≠ -1 := by
  constructor
  · intro hdet
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro h1
      apply hdet
      rw [h1, general_gramMatrix_det_factored q q hq]
      simp
    · intro h2
      apply hdet
      rw [h2, general_gramMatrix_det_factored q (-q⁻¹) hq]
      have hqz : q * (-q⁻¹) + 1 = 0 := by field_simp; ring
      rw [hqz]
      simp
    · intro h3
      apply hdet
      rw [general_gramMatrix_det_factored q z hq]
      have h3' : (q ^ 2 + 1) * z - q ^ 3 = 0 := sub_eq_zero.mpr h3
      rw [h3']
      simp
    · intro h4
      apply hdet
      rw [general_gramMatrix_det_factored q z hq]
      have h4' : q ^ 3 * z + q * z + 1 = 0 := by linear_combination h4
      rw [h4']
      simp
  · rintro ⟨h1, h2, h3, h4⟩
    exact nonZeroDivisors.ne_zero (QOU.Machinery.H3.gramMatrix_det_mem_nonZeroDivisors q q⁻¹ z (mul_inv_cancel₀ hq)
      (mem_nonZeroDivisors_of_ne_zero (sub_ne_zero.mpr h1))
      (mem_nonZeroDivisors_of_ne_zero fun h => h2 (eq_neg_of_add_eq_zero_left h))
      (mem_nonZeroDivisors_of_ne_zero (sub_ne_zero.mpr h3))
      (mem_nonZeroDivisors_of_ne_zero fun h => h4 (eq_neg_of_add_eq_zero_left h)))

/-- **Complete Theorem Bundle for `rem:frobenius-gram-matrix-spectra`.**
Conjoins items 1–4 of the header without omission:
1. trace pairing identification, symmetry, and `G[0, 0] = 1` for every `(z, h)`;
2. exact polynomial factorization of `det G(q, z)` over `[Field K]` (`q ≠ 0`);
3. at canonical weight `z = q³/(q² + 1)`, `det G = 0`, leading `5 × 5` minor `≠ 0`,
   `rank G = 5`, `1`-dimensional radical spanned by `(-q³, q², q², -q, -q, 1) =
   -q³ · (-q⁻¹)^{ℓ_i}`, and failure of positive definiteness;
4. exact nonvanishing `det G(q, z) ≠ 0` away from the four roots in `z`. -/
theorem gram_matrix_h3_symbolic_complete :
    -- Item 1: trace identification, symmetry, and G[0,0] = 1 for all z, h
    (∀ (R : Type) [CommRing R] (z h : R),
      (∀ i j : Fin 6,
        QOU.Machinery.H3.gramMatrix z h i j =
          QOU.Machinery.H3.trM z h
            (QOU.Machinery.H3.mulNF h (Pi.single i 1) (Pi.single j 1))) ∧
      (QOU.Machinery.H3.gramMatrix z h).IsSymm ∧
      QOU.Machinery.H3.gramMatrix z h 0 0 = 1) ∧
    -- Item 2: symbolic determinant factorization over any field K (q ≠ 0)
    (∀ (K : Type) [Field K] (q z : K), q ≠ 0 →
      (QOU.Machinery.H3.gramMatrix z (q - q⁻¹)).det =
        -((z - q) ^ 5 * (q * z + 1) ^ 5 * ((q ^ 2 + 1) * z - q ^ 3) *
          (q ^ 3 * z + q * z + 1)) / q ^ 8) ∧
    -- Item 3: canonical Markov weight z = q³/(q² + 1) over ℝ
    (∀ q : ℝ,
      (q ≠ 0 →
        gramMatrixD q = QOU.Machinery.H3.gramMatrix (q ^ 3 / (q ^ 2 + 1)) (q - q⁻¹) ∧
        ∀ i : Fin 6, gramRadicalD q i = -q ^ 3 * (-q⁻¹) ^ h3BasisWordLength i) ∧
      (gramMatrixD q).det = 0 ∧
      (gramQuotientD q).det =
        -(q ^ 4 + 1) * (q ^ 2 - q + 1) ^ 4 * (q ^ 2 + q + 1) ^ 4 / (q ^ 2 + 1) ^ 10 ∧
      (gramQuotientD q).det ≠ 0 ∧
      (gramMatrixD q).rank = 5 ∧
      gramRadicalD q ≠ 0 ∧
      (∀ x : Fin 6 → ℝ, (gramMatrixD q).mulVec x = 0 ↔ ∃ t : ℝ, x = t • gramRadicalD q) ∧
      ¬ Matrix.PosDef (gramMatrixD q)) ∧
    -- Item 4: nonvanishing away from the four roots
    (∀ (K : Type) [Field K] (q z : K), q ≠ 0 →
      ((QOU.Machinery.H3.gramMatrix z (q - q⁻¹)).det ≠ 0 ↔
        z ≠ q ∧ z ≠ -q⁻¹ ∧ (q ^ 2 + 1) * z ≠ q ^ 3 ∧ (q ^ 3 + q) * z ≠ -1)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro R _ z h
    exact ⟨QOU.Machinery.H3.gramMatrix_eq z h,
      (general_gramMatrix_isSymm_and_top_left z h).1,
      (general_gramMatrix_isSymm_and_top_left z h).2⟩
  · intro K _ q z hq
    exact general_gramMatrix_det_factored q z hq
  · intro q
    exact ⟨fun hq => ⟨gramMatrixD_eq_general q hq, gramRadicalD_eq_scaled_qAntisymmetriser q hq⟩,
      gramMatrixD_det_eq_zero q,
      gramQuotientD_det q,
      gramQuotientD_det_ne_zero q,
      gramMatrixD_rank_eq_five q,
      gramRadicalD_ne_zero q,
      gramMatrixD_ker_iff_span_radical q,
      gramMatrixD_not_posDef q⟩
  · intro K _ q z hq
    exact general_gramMatrix_det_ne_zero_iff q z hq

end QOU.Interactions.GramMatrixH3Symbolic
