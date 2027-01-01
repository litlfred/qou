import HeckeTemperleyLieb.GroundRing
import QOU.MassTheory.EmSpectralCompleteness
import BraidKnotOctonion.TorusKnotGenusFourUnique
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.RingTheory.Localization.FractionRing

/-!
# `prop:em-coupling-projection` — the statement, bundled

The proposition defines `α_EM` by the quotient `q⁻¹ / ([9]_q [10]_q)` and claims
four things about its ingredients. This file proves each of them, division-free
wherever the claim lives in a ring:

1. **Numerator.** In `End(A ⊗ A)`, with `e₋` idempotent, `e₊ e₋ = 0`, and the
   braiding `c = q^{1/2} e₊ − q^{-1/2} e₋`, one has `c² e₋ = q⁻¹ e₋`
   (`singlet_double_crossing`); in the rank-2 model of
   `em_spectral_completeness` the trace of `c² e₋` is `q⁻¹`
   (`singlet_trace`).
2. **Denominator indices.** `c(T_{2,9}) = 9`, `c(T_{3,5}) = 10`, both via
   `TorusKnot.crossingNumber` and via the formula
   `min (m(p−1)) (p(m−1))`; `[9]_q [10]_q` specialises to `90` at `q = 1`.
3. **The cleared relation determines the coupling.** `[9]_q [10]_q` is nonzero
   and not a unit of `ℤ[q, q⁻¹]`; the relation `[9]_q [10]_q α = q⁻¹` has
   exactly one solution `α` in the fraction field; it is carried along any ring
   map, and fixes `α` uniquely in any target where `[9][10]` is invertible.
4. **Not a unit of `R = ℤ[q^{±1/2}, (q − q⁻¹)⁻¹]`.** `R` is modelled as the
   localisation of `ℤ[s, s⁻¹]` (`s = q^{1/2}`) away from `q − q⁻¹`; a ring map
   `R → ℤ/37` with `s ↦ 2` sends `[9]_q` to `0` (`q ↦ 4` has order 18), so
   `[9]_q [10]_q` is not a unit of `R` (`qInt9_mul_qInt10_not_isUnit_R`).

LaTeX label: `prop:em-coupling-projection`
-/

namespace QOU.Archimedean.EmCouplingProjectionStatement

open LaurentPolynomial QOU.Archimedean

/-! ## 1. The numerator: a double crossing acts on the singlet by `q⁻¹` -/

/-- **Singlet scalar.** In any `k`-algebra `E`, if `e₋² = e₋` and `e₊ e₋ = 0`,
    then `c = s e₊ − s⁻¹ e₋` satisfies `c² e₋ = s⁻² e₋`. With `s = q^{1/2}`
    this is `c_{A,A}² e₋ = q⁻¹ e₋`. -/
theorem singlet_double_crossing {k E : Type*} [CommRing k] [Ring E] [Algebra k E]
    (ep em : E) (hpm : ep * em = 0) (hmm : em * em = em) (s : kˣ) :
    ((s : k) • ep - ((s⁻¹ : kˣ) : k) • em) * ((s : k) • ep - ((s⁻¹ : kˣ) : k) • em) * em
      = (((s * s)⁻¹ : kˣ) : k) • em := by
  have h1 : ((s : k) • ep - ((s⁻¹ : kˣ) : k) • em) * em = -(((s⁻¹ : kˣ) : k) • em) := by
    rw [sub_mul, smul_mul_assoc, smul_mul_assoc, hpm, hmm, smul_zero, zero_sub]
  rw [mul_assoc, h1, mul_neg, mul_smul_comm, h1, smul_neg, neg_neg, smul_smul, mul_inv,
    Units.val_mul]

/-- **Singlet trace.** In the rank-2 model of `End(A ⊗ A)` used by
    `em_spectral_completeness` (braiding `diagonal ![λ₊, λ₋]`, singlet
    idempotent `diagonal ![0, 1]`, of rank one), `c² e₋ = q⁻¹ e₋` and
    `tr(c² e₋) = q⁻¹`. -/
