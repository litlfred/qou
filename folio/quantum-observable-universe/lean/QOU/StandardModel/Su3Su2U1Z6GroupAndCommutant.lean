import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Parameterized `𝔰𝔲(3) ⊕ 𝔰𝔲(2)` Commutant and `5̄ ⊕ 10` Trace Ratio (`qou-txc1` Part (b))

Pure algebraic formalization (`0 sorry`, `0 axiom`) of the re-scoped
`qou-txc1` commutant and trace-ratio targets (`owner-rulings.md` row 43):

1. **Section 1 (relocated to `QOU.Transcendental.StandardModel.Su3Su2U1Z6ComplexGroupIso`, `epic qou-dk7p`):**
   Complex unitary group isomorphism `(SU(3) × SU(2) × U(1)) ⧸ ker φ ≃* S(U(3) × U(2))` with `ker φ ≃* ℤ/6ℤ`.

2. **Section 2 — Commutant of `𝔰𝔩₃(K) ⊕ 𝔰𝔩₂(K)` in `𝔰𝔩₅(K)` and Parameterized Trace Ratio on `5̄ ⊕ 10`:**
   - Over any commutative ring `K` in which `2` is invertible (`[CommRing K] [Invertible (2 : K)]`,
     `AGENTS.md` §7c), proves that the traceless commutant of
     `sl3_oplus_sl2 K` inside `Matrix (Fin 5) (Fin 5) K` is strictly 1-dimensional, spanned by
     `Y0 K = diag(-2, -2, -2, 3, 3)` (`mem_traceless_commutant_sl3_sl2_iff`).
   - Leaving the commutant normalization `α : K` as an **explicit free parameter** per the
     `2026-11-22` quark-charge derivation ruling (`Q5 α = T3 K + α • Y0 K`), evaluates the
     exact quadratic traces on `5`, `5̄`, and `10 = Λ²(5)`, proving the Dynkin proportionality
     `tr10_Q_sq α = 3 * tr5_Q_sq α` and the parameterized trace ratio on `5̄ ⊕ 10`:
     `tr5bar10_T3_sq K / tr5bar10_Q_sq α = 1 / (1 + 60 * α ^ 2)`,
     which equals `3 / 8` if and only if `α ^ 2 = 1 / 36` (`α = ±1/6`).
   - The charge matrix, its weights, the commutant theorem and every trace identity without a
     fraction (`tr5bar10_T3_sq`, `tr5bar10_Q_sq`) hold at ring level; the `_invOf` lemmas state the
     traces carrying `1/2` with `⅟2`. The statements that name a fraction (`tr5_T3_sq`,
     `tr5_Q_sq`, `tr10_T3_sq`, `tr10_Q_sq`, both trace-ratio theorems) are kept over a field of
     characteristic zero, as specialisations.

3. **Section 3 — part (c):** the former carrier `BringKummerSU5EmbeddingHypothesis` was satisfied
   by `α = 1/6` and is retired (2026-11-27). Part (c) is now the flavour `W` construction,
   bean `qou-j3w6`.

-- Ref: [baez-huerta2010] Baez & Huerta, Bull. Amer. Math. Soc. 47 (2010) 483–552, Theorem 1.
-/

namespace QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant

open Matrix

/-! ## Section 2: Commutant of `𝔰𝔩₃(K) ⊕ 𝔰𝔩₂(K)` in `𝔰𝔩₅(K)` & Parameterized `5̄ ⊕ 10` Trace Ratio -/

section ParameterizedCommutantTraceRatio

variable {K : Type*} [CommRing K]

/-- The 11-dimensional block-diagonal traceless Lie subalgebra `𝔰𝔩₃(K) ⊕ 𝔰𝔩₂(K)` inside
`Matrix (Fin 5) (Fin 5) K` (colour indices `{0, 1, 2}`, weak indices `{3, 4}`). -/
def sl3_oplus_sl2 (K : Type*) [Ring K] : Set (Matrix (Fin 5) (Fin 5) K) :=
  {X | (∀ i j : Fin 5, (i.1 < 3 ↔ ¬ j.1 < 3) → X i j = 0) ∧
       X 0 0 + X 1 1 + X 2 2 = 0 ∧
       X 3 3 + X 4 4 = 0}

