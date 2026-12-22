import CompactQuantumMetrics.OqSU2PeterWeylStar
import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# The Peter–Weyl basis of `L²(O_q(SU(2)))`

For real `q ≠ 0, 1, −1` the Haar form `⟨x, y⟩ = h(x* y)` is an inner product on `O_q(SU(2))`
(`OqSU2PeterWeylStar`). A Hilbert space completion of it is a real Hilbert space `H` with a linear
isometry `ι : O_q(SU(2)) → H` of dense range. The matrix coefficients `D^n_ij`, each divided by its length,
form a Hilbert basis of every such `H` (`peterWeylHilbertBasis`).

The base field is `ℝ`. The complex `L²` space is the complexification.

-- Ref: [woronowicz1987] Thm. 5.7
-- Ref: [klimyk-schmudgen1997] Ch. 11
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate.OqSU2.SpinCorep

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

/-- A real `q` with `|q| ≠ 0, 1`. -/
structure GenericReal where
  /-- the parameter -/
  q : ℝˣ
  /-- it is not a root of unity -/
  generic : ∀ n : ℕ, 0 < n → IsUnit ((q : ℝ) ^ n - 1)

/-- Every real `q > 1` is generic. -/
noncomputable def GenericReal.ofOneLt (q : ℝ) (hq : 1 < q) : GenericReal where
  q := Units.mk0 q (by linarith)
  generic n hn := (sub_pos.2 (one_lt_pow₀ hq (by omega))).ne'.isUnit

variable (Q : GenericReal)

/-- `O_q(SU(2))` over `ℝ`, with the Haar form as inner product. -/
def HaarPre : Type := OqSU2 ℝ Q.q

noncomputable instance : AddCommGroup (HaarPre Q) := inferInstanceAs (AddCommGroup (OqSU2 ℝ Q.q))
noncomputable instance : Module ℝ (HaarPre Q) := inferInstanceAs (Module ℝ (OqSU2 ℝ Q.q))

/-- The Haar form `⟨x, y⟩ = h(x* y)`. -/
noncomputable def haarForm (x y : OqSU2 ℝ Q.q) : ℝ := haarState Q.q (compactStar Q.q x * y)

/-- The Haar form is an inner product. -/
noncomputable def haarCore : InnerProductSpace.Core ℝ (HaarPre Q) where
  inner x y := haarForm Q x y
  conj_inner_symm x y := haarState_star_mul_comm Q.q Q.generic y x
  re_inner_nonneg x := by
    show 0 ≤ haarForm Q x x
    by_cases hx : x = (0 : OqSU2 ℝ Q.q)
    · subst hx
      rw [haarForm, mul_zero, map_zero]
    · exact (haarState_star_mul_self_pos Q.q Q.generic hx).le
  add_left x y z := by
    show haarForm Q (HAdd.hAdd (α := OqSU2 ℝ Q.q) (β := OqSU2 ℝ Q.q) x y) z =
      haarForm Q x z + haarForm Q y z
    rw [haarForm, map_add, add_mul, map_add, haarForm, haarForm]
  smul_left x y r := by
    show haarForm Q (HSMul.hSMul (β := OqSU2 ℝ Q.q) r x) y = r * haarForm Q x y
    rw [haarForm, map_smul, smul_mul_assoc, map_smul, smul_eq_mul, haarForm]
  definite x h := by
    by_contra hx
    exact (haarState_star_mul_self_pos Q.q Q.generic (x := (x : OqSU2 ℝ Q.q)) hx).ne' h

noncomputable instance : NormedAddCommGroup (HaarPre Q) := (haarCore Q).toNormedAddCommGroup
noncomputable instance : InnerProductSpace ℝ (HaarPre Q) := InnerProductSpace.ofCore (haarCore Q)

theorem inner_eq (x y : HaarPre Q) :
    inner ℝ x y = haarForm Q x y := rfl

/-- `D^n_ij` divided by its length. -/
noncomputable def unitCoeff (I : SpinIdx) : HaarPre Q :=
  (Real.sqrt (sqLength Q.q I))⁻¹ • (spinBasis Q.q Q.generic I : HaarPre Q)

