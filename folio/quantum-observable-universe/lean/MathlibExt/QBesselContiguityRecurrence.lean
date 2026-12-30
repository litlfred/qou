import MathlibContrib.Algebra.GroupWithZero.QBesselContiguityRecurrence

/-!
# `MathlibExt.QBesselContiguityRecurrence` (import shim)

This module moved to `MathlibContrib.Algebra.GroupWithZero.QBesselContiguityRecurrence` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import MathlibExt.QBesselContiguityRecurrence` lines keep working.
-/

open scoped BigOperators
namespace QBesselContiguityRecurrence
variable {K : Type*} [CommRing K]
/-- **Every item of the Jackson `q`-Bessel page.** With
`A_k = (−1)^k / ((q; q)_k (a q; q)_k)` and `B_k = (−1)^k a^k q^{k²} / ((q; q)_k (a q; q)_k)`:
1. whenever `(1 − q^{k+1})(1 − a q^{k+1})` is a unit,
   `A_{k+1}(1 − q^{k+1})(1 − a q^{k+1}) = −A_k` and
   `B_{k+1}(1 − q^{k+1})(1 − a q^{k+1}) = −a q^{2k+1} B_k`;
2. if all these factors are units, every sequence that satisfies either recurrence is
   `c_k = c_0 ∏_{j<k} r_j` with the ratio of the page. -/
theorem jackson_every_item (q a : K) :
    (∀ k, IsUnit ((1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))) →
      jacksonFirstCoeff q a (k + 1) * (1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))
        = -jacksonFirstCoeff q a k ∧
      jacksonSecondCoeff q a (k + 1) * (1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))
        = -(a * q ^ (2 * k + 1)) * jacksonSecondCoeff q a k) ∧
    ((∀ j, IsUnit ((1 - q ^ (j + 1)) * (1 - a * q ^ (j + 1)))) → ∀ c : ℕ → K,
      ((∀ k, c (k + 1) * (1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1)) = -c k) →
        ∀ k, c k = c 0 * ∏ j ∈ Finset.range k,
          -Ring.inverse ((1 - q ^ (j + 1)) * (1 - a * q ^ (j + 1)))) ∧
      ((∀ k, c (k + 1) * (1 - q ^ (k + 1)) * (1 - a * q ^ (k + 1))
          = -(a * q ^ (2 * k + 1)) * c k) →
        ∀ k, c k = c 0 * ∏ j ∈ Finset.range k,
          -(a * q ^ (2 * j + 1)) * Ring.inverse ((1 - q ^ (j + 1)) * (1 - a * q ^ (j + 1))))) := by
  refine ⟨fun k h => ⟨by rw [mul_assoc]; exact jacksonFirstCoeff_recurrence q a k h,
    by rw [mul_assoc]; exact jacksonSecondCoeff_recurrence q a k h⟩, fun h c => ⟨fun r k => ?_,
    fun r k => qbessel_second_kind_coeff_closed_form q a c h (fun n => by rw [← mul_assoc]; exact r n) k⟩⟩
  rw [qbessel_first_kind_coeff_closed_form q a c h (fun n => by rw [← mul_assoc]; exact r n) k]
  simp only [qbesselFirstKindRatio, neg_one_mul]

end QBesselContiguityRecurrence