/-- Integer-scaled traceless commutant generator `Y₀ = diag(-2, -2, -2, 3, 3) ∈ 𝔰𝔩₅(K)`. -/
def Y0 (K : Type*) [Ring K] : Matrix (Fin 5) (Fin 5) K :=
  Matrix.diagonal ![-2, -2, -2, 3, 3]

/-- Weak third-isospin generator `T₃ = diag(0, 0, 0, 1/2, -1/2) ∈ 𝔰𝔩₃(K) ⊕ 𝔰𝔩₂(K)`. -/
def T3 (K : Type*) [CommRing K] [Invertible (2 : K)] : Matrix (Fin 5) (Fin 5) K :=
  Matrix.diagonal ![0, 0, 0, ⅟(2 : K), -⅟(2 : K)]

/-- `Y0 K` is traceless (`Tr(Y₀) = 0`). -/
theorem trace_Y0 : (Y0 K).trace = 0 := by
  simp [Y0, Matrix.trace, Matrix.diag, Fin.sum_univ_five]
  ring

/-- `T3 K` lies in `sl3_oplus_sl2 K` and is traceless. -/
theorem T3_mem_sl3_oplus_sl2 [Invertible (2 : K)] : T3 K ∈ sl3_oplus_sl2 K := by
  refine ⟨?_, ?_, ?_⟩
  · intro i j hij
    have hne : i ≠ j := by intro h; subst h; exact iff_not_self hij
    simp [T3, Matrix.diagonal_apply_ne _ hne]
  · simp [T3]
  · simp [T3]

/-- Elementary `5 × 5` matrix `E_{ab}` with `1` at `(a, b)` and `0` elsewhere. -/
def elemMat (K : Type*) [Ring K] (a b : Fin 5) : Matrix (Fin 5) (Fin 5) K :=
  fun i j => if i = a ∧ j = b then 1 else 0

theorem elemMat_diag_eq_zero (a b c : Fin 5) (hab : a ≠ b) :
    elemMat K a b c c = 0 := by
  simp only [elemMat]
  rw [if_neg]
  rintro ⟨h1, h2⟩
  exact hab (h1.symm.trans h2)

theorem mul_elemMat_col (Y : Matrix (Fin 5) (Fin 5) K) (a b i : Fin 5) :
    (Y * elemMat K a b) i b = Y i a := by
  fin_cases a <;> simp [Matrix.mul_apply, elemMat]

theorem elemMat_mul_col (Y : Matrix (Fin 5) (Fin 5) K) (a b i : Fin 5) :
    (elemMat K a b * Y) i b = if i = a then Y b b else 0 := by
  by_cases hia : i = a
  · subst hia
    fin_cases b <;> simp [Matrix.mul_apply, elemMat]
  · simp [Matrix.mul_apply, elemMat, hia]

/-- Helper: elementary off-diagonal matrix `E_{ab}` with `a ≠ b` in the same `{0,1,2}` or `{3,4}`
block belongs to `sl3_oplus_sl2 K`. -/
theorem elemMat_mem_sl3_oplus_sl2 (a b : Fin 5) (hab : a ≠ b)
    (hblk : a.1 < 3 ↔ b.1 < 3) :
    elemMat K a b ∈ sl3_oplus_sl2 K := by
  refine ⟨?_, ?_, ?_⟩
  · intro i j hij
    simp only [elemMat]
    rw [if_neg]
    rintro ⟨hia, hjb⟩
    subst hia; subst hjb
    tauto
  · simp [elemMat_diag_eq_zero a b _ hab]
  · simp [elemMat_diag_eq_zero a b _ hab]

