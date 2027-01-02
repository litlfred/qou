import BraidKnotOctonion.CyclotomicDimensionUpperBound
import Mathlib.LinearAlgebra.Dimension.OrzechProperty

/-!
# When the cyclotomic dimension bound is reached

`W` is a vector space over `ℚ`, `L` a subspace, and `re`, `im` are two families of `m` vectors with every
`im j` in `L`. `CyclotomicDimensionUpperBound.finrank_newSpan_le` bounds the dimension of the image of
their span in `W / L` by `m`.

* `finrank_eq_iff`: the bound `m` is reached exactly when the `re j` are independent modulo `L`.
* `finrank_eq_iff_of_sum`: if the sum of the `m + 1` values lies in `L`, the bound is `m`, and it is reached exactly
  when the first `m` values are independent modulo `L`. This is the case of odd `n`.
* `criterion` puts these together, with the case of one pair.
* `finrank_one_iff`: for `m = 1`, which is the prime `K = 3`, this says that `re 0` is not in `L`.

For `W = ℝ`, `K = 3` and even `n` the space `L` is the line of `π ^ n`, and the one value is
`Im Li_n (e ^ (2πi/3))`. So the count holds there exactly when this value divided by `π ^ n` is irrational.
-/

set_option autoImplicit false

namespace MathlibExt.CyclotomicDimensionOnePair

open Submodule QOU.BraidKnot.CyclotomicDimensionUpperBound

variable {W : Type*} [AddCommGroup W] [Module ℚ W] (L : Submodule ℚ W)

lemma newSpan_eq {m : ℕ} (re im : Fin m → W) (him : ∀ j, im j ∈ L) :
    newSpan L re im = span ℚ (Set.range fun j => L.mkQ (re j)) := by
  refine le_antisymm ?_ ?_
  · rw [newSpan, map_span, span_le]
    rintro _ ⟨w, ⟨j, rfl⟩ | ⟨j, rfl⟩, rfl⟩
    · exact subset_span ⟨j, rfl⟩
    · rw [mkQ_apply, (Submodule.Quotient.mk_eq_zero L).2 (him j)]; exact zero_mem _
  · rw [newSpan, map_span, span_le]
    rintro _ ⟨j, rfl⟩
    exact subset_span ⟨re j, .inl ⟨j, rfl⟩, rfl⟩

/-- **The bound is reached exactly when the values are independent modulo `L`.** -/
theorem finrank_eq_iff {m : ℕ} (re im : Fin m → W) (him : ∀ j, im j ∈ L) :
    Module.finrank ℚ (newSpan L re im) = m ↔ LinearIndependent ℚ fun j => L.mkQ (re j) := by
  rw [newSpan_eq L re im him, linearIndependent_iff_card_eq_finrank_span, Fintype.card_fin,
    Set.finrank, eq_comm]

/-- **With one relation**, the sum of the values in `L`: the dimension is one less than the number of values
exactly when all but the last are independent modulo `L`. -/
theorem finrank_eq_iff_of_sum {m : ℕ} (re im : Fin (m + 1) → W) (him : ∀ j, im j ∈ L)
    (hsum : ∑ j, re j ∈ L) :
    Module.finrank ℚ (newSpan L re im) = m ↔
      LinearIndependent ℚ fun j : Fin m => L.mkQ (re j.castSucc) := by
  have h : span ℚ (Set.range fun j => L.mkQ (re j)) =
      span ℚ (Set.range fun j : Fin m => L.mkQ (re j.castSucc)) := by
    refine le_antisymm (span_le.2 ?_) (span_mono ?_)
    · rintro _ ⟨j, rfl⟩
      induction j using Fin.lastCases with
      | cast j => exact subset_span ⟨j, rfl⟩
      | last =>
        have h0 : L.mkQ (∑ j, re j) = 0 := (Submodule.Quotient.mk_eq_zero L).2 hsum
        rw [Fin.sum_univ_castSucc, map_add, map_sum, add_comm] at h0
        change L.mkQ (re (Fin.last m)) ∈ _
        rw [eq_neg_of_add_eq_zero_left h0]
        exact neg_mem (sum_mem fun j _ => subset_span ⟨j, rfl⟩)
    · rintro _ ⟨j, rfl⟩; exact ⟨j.castSucc, rfl⟩
  rw [newSpan_eq L re im him, h, linearIndependent_iff_card_eq_finrank_span, Fintype.card_fin,
    Set.finrank, eq_comm]

/-- **One pair**: the dimension is `1` exactly when the value is not in `L`. -/
theorem finrank_one_iff (re im : Fin 1 → W) (him : ∀ j, im j ∈ L) :
    Module.finrank ℚ (newSpan L re im) = 1 ↔ re 0 ∉ L := by
  rw [finrank_eq_iff L re im him, linearIndependent_unique_iff, Ne, mkQ_apply,
    Submodule.Quotient.mk_eq_zero]
  rfl

/-- The three criteria together. -/
theorem criterion :
    (∀ {m : ℕ} (re im : Fin m → W), (∀ j, im j ∈ L) →
      (Module.finrank ℚ (newSpan L re im) = m ↔ LinearIndependent ℚ fun j => L.mkQ (re j))) ∧
    (∀ {m : ℕ} (re im : Fin (m + 1) → W), (∀ j, im j ∈ L) → ∑ j, re j ∈ L →
      (Module.finrank ℚ (newSpan L re im) = m ↔
        LinearIndependent ℚ fun j : Fin m => L.mkQ (re j.castSucc))) ∧
    (∀ re im : Fin 1 → W, (∀ j, im j ∈ L) → ∑ j, re j ∈ L →
      Module.finrank ℚ (newSpan L re im) = 0) ∧
    ∀ re im : Fin 1 → W, (∀ j, im j ∈ L) →
      (Module.finrank ℚ (newSpan L re im) = 1 ↔ re 0 ∉ L) :=
  ⟨finrank_eq_iff L, finrank_eq_iff_of_sum L,
    fun re im him h => (finrank_eq_iff_of_sum L re im him h).2 linearIndependent_empty_type,
    finrank_one_iff L⟩

end MathlibExt.CyclotomicDimensionOnePair