theorem singlet_trace (S : SpectralRing) :
    (Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus] *
        Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus] * Matrix.diagonal ![0, 1]
      = (((S.q⁻¹ : S.Rˣ) : S.R)) • (Matrix.diagonal ![0, 1] : Matrix (Fin 2) (Fin 2) S.R)) ∧
    Matrix.trace (Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus] *
        Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus] * Matrix.diagonal ![0, 1])
      = ((S.q⁻¹ : S.Rˣ) : S.R) := by
  have hqh : S.qHalf * S.qHalf = S.q :=
    Units.ext (by rw [Units.val_mul]; exact S.qHalf_sq)
  have hm : S.lambdaMinus * S.lambdaMinus = ((S.q⁻¹ : S.Rˣ) : S.R) := by
    rw [SpectralRing.lambdaMinus, neg_mul_neg, ← Units.val_mul, ← mul_inv, hqh]
  have hM : Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus] *
        Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus] * Matrix.diagonal ![0, 1]
      = (((S.q⁻¹ : S.Rˣ) : S.R)) • (Matrix.diagonal ![0, 1] : Matrix (Fin 2) (Fin 2) S.R) := by
    rw [Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_smul]
    congr 1
    funext i
    fin_cases i <;> simp [hm]
  refine ⟨hM, ?_⟩
  rw [hM, Matrix.trace_smul, Matrix.trace_diagonal]
  simp

/-! ## 2. The denominator indices -/

/-- `T_{2,9}` as a `TorusKnot`. -/
def T29 : TorusKnot := ⟨2, 9, le_refl _, by decide, by decide⟩

/-- `T_{3,5}` as a `TorusKnot`. -/
def T35 : TorusKnot := ⟨3, 5, by decide, by decide, by decide⟩

/-- The crossing numbers of the two torus knots of genus `4`: `9` and `10`, both from
    `TorusKnot.crossingNumber` and from `c(T_{m,p}) = min (m(p−1)) (p(m−1))`. -/
theorem force_carrier_crossing_numbers :
    T29.crossingNumber = 9 ∧ T35.crossingNumber = 10 ∧
    min (2 * (9 - 1)) (9 * (2 - 1)) = 9 ∧ min (3 * (5 - 1)) (5 * (3 - 1)) = 10 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Evaluation `ℤ[q, q⁻¹] → ℤ` at `q = 1`. -/
noncomputable def evalOne : R_q →+* ℤ := eval₂ (RingHom.id ℤ) 1

lemma evalOne_T (n : ℤ) : evalOne (T n) = 1 := by
  simp [evalOne]

/-- At `q = 1`, `[9]_q [10]_q` specialises to the classical count `9 · 10 = 90`. -/
theorem evalOne_qInt9_mul_qInt10 : evalOne (qInt 9 * qInt 10) = 90 := by
  simp only [map_mul, qInt]
  simp [Finset.sum_range_succ, evalOne_T]

/-! ## 3. The cleared relation over `ℤ[q, q⁻¹]` and its fraction field -/

theorem qInt9_mul_qInt10_ne_zero : (qInt 9 * qInt 10 : R_q) ≠ 0 := by
  intro h
  have := evalOne_qInt9_mul_qInt10
  rw [h, map_zero] at this
  exact absurd this (by decide)

theorem qInt9_mul_qInt10_not_isUnit : ¬ IsUnit (qInt 9 * qInt 10 : R_q) := by
  intro h
  have h' := h.map evalOne
  rw [evalOne_qInt9_mul_qInt10, Int.isUnit_iff] at h'
  omega

/-- **Existence and uniqueness in `Frac(R_q)`.** The cleared relation
    `[9]_q [10]_q α = q⁻¹` has exactly one solution in the fraction field. -/
theorem existsUnique_coupling_frac :
    ∃! α : FractionRing R_q,
      algebraMap R_q (FractionRing R_q) (qInt 9) *
        algebraMap R_q (FractionRing R_q) (qInt 10) * α
        = algebraMap R_q (FractionRing R_q) q_inv := by
  have hu : IsUnit (algebraMap R_q (FractionRing R_q) (qInt 9 * qInt 10)) :=
    IsLocalization.map_units (FractionRing R_q)
      (⟨_, mem_nonZeroDivisors_of_ne_zero qInt9_mul_qInt10_ne_zero⟩ : nonZeroDivisors R_q)
  rw [map_mul] at hu
  obtain ⟨u, hu⟩ := hu
  refine ⟨((u⁻¹ : (FractionRing R_q)ˣ) : FractionRing R_q) *
      algebraMap R_q (FractionRing R_q) q_inv, ?_, ?_⟩
  · dsimp only
    rw [← hu, ← mul_assoc, Units.mul_inv, one_mul]
  · intro y hy
    rw [← hu] at hy
    rw [← hy, ← mul_assoc, Units.inv_mul, one_mul]