/-- **Exact 1D Commutant Theorem (`qou-txc1` Part (b), `2026-11-22` Rescope):**
A traceless `5 × 5` matrix `Y` commutes with every `X ∈ sl3_oplus_sl2 K` if and only if
`Y = α • Y0 K` for some free normalization scalar `α : K`. -/
theorem mem_traceless_commutant_sl3_sl2_iff [Invertible (2 : K)] (Y : Matrix (Fin 5) (Fin 5) K) :
    ((∀ X ∈ sl3_oplus_sl2 K, Y * X = X * Y) ∧ Y.trace = 0) ↔
      ∃ α : K, Y = α • Y0 K := by
  constructor
  · rintro ⟨hcomm, htr⟩
    -- Helper extracting entries from `Y * elemMat K a b = elemMat K a b * Y`
    have hE : ∀ (a b : Fin 5), a ≠ b → (a.1 < 3 ↔ b.1 < 3) →
        (∀ i : Fin 5, i ≠ a → Y i a = 0) ∧ Y a a = Y b b := by
      intro a b hab hblk
      have hmem := elemMat_mem_sl3_oplus_sl2 (K := K) a b hab hblk
      have hc := hcomm _ hmem
      refine ⟨?_, ?_⟩
      · intro i hia
        have hij := congrFun (congrFun hc i) b
        rw [mul_elemMat_col, elemMat_mul_col, if_neg hia] at hij
        exact hij
      · have hij := congrFun (congrFun hc a) b
        rw [mul_elemMat_col, elemMat_mul_col, if_pos rfl] at hij
        exact hij
    have h01 := hE 0 1 (by decide) (by decide)
    have h12 := hE 1 2 (by decide) (by decide)
    have h20 := hE 2 0 (by decide) (by decide)
    have h34 := hE 3 4 (by decide) (by decide)
    have h43 := hE 4 3 (by decide) (by decide)
    have htr5 : Y 0 0 + Y 1 1 + Y 2 2 + Y 3 3 + Y 4 4 = 0 := by
      simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_five, add_assoc] using htr
    have hd1 : Y 1 1 = Y 0 0 := h01.2.symm
    have hd2 : Y 2 2 = Y 0 0 := (h12.2.symm).trans hd1
    have hd4 : Y 4 4 = Y 3 3 := h34.2.symm
    refine ⟨-(⅟(2 : K) * Y 0 0), ?_⟩
    have hsum : 2 * Y 3 3 = -(3 * Y 0 0) := by
      rw [hd1, hd2, hd4] at htr5
      calc 2 * Y 3 3 = (Y 0 0 + Y 0 0 + Y 0 0 + Y 3 3 + Y 3 3) - 3 * Y 0 0 := by ring
        _ = 0 - 3 * Y 0 0 := by rw [htr5]
        _ = -(3 * Y 0 0) := by ring
    have e2 : ⅟(2 : K) * 2 = 1 := invOf_mul_self _
    have hY33 : Y 3 3 = -(⅟(2 : K) * Y 0 0) * 3 := by
      linear_combination (⅟(2 : K)) * hsum - Y 3 3 * e2
    have hY00 : Y 0 0 = -(⅟(2 : K) * Y 0 0) * -2 := by
      linear_combination -Y 0 0 * e2
    ext i j
    fin_cases i <;> fin_cases j
    · simpa [Y0] using hY00
    · exact (h12.1 0 (by decide)).trans (by simp [Y0])
    · exact (h20.1 0 (by decide)).trans (by simp [Y0])
    · exact (h34.1 0 (by decide)).trans (by simp [Y0])
    · exact (h43.1 0 (by decide)).trans (by simp [Y0])
    · exact (h01.1 1 (by decide)).trans (by simp [Y0])
    · simpa [Y0, hd1] using hY00
    · exact (h20.1 1 (by decide)).trans (by simp [Y0])
    · exact (h34.1 1 (by decide)).trans (by simp [Y0])
    · exact (h43.1 1 (by decide)).trans (by simp [Y0])
    · exact (h01.1 2 (by decide)).trans (by simp [Y0])
    · exact (h12.1 2 (by decide)).trans (by simp [Y0])
    · simpa [Y0, hd2] using hY00
    · exact (h34.1 2 (by decide)).trans (by simp [Y0])
    · exact (h43.1 2 (by decide)).trans (by simp [Y0])
    · exact (h01.1 3 (by decide)).trans (by simp [Y0])
    · exact (h12.1 3 (by decide)).trans (by simp [Y0])
    · exact (h20.1 3 (by decide)).trans (by simp [Y0])
    · simp [Y0, hY33]
    · exact (h43.1 3 (by decide)).trans (by simp [Y0])
    · exact (h01.1 4 (by decide)).trans (by simp [Y0])
    · exact (h12.1 4 (by decide)).trans (by simp [Y0])
    · exact (h20.1 4 (by decide)).trans (by simp [Y0])
    · exact (h34.1 4 (by decide)).trans (by simp [Y0])
    · simp [Y0, hd4, hY33]
  · rintro ⟨α, rfl⟩
    refine ⟨?_, ?_⟩
    · intro X hX
      rcases hX with ⟨hblk, _, _⟩
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Y0, Matrix.mul_apply, Fin.sum_univ_five,
          hblk 0 3 (by decide), hblk 0 4 (by decide),
          hblk 1 3 (by decide), hblk 1 4 (by decide),
          hblk 2 3 (by decide), hblk 2 4 (by decide),
          hblk 3 0 (by decide), hblk 3 1 (by decide), hblk 3 2 (by decide),
          hblk 4 0 (by decide), hblk 4 1 (by decide), hblk 4 2 (by decide)] <;>
        ring
    · rw [Matrix.trace_smul, trace_Y0, smul_zero]

