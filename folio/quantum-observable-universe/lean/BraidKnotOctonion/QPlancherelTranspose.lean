import BraidKnotOctonion.QPlancherelProcess
import HeckeTemperleyLieb.OcneanuDualTrace
import HeckeTemperleyLieb.SeminormalCharacterConnector

/-!
# Conjugate diagrams and `q ↦ q⁻¹`

For `q > 0` in an ordered field, `M_{n,q⁻¹}(λ') = M_{n,q}(λ)` (`qPlancherel_inv_transpose`). It
follows from `{h}_{q⁻¹} = q^{-(h-1)} {h}_q` and `∑_□ h(□) = b(λ) + b(λ') + |λ|`
(`sum_hookLength`), the latter by counting the pairs of a box and a box of its hook.

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2,
§1.2.
-/

set_option autoImplicit false

open Finset QOU.Mathlib QOU.SchurWeyl
open QOU.QBeta.WenzlWeight (nPart)

namespace QOU.QPlancherelProcess

theorem sum_transpose {M : Type*} [AddCommMonoid M] (μ : YoungDiagram) (f : ℕ × ℕ → M) :
    ∑ c ∈ μ.transpose.cells, f c = ∑ c ∈ μ.cells, f c.swap := by
  refine sum_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_ ?_ <;> intro c hc
  · simpa [YoungDiagram.mem_transpose] using hc
  · simpa [YoungDiagram.mem_transpose] using hc
  · simp
  · simp
  · simp

theorem card_transpose (μ : YoungDiagram) : μ.transpose.cells.card = μ.cells.card := by
  rw [card_eq_sum_ones, card_eq_sum_ones, sum_transpose]

