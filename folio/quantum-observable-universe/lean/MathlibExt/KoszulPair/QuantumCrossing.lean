import MathlibExt.KoszulPair.NoSelfPairing
import MathlibExt.KoszulPair.QuantumForm

/-!
# The quantum crossing on the volume form, and its square

The crossing of quantum `SU(k)` on letters, with unit parameter `q` and any unit scale `r`, over a commutative ring.

* `quantumForm_crossing`: every crossing of neighbours multiplies the quantum volume form of degree `k` by
  `-(r q⁻¹)`, for every `k` (the value asked by antisymmetry, W2).
* `crossing_sq_iff`: for `k ≥ 2` the crossing is its own inverse exactly if `q² = 1` and `r² = 1`
  (chirality, W3, is the failure of this).
-/

set_option autoImplicit false

namespace MathlibExt.KoszulPair

open Finset RegularRank

variable {R : Type*} [CommRing R] {k : ℕ} (q r : Rˣ)

theorem sum_crossing (i j : Fin k) (f : Fin k → Fin k → R) : ∑ a, ∑ b, crossing q r i j a b * f a b =
    (if i = j then (r * q : R) else r) * f j i + if i < j then (r * (q - (q⁻¹ : Rˣ)) : R) * f i j else 0 := by
  simp only [crossing, add_mul, sum_add_distrib, ite_mul, zero_mul, ite_and, sum_ite_irrel, sum_const_zero,
    sum_ite_eq', mem_univ, ite_true]

/-- Two neighbours in order, and out of order. -/
theorem partialForm_swap (J : Finset (Fin k)) {i j : Fin k} (h : i < j) (w : List (Fin k)) :
    partialForm (fun _ _ => q) J (j :: i :: w) = -(q : R) * partialForm (fun _ _ => q) J (i :: j :: w) := by
  by_cases hi : i ∈ J
  · by_cases hj : j ∈ J
    · simp only [partialForm, hi, hj, mem_erase, h.ne, h.ne', ne_eq, not_false_eq_true, and_self, ite_true,
        frontUnit_erase_of_le _ h.le, frontUnit_erase_of_lt _ h hi, erase_right_comm (a := j), Units.val_mul,
        Units.val_neg]
      ring
    · simp [partialForm, hj]
  · simp [partialForm, hi]

/-- **Antisymmetry**: a crossing of neighbours, after the letters `v` and before the letters `w`, multiplies the
quantum form by `-(r q⁻¹)`. -/
theorem quantumForm_crossing (v w : List (Fin k)) (i j : Fin k) :
    ∑ a, ∑ b, crossing q r i j a b * quantumForm (fun _ _ => q) (v ++ a :: b :: w) =
      -(r * (q⁻¹ : Rˣ) : R) * quantumForm (fun _ _ => q) (v ++ i :: j :: w) := by
  rw [sum_crossing]
  have hq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  have key : ∀ J : Finset (Fin k), (if i = j then (r * q : R) else r) * partialForm (fun _ _ => q) J (j :: i :: w) +
      (if i < j then (r * (q - (q⁻¹ : Rˣ)) : R) * partialForm (fun _ _ => q) J (i :: j :: w) else 0) =
        -(r * (q⁻¹ : Rˣ) : R) * partialForm (fun _ _ => q) J (i :: j :: w) := by
    intro J
    rcases lt_trichotomy i j with h | rfl | h
    · rw [partialForm_swap q J h, ite_eq_right h.ne, ite_eq_left h]; ring
    · simp [partialForm]
    · rw [partialForm_swap q J h, ite_eq_right h.ne', ite_eq_right h.not_gt]
      linear_combination (-(r : R) * partialForm (fun _ _ => q) J (j :: i :: w)) * hq
  rcases partial_eq (fun _ _ => q) v univ with h | ⟨J, s, -, h⟩
  · have e := fun u => congrFun h u
    simp only [Pi.zero_apply] at e
    simp [quantumForm, e]
  · have e := fun u => congrFun h u
    simp only [Pi.smul_apply, smul_eq_mul] at e
    simp only [quantumForm, e]
    have := key J
    split_ifs at this ⊢ <;> linear_combination (s : R) * this

/-- **Chirality**: with two letters or more, the crossing undoes itself exactly if `q² = 1` and `r² = 1`. -/
theorem crossing_sq_iff (hk : 2 ≤ k) :
    (∀ i j a b : Fin k, ∑ s, ∑ t, crossing q r i j s t * crossing q r s t a b = if a = i ∧ b = j then 1 else 0) ↔
      (q : R) ^ 2 = 1 ∧ (r : R) ^ 2 = 1 := by
  have hq : (q : R) * (q⁻¹ : Rˣ) = 1 := Units.mul_inv q
  simp only [sum_crossing]
  constructor
  · intro h
    have h01 : (⟨0, by omega⟩ : Fin k) < ⟨1, by omega⟩ := by simp
    have h1 := h ⟨0, by omega⟩ ⟨1, by omega⟩ ⟨1, by omega⟩ ⟨0, by omega⟩
    have h2 := h ⟨1, by omega⟩ ⟨0, by omega⟩ ⟨1, by omega⟩ ⟨0, by omega⟩
    simp [crossing] at h1 h2
    have e : (r : R) ^ 2 = 1 := by linear_combination h2
    exact ⟨by linear_combination (q : R) * h1 + hq, e⟩
  · rintro ⟨h1, h2⟩ i j a b
    have h3 : (q : R) - (q⁻¹ : Rˣ) = 0 := by linear_combination ((q⁻¹ : Rˣ) : R) * h1 - (q : R) * hq
    rcases eq_or_ne i j with rfl | h
    · simp only [crossing, h3, mul_zero, ite_self, add_zero, lt_irrefl, ite_true, zero_mul]
      split_ifs <;> first | linear_combination (q : R) ^ 2 * h2 + h1 | simp_all
    · simp only [crossing, h3, mul_zero, ite_self, add_zero, h, h.symm, ite_false, zero_mul]
      split_ifs <;> first | linear_combination h2 | simp_all

end MathlibExt.KoszulPair