/-- Parameterized charge generator `Q(α) = T₃ + α • Y₀` on the fundamental `5` (`K⁵`), keeping the
hypercharge / commutant scale `α : K` completely free. -/
def Q5 [Invertible (2 : K)] (α : K) : Matrix (Fin 5) (Fin 5) K := T3 K + α • Y0 K

/-- Weight `q_i(α) = (Q5 α)_{ii}` on the `5` representation. -/
def qWeight5 [Invertible (2 : K)] (α : K) (i : Fin 5) : K := Q5 α i i

/-- Third-isospin weight `(T₃)_{ii}` on the `5` representation. -/
def t3Weight5 (K : Type*) [CommRing K] [Invertible (2 : K)] (i : Fin 5) : K := T3 K i i

/-- Quadratic trace `Tr_5(T₃²) = ⅟2` on the fundamental `5`, over any commutative ring in which
`2` is invertible. -/
theorem tr5_T3_sq_invOf [Invertible (2 : K)] : (T3 K * T3 K).trace = ⅟(2 : K) := by
  have e2 : ⅟(2 : K) * 2 = 1 := invOf_mul_self _
  simp [T3, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_five]
  linear_combination (⅟(2 : K)) * e2

/-- Quadratic trace `Tr_5(Y₀²) = 30` on the fundamental `5`. -/
theorem tr5_Y0_sq : (Y0 K * Y0 K).trace = 30 := by
  simp [Y0, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_five]
  norm_num

/-- Orthogonality `Tr_5(T₃ · Y₀) = 0` on the fundamental `5`. -/
theorem tr5_T3_Y0 [Invertible (2 : K)] : (T3 K * Y0 K).trace = 0 := by
  simp [T3, Y0, Matrix.trace, Matrix.diag, Fin.sum_univ_five]

/-- Parameterized quadratic trace `Tr_5(Q(α)²) = ⅟2 + 30 α²` on `5` (and identically on `5̄`), over
any commutative ring in which `2` is invertible. -/
theorem tr5_Q_sq_invOf [Invertible (2 : K)] (α : K) :
    (Q5 α * Q5 α).trace = ⅟(2 : K) + 30 * α ^ 2 := by
  have e2 : ⅟(2 : K) * 2 = 1 := invOf_mul_self _
  simp [Q5, T3, Y0, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_five]
  linear_combination (⅟(2 : K)) * e2