/-- **The sum of the hook lengths** is `b(λ) + b(λ') + |λ|`. -/
theorem sum_hookLength (μ : YoungDiagram) :
    ∑ c ∈ μ.cells, hookLength μ c = nPart μ + nPart μ.transpose + μ.cells.card := by
  have h1 : ∑ c ∈ μ.cells, (μ.cells.filter fun d => d.1 = c.1 ∧ c.2 ≤ d.2).card =
      ∑ d ∈ μ.cells, (d.2 + 1) := by
    simp only [card_filter]
    rw [sum_comm]
    refine sum_congr rfl fun d hd => ?_
    rw [← card_filter]
    refine (card_nbij' (t := range (d.2 + 1)) (fun c => c.2) (fun j => (d.1, j))
      ?_ ?_ ?_ ?_).trans (card_range _)
    · intro c hc
      have := (mem_filter.mp hc).2.2
      exact mem_coe.mpr (mem_range.mpr (Nat.lt_succ_of_le this))
    · intro j hj
      have hj' : j ≤ d.2 := Nat.lt_succ_iff.mp (mem_range.mp hj)
      exact mem_coe.mpr (mem_filter.mpr ⟨(YoungDiagram.mem_cells _).mpr
        (μ.up_left_mem le_rfl hj' ((YoungDiagram.mem_cells d).mp hd)), rfl, hj'⟩)
    · intro c hc
      exact Prod.ext (mem_filter.mp hc).2.1 rfl
    · intro j _
      rfl
  have h2 : ∑ c ∈ μ.cells, (μ.cells.filter fun d => d.2 = c.2 ∧ c.1 < d.1).card =
      ∑ d ∈ μ.cells, d.1 := by
    simp only [card_filter]
    rw [sum_comm]
    refine sum_congr rfl fun d hd => ?_
    rw [← card_filter]
    refine (card_nbij' (t := range d.1) (fun c => c.1) (fun i => (i, d.2))
      ?_ ?_ ?_ ?_).trans (card_range _)
    · intro c hc
      exact mem_coe.mpr (mem_range.mpr (mem_filter.mp hc).2.2)
    · intro i hi
      have hi' : i < d.1 := mem_range.mp hi
      exact mem_coe.mpr (mem_filter.mpr ⟨(YoungDiagram.mem_cells _).mpr
        (μ.up_left_mem hi'.le le_rfl ((YoungDiagram.mem_cells d).mp hd)), rfl, hi'⟩)
    · intro c hc
      exact Prod.ext rfl (mem_filter.mp hc).2.1
    · intro i _
      rfl
  simp only [hookLength]
  rw [sum_add_distrib, h1, h2, nPart, nPart, sum_transpose μ Prod.fst, sum_add_distrib, sum_const,
    smul_eq_mul, mul_one]
  simp only [Prod.fst_swap]
  ring

theorem numStandardYoungTableaux_transpose (μ : YoungDiagram) :
    numStandardYoungTableaux μ.transpose = numStandardYoungTableaux μ := by
  have h : ∀ ν : YoungDiagram,
      numStandardYoungTableaux ν ≤ numStandardYoungTableaux ν.transpose := fun ν => by
    rw [numStandardYoungTableaux_eq_natCard, numStandardYoungTableaux_eq_natCard]
    have : Finite (StandardYoungTableau ν.transpose) := inferInstance
    refine Nat.card_le_card_of_injective
      QOU.BraidKnot.SeminormalCharacterConnector.transpose fun S T hST => ?_
    refine StandardYoungTableau.ext_entry fun i j => ?_
    exact congrArg (fun U : StandardYoungTableau ν.transpose => U.entry j i) hST
  refine le_antisymm ?_ (h μ)
  simpa using h μ.transpose

section Order

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K}

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem pow_mul_qnum_inv (hq : q ≠ 0) {h : ℕ} (hh : 0 < h) :
    q ^ (h - 1) * qnum q⁻¹ h = qnum q h := by
  rw [qnum, qnum, mul_sum, ← sum_range_reflect (fun i => q ^ i) h]
  refine sum_congr rfl fun i hi => ?_
  have hi' : i ≤ h - 1 := by have := mem_range.mp hi; omega
  rw [inv_pow, ← div_eq_mul_inv, div_eq_iff (pow_ne_zero _ hq), ← pow_add]
  congr 1
  omega

omit [IsStrictOrderedRing K] in
theorem pow_mul_hookProd_inv (h0 : 0 < q) (μ : YoungDiagram) :
    q ^ (nPart μ + nPart μ.transpose) * hookProd q⁻¹ μ.transpose = hookProd q μ := by
  have h1 : hookProd q⁻¹ μ.transpose = ∏ c ∈ μ.cells, qnum q⁻¹ (hookLength μ c) := by
    refine prod_nbij' Prod.swap Prod.swap ?_ ?_ ?_ ?_ ?_ <;> intro c hc
    · simpa [YoungDiagram.mem_transpose] using hc
    · simpa [YoungDiagram.mem_transpose] using hc
    · simp
    · simp
    · have hc' : c.swap ∈ μ := by simpa [YoungDiagram.mem_transpose] using hc
      rw [← hookLength_transpose μ c.swap hc', Prod.swap_swap]
  have h2 : nPart μ + nPart μ.transpose = ∑ c ∈ μ.cells, (hookLength μ c - 1) := by
    have h3 : ∑ c ∈ μ.cells, (hookLength μ c - 1) + μ.cells.card =
        ∑ c ∈ μ.cells, hookLength μ c := by
      rw [card_eq_sum_ones, ← sum_add_distrib]
      exact sum_congr rfl fun c hc => Nat.sub_add_cancel (hookLength_pos hc)
    have h4 := sum_hookLength μ
    omega
  rw [h1, h2, ← prod_pow_eq_pow_sum, ← prod_mul_distrib, hookProd]
  exact prod_congr rfl fun c hc => pow_mul_qnum_inv h0.ne' (hookLength_pos hc)

/-- **Conjugation and `q ↦ q⁻¹`**: `M_{n,q⁻¹}(λ') = M_{n,q}(λ)`. -/
-- Ref: [feray-meliot2012] §1.2
theorem qPlancherel_inv_transpose (h0 : 0 < q) (μ : YoungDiagram) :
    qPlancherel q⁻¹ μ.transpose = qPlancherel q μ := by
  have hu : ∀ x : K, 0 < x → ∀ k, 0 < k → IsUnit (qnum x k) := fun x hx k hk =>
    (qnum_pos hx hk).ne'.isUnit
  have hH := (hookProd_pos (inv_pos.mpr h0) μ.transpose).ne'
  have hq := h0.ne'
  rw [qPlancherel_eq (hu _ (inv_pos.mpr h0)), qPlancherel_eq (hu _ h0), Ring.inverse_eq_inv',
    numStandardYoungTableaux_transpose, ← pow_mul_hookProd_inv h0 μ]
  congr 1
  rw [pow_add, inv_pow]
  field_simp

end Order

/-- Conjugation of diagrams with `n` boxes. -/
def levelTranspose (n : ℕ) : Level n ≃ Level n where
  toFun μ := ⟨μ.1.transpose, by rw [card_transpose, μ.2]⟩
  invFun μ := ⟨μ.1.transpose, by rw [card_transpose, μ.2]⟩
  left_inv μ := Subtype.ext μ.1.transpose_transpose
  right_inv μ := Subtype.ext μ.1.transpose_transpose

end QOU.QPlancherelProcess