/-- **Compatibility with ring maps.** The cleared relation is carried along any
    ring map `φ : B → k` of `R_q`-algebras' underlying rings; and in any
    commutative ring `k` receiving `ι : R_q → k` with `ι([9][10])` invertible,
    the specialised relation has exactly one solution. -/
theorem cleared_relation_specialises :
    (∀ {B k : Type} [CommRing B] [Algebra R_q B] [CommRing k] (φ : B →+* k) (α : B),
      algebraMap R_q B (qInt 9) * algebraMap R_q B (qInt 10) * α = algebraMap R_q B q_inv →
      φ (algebraMap R_q B (qInt 9)) * φ (algebraMap R_q B (qInt 10)) * φ α
        = φ (algebraMap R_q B q_inv)) ∧
    (∀ {k : Type} [CommRing k] (ι : R_q →+* k), IsUnit (ι (qInt 9 * qInt 10)) →
      ∃! a : k, ι (qInt 9) * ι (qInt 10) * a = ι q_inv) := by
  refine ⟨fun φ α h => by rw [← map_mul, ← map_mul, h], ?_⟩
  intro k _ ι hu
  rw [map_mul] at hu
  obtain ⟨u, hu⟩ := hu
  refine ⟨((u⁻¹ : kˣ) : k) * ι q_inv, ?_, ?_⟩
  · dsimp only
    rw [← hu, ← mul_assoc, Units.mul_inv, one_mul]
  · intro y hy
    rw [← hu] at hy
    rw [← hy, ← mul_assoc, Units.inv_mul, one_mul]

/-! ## 4. `[9]_q [10]_q` is not a unit of `R = ℤ[q^{±1/2}, (q − q⁻¹)⁻¹]` -/

/-- `q = s²` as a unit of `ℤ[s, s⁻¹]`, `s = q^{1/2}`. -/
noncomputable def qAsSq : (LaurentPolynomial ℤ)ˣ :=
  ⟨T 2, T (-2), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

/-- The inclusion `ℤ[q, q⁻¹] → ℤ[q^{1/2}, q^{-1/2}]`, `q ↦ s²`. -/
noncomputable def halfMap : R_q →+* LaurentPolynomial ℤ := eval₂ (Int.castRingHom _) qAsSq

/-- The image of `q − q⁻¹` in `ℤ[q^{±1/2}]`. -/
noncomputable def qDiffHalf : LaurentPolynomial ℤ := halfMap (q - q_inv)

/-- The ground ring `R = ℤ[q^{±1/2}, (q − q⁻¹)⁻¹]` of the proposition. -/
abbrev Rcat := Localization.Away qDiffHalf

/-- The unit `2 ∈ (ℤ/37)ˣ`, image of `s = q^{1/2}`. -/
def two37 : (ZMod 37)ˣ := ⟨2, 19, by decide, by decide⟩

/-- `ℤ[s, s⁻¹] → ℤ/37`, `s ↦ 2`. -/
noncomputable def evalTwo : LaurentPolynomial ℤ →+* ZMod 37 := eval₂ (Int.castRingHom _) two37

lemma evalTwo_halfMap_T (n : ℤ) :
    evalTwo (halfMap (T n)) = (((two37 ^ 2) ^ n : (ZMod 37)ˣ) : ZMod 37) := by
  have hmap : Units.map (evalTwo : LaurentPolynomial ℤ →* ZMod 37) qAsSq = two37 ^ 2 := by
    ext
    simp [qAsSq, evalTwo]
    try rfl
  have h : evalTwo (halfMap (T n)) =
      (((Units.map (evalTwo : LaurentPolynomial ℤ →* ZMod 37) qAsSq) ^ n : (ZMod 37)ˣ) : ZMod 37) := by
    rw [halfMap, eval₂_T, ← map_zpow]
    rfl
  rw [h, hmap]

lemma evalTwo_qDiffHalf : evalTwo qDiffHalf = 13 := by
  simp only [qDiffHalf, q, q_inv, map_sub, evalTwo_halfMap_T]
  decide

lemma evalTwo_halfMap_qInt9 : evalTwo (halfMap (qInt 9)) = 0 := by
  simp only [qInt]
  simp [Finset.sum_range_succ, evalTwo_halfMap_T]
  decide