/-- Quadratic trace `Tr_{10}(X²)` of a diagonal weight `w : Fin 5 → K` on the exterior square
`10 = Λ²(K⁵)` (sum of `(w i + w j)²` over the 10 basis wedges `e_i ∧ e_j`, `i < j`). -/
def tr10DiagSq (w : Fin 5 → K) : K :=
  ∑ p ∈ Finset.univ.filter (fun p : Fin 5 × Fin 5 => p.1 < p.2), (w p.1 + w p.2) ^ 2

/-- Quadratic trace `Tr_{5̄}(X²)` of a diagonal weight `w : Fin 5 → K` on the dual `5̄`
(sum of `(-w i)²` over `i : Fin 5`). -/
def tr5barDiagSq (w : Fin 5 → K) : K :=
  ∑ i : Fin 5, (-w i) ^ 2

/-- Total quadratic trace on the 15-dimensional chiral representation `5̄ ⊕ 10`. -/
def tr5bar10DiagSq (w : Fin 5 → K) : K :=
  tr5barDiagSq w + tr10DiagSq w

/-- Explicit expansion of `tr10DiagSq w` over the `10` strict pairs `i < j` in `Fin 5`, yielding
the universal exterior-square quadratic identity
`∑_{i < j} (w_i + w_j)² = 3 * (∑_i w_i²) + (∑_i w_i)²` (for `n = 5`, Dynkin factor `n - 2 = 3`). -/
theorem tr10DiagSq_eq_three_sum_sq_add_sq_sum (w : Fin 5 → K) :
    tr10DiagSq w = 3 * (∑ i : Fin 5, (w i) ^ 2) + (∑ i : Fin 5, w i) ^ 2 := by
  unfold tr10DiagSq
  rw [Finset.sum_filter, Fintype.sum_prod_type]
  simp [Fin.sum_univ_five]
  ring

/-- Dual `5̄` quadratic trace equals `∑_i w_i²`. -/
theorem tr5barDiagSq_eq_sum_sq (w : Fin 5 → K) :
    tr5barDiagSq w = ∑ i : Fin 5, (w i) ^ 2 := by
  unfold tr5barDiagSq
  simp

/-- For any traceless diagonal generator (`∑_i w_i = 0`), the `10 = Λ²(5)` quadratic trace is
identically `3` times the fundamental `5` quadratic trace (`I(10) = 3 I(5)`), and the `5̄ ⊕ 10`
quadratic trace is identically `4` times the fundamental `5` quadratic trace. -/
theorem tr10_and_tr5bar10_of_traceless (w : Fin 5 → K) (htr : (∑ i : Fin 5, w i) = 0) :
    tr10DiagSq w = 3 * (∑ i : Fin 5, (w i) ^ 2) ∧
    tr5bar10DiagSq w = 4 * (∑ i : Fin 5, (w i) ^ 2) := by
  refine ⟨?_, ?_⟩
  · rw [tr10DiagSq_eq_three_sum_sq_add_sq_sum, htr]
    ring
  · unfold tr5bar10DiagSq
    rw [tr5barDiagSq_eq_sum_sq, tr10DiagSq_eq_three_sum_sq_add_sq_sum, htr]
    ring

/-- On `10 = Λ²(5)`, `Tr_{10}(T₃²) = 3 · ⅟2`, over any commutative ring in which `2` is
invertible. -/
theorem tr10_T3_sq_invOf [Invertible (2 : K)] : tr10DiagSq (t3Weight5 K) = 3 * ⅟(2 : K) := by
  have e2 : ⅟(2 : K) * 2 = 1 := invOf_mul_self _
  have htr : (∑ i : Fin 5, t3Weight5 K i) = 0 := by
    simp [t3Weight5, T3, Fin.sum_univ_five]
  rw [(tr10_and_tr5bar10_of_traceless (t3Weight5 K) htr).1]
  simp [t3Weight5, T3, Fin.sum_univ_five]
  linear_combination (3 * ⅟(2 : K)) * e2