theorem orthonormal_unitCoeff : Orthonormal ℝ (unitCoeff Q) := by
  rw [orthonormal_iff_ite]
  intro I J
  have h := haarState_star_spinBasis Q.q Q.generic I J
  rw [unitCoeff, unitCoeff, real_inner_smul_left, real_inner_smul_right, inner_eq]
  refine (congrArg (fun t => _ * (_ * t)) h).trans ?_
  by_cases hIJ : I = J
  · subst hIJ
    have hp := sqLength_pos Q.q Q.generic I
    have hs := Real.mul_self_sqrt hp.le
    have hn := (Real.sqrt_pos.2 hp).ne'
    simp only [if_true]
    field_simp
    rw [sq, hs]
  · simp only [if_neg hIJ, mul_zero]

theorem span_unitCoeff : Submodule.span ℝ (Set.range (unitCoeff Q)) = ⊤ := by
  rw [eq_top_iff]
  have h : Submodule.span ℝ (Set.range (spinBasis Q.q Q.generic : SpinIdx → HaarPre Q)) = ⊤ :=
    (spinBasis Q.q Q.generic).span_eq
  rw [← h, Submodule.span_le]
  rintro _ ⟨I, rfl⟩
  have hn := (Real.sqrt_pos.2 (sqLength_pos Q.q Q.generic I)).ne'
  have := Submodule.smul_mem _ (Real.sqrt (sqLength Q.q I))
    (Submodule.subset_span (R := ℝ) (Set.mem_range_self (f := unitCoeff Q) I))
  rwa [unitCoeff, smul_smul, mul_inv_cancel₀ hn, one_smul] at this

section Completion

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
  (ι : HaarPre Q →ₗᵢ[ℝ] H) (hι : DenseRange ι)

/-- **Peter–Weyl for `L²(O_q(SU(2)))`**: in a Hilbert space completion of `O_q(SU(2))` for the Haar form,
the matrix coefficients, divided by their lengths, form a Hilbert basis. -/
noncomputable def peterWeylHilbertBasis : HilbertBasis SpinIdx ℝ H :=
  HilbertBasis.mk ((orthonormal_unitCoeff Q).comp_linearIsometry ι) (by
    have h : Submodule.span ℝ (Set.range (ι ∘ unitCoeff Q)) = LinearMap.range ι.toLinearMap := by
      rw [LinearMap.range_eq_map, ← span_unitCoeff Q, Submodule.map_span, ← Set.range_comp]
      rfl
    rw [h]
    intro x _
    exact hι x)

theorem peterWeylHilbertBasis_apply (I : SpinIdx) :
    peterWeylHilbertBasis Q ι hι I = ι (unitCoeff Q I) := by
  rw [peterWeylHilbertBasis, HilbertBasis.coe_mk]
  rfl

end Completion

/-! ## The unitary corepresentations -/

/-- `√m_i`, the inverse length of the `i`-th basis vector of `V_n`. -/
noncomputable def len (n i : ℕ) : ℝ := Real.sqrt (norm Q.q n i)

theorem len_pos {n i : ℕ} (hi : i ≤ n) : 0 < len Q n i := Real.sqrt_pos.2 (norm_pos Q.q hi)

theorem len_sq {n i : ℕ} (hi : i ≤ n) : len Q n i * len Q n i = norm Q.q n i :=
  Real.mul_self_sqrt (norm_pos Q.q hi).le

/-- The matrix coefficients `U^n_ij = √(m_i / m_j) D^n_ij` in an orthonormal basis of `V_n`. -/
noncomputable def unitaryCoeff (n i j : ℕ) : OqSU2 ℝ Q.q :=
  (len Q n i * (len Q n j)⁻¹) • spinCoeff Q.q n i j

/-- `q^{2(n−i)} / (1 + q² + ⋯ + q^{2n}) = q^{n−2i} / [n+1]_q`. -/
noncomputable def rowWeight (n i : ℕ) : ℝ := (Q.q : ℝ) ^ (2 * (n - i)) * (qSqNum Q.q n)⁻¹