/-- **`[9]_q [10]_q` is not a unit of `R`.** -/
theorem qInt9_mul_qInt10_not_isUnit_R :
    ¬ IsUnit (algebraMap (LaurentPolynomial ℤ) Rcat (halfMap (qInt 9 * qInt 10))) := by
  have hunit : IsUnit (evalTwo qDiffHalf) := by
    rw [evalTwo_qDiffHalf]
    exact ⟨⟨13, 20, by decide, by decide⟩, rfl⟩
  haveI : Fact (1 < 37) := ⟨by norm_num⟩
  intro h
  have h' := h.map (IsLocalization.Away.lift (S := Rcat) qDiffHalf hunit)
  rw [IsLocalization.Away.lift_eq, map_mul, map_mul, evalTwo_halfMap_qInt9, zero_mul] at h'
  exact not_isUnit_zero h'

/-! ## The statement -/

/-- **`prop:em-coupling-projection`, bundled.**

    1. the singlet scalar `c² e₋ = q⁻¹ e₋` (any `k`-algebra), and its trace
       `q⁻¹` in the rank-2 model of `End(A ⊗ A)`;
    2. the crossing numbers `c(T_{2,9}) = 9`, `c(T_{3,5}) = 10`;
    3. `[9]_q [10]_q` is a nonzero non-unit of `ℤ[q, q⁻¹]` and of
       `R = ℤ[q^{±1/2}, (q − q⁻¹)⁻¹]`, so `α_EM` lies in the fraction field,
       where the cleared relation `[9]_q [10]_q α = q⁻¹` has exactly one
       solution;
    4. the cleared relation survives every ring map, and fixes the coupling
       uniquely wherever `[9][10]` is invertible. -/
theorem em_coupling_projection_statement (S : SpectralRing) :
    (∀ (ep em : Matrix (Fin 2) (Fin 2) S.R), ep * em = 0 → em * em = em →
      ((S.qHalf : S.R) • ep - ((S.qHalf⁻¹ : S.Rˣ) : S.R) • em) *
        ((S.qHalf : S.R) • ep - ((S.qHalf⁻¹ : S.Rˣ) : S.R) • em) * em
        = ((S.q⁻¹ : S.Rˣ) : S.R) • em) ∧
    Matrix.trace (Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus] *
        Matrix.diagonal ![S.lambdaPlus, S.lambdaMinus] * Matrix.diagonal ![0, 1])
      = ((S.q⁻¹ : S.Rˣ) : S.R) ∧
    (T29.crossingNumber = 9 ∧ T35.crossingNumber = 10) ∧
    (qInt 9 * qInt 10 : R_q) ≠ 0 ∧
    ¬ IsUnit (qInt 9 * qInt 10 : R_q) ∧
    ¬ IsUnit (algebraMap (LaurentPolynomial ℤ) Rcat (halfMap (qInt 9 * qInt 10))) ∧
    (∃! α : FractionRing R_q,
      algebraMap R_q (FractionRing R_q) (qInt 9) *
        algebraMap R_q (FractionRing R_q) (qInt 10) * α
        = algebraMap R_q (FractionRing R_q) q_inv) ∧
    (∀ {B k : Type} [CommRing B] [Algebra R_q B] [CommRing k] (φ : B →+* k) (α : B),
      algebraMap R_q B (qInt 9) * algebraMap R_q B (qInt 10) * α = algebraMap R_q B q_inv →
      φ (algebraMap R_q B (qInt 9)) * φ (algebraMap R_q B (qInt 10)) * φ α
        = φ (algebraMap R_q B q_inv)) ∧
    (∀ {k : Type} [CommRing k] (ι : R_q →+* k), IsUnit (ι (qInt 9 * qInt 10)) →
      ∃! a : k, ι (qInt 9) * ι (qInt 10) * a = ι q_inv) := by
  have hqh : S.qHalf * S.qHalf = S.q :=
    Units.ext (by rw [Units.val_mul]; exact S.qHalf_sq)
  refine ⟨fun ep em hpm hmm => ?_, (singlet_trace S).2,
    ⟨(force_carrier_crossing_numbers).1, (force_carrier_crossing_numbers).2.1⟩,
    qInt9_mul_qInt10_ne_zero, qInt9_mul_qInt10_not_isUnit, qInt9_mul_qInt10_not_isUnit_R,
    existsUnique_coupling_frac, cleared_relation_specialises.1, cleared_relation_specialises.2⟩
  rw [singlet_double_crossing ep em hpm hmm S.qHalf, hqh]

end QOU.Archimedean.EmCouplingProjectionStatement