/-- On `5̄ ⊕ 10`, `Tr_{5̄ ⊕ 10}(T₃²) = 2`. -/
theorem tr5bar10_T3_sq [Invertible (2 : K)] : tr5bar10DiagSq (t3Weight5 K) = 2 := by
  have e2 : ⅟(2 : K) * 2 = 1 := invOf_mul_self _
  have htr : (∑ i : Fin 5, t3Weight5 K i) = 0 := by
    simp [t3Weight5, T3, Fin.sum_univ_five]
  rw [(tr10_and_tr5bar10_of_traceless (t3Weight5 K) htr).2]
  simp [t3Weight5, T3, Fin.sum_univ_five]
  linear_combination (2 * (2 * ⅟(2 : K) + 1)) * e2

/-- `qWeight5 α` is traceless (`∑_i q_i(α) = 0`) for every `α : K`. -/
theorem sum_qWeight5 [Invertible (2 : K)] (α : K) : (∑ i : Fin 5, qWeight5 α i) = 0 := by
  change (Q5 α).trace = 0
  rw [Q5, Matrix.trace_add, Matrix.trace_smul, trace_Y0, smul_zero, add_zero]
  simp [T3, Matrix.trace, Matrix.diag, Fin.sum_univ_five]

/-- On `10 = Λ²(5)`, `Tr_{10}(Q(α)²) = 3 · ⅟2 + 90 α²`, over any commutative ring in which `2`
is invertible. -/
theorem tr10_Q_sq_invOf [Invertible (2 : K)] (α : K) :
    tr10DiagSq (qWeight5 α) = 3 * ⅟(2 : K) + 90 * α ^ 2 := by
  have e2 : ⅟(2 : K) * 2 = 1 := invOf_mul_self _
  rw [(tr10_and_tr5bar10_of_traceless (qWeight5 α) (sum_qWeight5 α)).1]
  simp [qWeight5, Q5, T3, Y0, Fin.sum_univ_five]
  linear_combination (3 * ⅟(2 : K)) * e2

/-- On `5̄ ⊕ 10`, `Tr_{5̄ ⊕ 10}(Q(α)²) = 2 * (1 + 60 α²)`. -/
theorem tr5bar10_Q_sq [Invertible (2 : K)] (α : K) :
    tr5bar10DiagSq (qWeight5 α) = 2 * (1 + 60 * α ^ 2) := by
  have e2 : ⅟(2 : K) * 2 = 1 := invOf_mul_self _
  rw [(tr10_and_tr5bar10_of_traceless (qWeight5 α) (sum_qWeight5 α)).2]
  simp [qWeight5, Q5, T3, Y0, Fin.sum_univ_five]
  linear_combination (2 * (2 * ⅟(2 : K) + 1)) * e2

end ParameterizedCommutantTraceRatio

/-! ### Field forms

The trace values below carry the fraction `1/2`, and the trace ratio is a quotient, so they are
stated over a field of characteristic zero. Each is the specialisation of a ring-level statement
above (`2` is invertible in such a field). -/

section FieldForms

variable {K : Type*} [Field K]

/-- Quadratic trace `Tr_5(T₃²) = 1 / 2` on the fundamental `5`. -/
theorem tr5_T3_sq [CharZero K] : (T3 K * T3 K).trace = (1 : K) / 2 := by
  rw [tr5_T3_sq_invOf, invOf_eq_inv, one_div]

/-- Parameterized quadratic trace `Tr_5(Q(α)²) = 1 / 2 + 30 α²` on `5` (and identically on `5̄`). -/
theorem tr5_Q_sq [CharZero K] (α : K) : (Q5 α * Q5 α).trace = (1 : K) / 2 + 30 * α ^ 2 := by
  rw [tr5_Q_sq_invOf, invOf_eq_inv, one_div]

/-- On `10 = Λ²(5)`, `Tr_{10}(T₃²) = 3 / 2`. -/
theorem tr10_T3_sq [CharZero K] : tr10DiagSq (t3Weight5 K) = (3 : K) / 2 := by
  rw [tr10_T3_sq_invOf, invOf_eq_inv, div_eq_mul_inv]