theorem rowWeight_pos (n i : ℕ) : 0 < rowWeight Q n i := by
  refine mul_pos ?_ (inv_pos.2 (Finset.sum_pos (fun k _ => ?_) ⟨0, Finset.mem_range.2 n.succ_pos⟩))
  · rw [pow_mul, sq]; exact pow_pos (sq_unit_pos Q.q) _
  · rw [pow_mul, sq]; exact pow_pos (sq_unit_pos Q.q) _

theorem unitaryCoeff_isCorep (n : ℕ) :
    IsCorep Q.q (fun i j : Fin (n + 1) => unitaryCoeff Q n i j) where
  coprod_eq i j := by
    rw [unitaryCoeff, map_smul, (isCorep Q.q Q.generic n).coprod_eq i j, Finset.smul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    have hk := (len_pos Q (Nat.lt_succ_iff.1 k.2)).ne'
    rw [unitaryCoeff, unitaryCoeff, TensorProduct.smul_tmul_smul]
    congr 1
    field_simp
  counit_eq i j := by
    rw [unitaryCoeff, map_smul, counit_spinCoeff Q.q Q.generic]
    by_cases h : i = j
    · subst h
      rw [if_pos rfl, smul_eq_mul, mul_one,
        mul_inv_cancel₀ (len_pos Q (Nat.lt_succ_iff.1 i.2)).ne']
    · rw [if_neg h, smul_zero]

/-- `U^n` is unitary: `(U^n_ij)* = S(U^n_ji)`. -/
theorem compactStar_unitaryCoeff {n i j : ℕ} (hi : i ≤ n) (hj : j ≤ n) :
    compactStar Q.q (unitaryCoeff Q n i j) = antipode Q.q (unitaryCoeff Q n j i) := by
  rw [unitaryCoeff, unitaryCoeff, map_smul, map_smul, compactStar_spinCoeff Q.q Q.generic hj, smul_smul,
    Ring.inverse_eq_inv', ← len_sq Q hi, ← len_sq Q hj]
  have h1 := (len_pos Q hi).ne'
  have h2 := (len_pos Q hj).ne'
  congr 1
  field_simp

/-- `h((U^n_lb)* U^m_ak)` is `0` unless `m = n`, `a = l`, `k = b`, and then it is `rowWeight Q n l`. -/
theorem haarState_star_unitaryCoeff {m n : ℕ} (a k : Fin (m + 1)) (l b : Fin (n + 1)) :
    haarState Q.q (compactStar Q.q (unitaryCoeff Q n l b) * unitaryCoeff Q m a k) =
      if m = n ∧ (a : ℕ) = l ∧ (k : ℕ) = b then rowWeight Q n l else 0 := by
  rw [unitaryCoeff, unitaryCoeff, map_smul, smul_mul_smul_comm, map_smul, smul_eq_mul,
    haarState_star_spinCoeff Q.q Q.generic]
  split_ifs with h
  · obtain ⟨rfl, h1, h2⟩ := h
    have hl := Nat.lt_succ_iff.1 l.2
    have hb := Nat.lt_succ_iff.1 b.2
    rw [h1, h2, Ring.inverse_eq_inv', ← len_sq Q hl, ← len_sq Q hb, rowWeight]
    have h3 := (len_pos Q hl).ne'
    have h4 := (len_pos Q hb).ne'
    field_simp
  · rw [mul_zero]

theorem unitCoeff_eq (I : SpinIdx) :
    unitCoeff Q I = ((Real.sqrt (rowWeight Q I.1 I.2.1))⁻¹ • unitaryCoeff Q I.1 I.2.1 I.2.2 :
      OqSU2 ℝ Q.q) := by
  obtain ⟨n, i, j⟩ := I
  have hi := Nat.lt_succ_iff.1 i.2
  have hj := Nat.lt_succ_iff.1 j.2
  have h1 := len_pos Q hi
  have h2 := len_pos Q hj
  have e : sqLength Q.q ⟨n, i, j⟩ = (len Q n j * (len Q n i)⁻¹) ^ 2 * rowWeight Q n i := by
    rw [sqLength, rowWeight, Ring.inverse_eq_inv']
    simp only
    rw [← len_sq Q hi, ← len_sq Q hj]
    field_simp
  show (Real.sqrt (sqLength Q.q ⟨n, i, j⟩))⁻¹ • (spinBasis Q.q Q.generic ⟨n, i, j⟩ : OqSU2 ℝ Q.q) = _
  rw [spinBasis_apply, unitaryCoeff, smul_smul, e, Real.sqrt_mul (sq_nonneg _),
    Real.sqrt_sq (mul_pos h2 (inv_pos.2 h1)).le]
  congr 1
  have h3 := (Real.sqrt_pos.2 (rowWeight_pos Q n i)).ne'
  field_simp

/-- **The quantum Peter–Weyl theorem for `SU_q(2)`.** For real `q ≠ 0, ±1` and every `n` the matrix `U^n`
of size `n + 1` is a unitary corepresentation of `O_q(SU(2))`, and

* the coefficients `U^n_ij` are orthogonal for `⟨x, y⟩ = h(x* y)`, of squared length
  `q^{n−2i} / [n+1]_q`, which depends on the row `i` alone;
* together they are a basis of `O_q(SU(2))`;
* divided by their lengths they are a Hilbert basis of every Hilbert space completion. -/
theorem quantum_peter_weyl :
    (∀ n, IsCorep Q.q (fun i j : Fin (n + 1) => unitaryCoeff Q n i j) ∧
      ∀ i j : Fin (n + 1),
        compactStar Q.q (unitaryCoeff Q n i j) = antipode Q.q (unitaryCoeff Q n j i)) ∧
    (∀ (m n : ℕ) (a k : Fin (m + 1)) (l b : Fin (n + 1)),
      haarState Q.q (compactStar Q.q (unitaryCoeff Q n l b) * unitaryCoeff Q m a k) =
        if m = n ∧ (a : ℕ) = l ∧ (k : ℕ) = b then rowWeight Q n l else 0) ∧
    (∃ B : Module.Basis SpinIdx ℝ (OqSU2 ℝ Q.q),
      ∀ I, B I = unitaryCoeff Q I.1 I.2.1 I.2.2) ∧
    (∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]
      (ι : HaarPre Q →ₗᵢ[ℝ] H), DenseRange ι → ∃ B : HilbertBasis SpinIdx ℝ H,
        ∀ I, B I = ι ((Real.sqrt (rowWeight Q I.1 I.2.1))⁻¹ • unitaryCoeff Q I.1 I.2.1 I.2.2 :
          OqSU2 ℝ Q.q)) := by
  refine ⟨fun n => ⟨unitaryCoeff_isCorep Q n, fun i j => compactStar_unitaryCoeff Q
      (Nat.lt_succ_iff.1 i.2) (Nat.lt_succ_iff.1 j.2)⟩,
    fun m n => haarState_star_unitaryCoeff Q, ?_, ?_⟩
  · have hu : ∀ I : SpinIdx, len Q I.1 I.2.1 * (len Q I.1 I.2.2)⁻¹ ≠ 0 := fun I =>
      (mul_pos (len_pos Q (Nat.lt_succ_iff.1 I.2.1.2))
        (inv_pos.2 (len_pos Q (Nat.lt_succ_iff.1 I.2.2.2)))).ne'
    refine ⟨(spinBasis Q.q Q.generic).unitsSMul fun I => Units.mk0 _ (hu I), fun I => ?_⟩
    rw [Module.Basis.unitsSMul_apply, spinBasis_apply]
    rfl
  · intro H _ _ _ ι hι
    exact ⟨peterWeylHilbertBasis Q ι hι, fun I => by
      rw [peterWeylHilbertBasis_apply, unitCoeff_eq]⟩

end QOU.AlgebraicSubstrate.OqSU2.SpinCorep