/-- On `10 = Λ²(5)`, `Tr_{10}(Q(α)²) = 3 / 2 + 90 α²`. -/
theorem tr10_Q_sq [CharZero K] (α : K) :
    tr10DiagSq (qWeight5 α) = (3 : K) / 2 + 90 * α ^ 2 := by
  rw [tr10_Q_sq_invOf, invOf_eq_inv, div_eq_mul_inv]

/-- **Parameterized `5̄ ⊕ 10` Trace Ratio (`qou-txc1` Part (b), `2026-11-22` Rescope):**
With the `𝔰𝔩₃ ⊕ 𝔰𝔩₂` commutant scale `α : K` left completely free (`Q(α) = T₃ + α • Y₀`),
`Tr_{5̄ ⊕ 10}(T₃²) / Tr_{5̄ ⊕ 10}(Q(α)²) = 1 / (1 + 60 α²)`. -/
theorem traceRatio_5bar_oplus_10_param [CharZero K] (α : K) (hden : 1 + 60 * α ^ 2 ≠ 0) :
    tr5bar10DiagSq (t3Weight5 K) / tr5bar10DiagSq (qWeight5 α) =
      1 / (1 + 60 * α ^ 2) := by
  have h2 : (2 : K) ≠ 0 := two_ne_zero
  have e2 := mul_inv_cancel₀ h2
  have ed := mul_inv_cancel₀ hden
  rw [tr5bar10_T3_sq, tr5bar10_Q_sq]
  simp only [div_eq_mul_inv, one_mul, mul_inv]
  generalize (1 + 60 * α ^ 2)⁻¹ = D at *
  linear_combination D * e2

/-- **Normalization Equivalence (`3 / 8 ↔ α² = 1 / 36`):**
The parameterized `5̄ ⊕ 10` trace ratio equals `3 / 8` if and only if `α² = 1 / 36`
(`α = 1 / 6` or `α = -1 / 6`, i.e., unit charge `±1` on the colour-singlet `e^c` wedge `(3, 4)`). -/
theorem traceRatio_5bar_oplus_10_eq_three_eighths_iff [CharZero K] (α : K)
    (hden : 1 + 60 * α ^ 2 ≠ 0) :
    tr5bar10DiagSq (t3Weight5 K) / tr5bar10DiagSq (qWeight5 α) = (3 : K) / 8 ↔
      α ^ 2 = (1 : K) / 36 := by
  rw [traceRatio_5bar_oplus_10_param α hden]
  have h8 : (8 : K) ≠ 0 := by norm_num
  have h180 : (180 : K) ≠ 0 := by norm_num
  rw [div_eq_div_iff hden h8]
  constructor
  · intro h
    have h1 : 180 * α ^ 2 = 5 := by
      calc 180 * α ^ 2 = 3 * (1 + 60 * α ^ 2) - 3 := by ring
        _ = 1 * 8 - 3 := by rw [← h]
        _ = 5 := by norm_num
    calc α ^ 2 = (180 * α ^ 2) / 180 := by
          rw [div_eq_mul_inv]; linear_combination -α ^ 2 * mul_inv_cancel₀ h180
      _ = 5 / 180 := by rw [h1]
      _ = (1 : K) / 36 := by norm_num
  · intro h
    rw [h]
    norm_num

end FieldForms

/-! ## Section 3: part (c) is the flavour `W` construction (carrier retired 2026-11-27)

The former carrier `BringKummerSU5EmbeddingHypothesis` was satisfiable by `α = 1/6` (any field of
characteristic zero), so it recorded no open content.  Retired on Carl's card of 2026-11-27
("Retire carrier, link to flavour W").  What part (c) actually asks is that the substrate supply
the 3-dimensional, non-self-dual `W` with `Λ³W ≅ 1` beside `V` (bean `qou-j3w6`); once `W` exists,
`α² = 1/36` follows from the neutral-lepton condition
(`AnomalyFreeHypercharge.neutral_lepton_iff_three_eighths`). -/

end QOU.StandardModel.Su3Su2U1Z6GroupAndCommutant

