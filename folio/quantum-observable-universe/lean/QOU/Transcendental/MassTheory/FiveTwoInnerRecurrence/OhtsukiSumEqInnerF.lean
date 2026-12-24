import QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence.InnerFRec

/-!
# `FiveTwoInnerRecurrence`, step 5 of 6: `ohtsukiSum_eq_innerF`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerRecurrence.lean`.

Archimedean step: T3 ohtsukiSum_eq_innerF
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- The part of the completed inner sum that Ohtsuki's sum leaves out (`j ≥ N − i`). -/
noncomputable def innerTail (N i : ℕ) : ℂ :=
  ∑ j ∈ Finset.Ico (N - i) N, ((zetaN N)⁻¹ ^ i) ^ j / qPochZ N j ^ 2

/-- **Ohtsuki's sum through the completed inner sum.**
`O_N = N² ζ Σ_{i<N} (F(ζ^{−i}) − T_i) / (ζ;ζ)_i`. -/
theorem ohtsukiSum_eq_innerF (N : ℕ) :
    ohtsukiSum N = ∑ i ∈ Finset.range N, (N : ℂ) ^ 2 * zetaN N
      * (innerF N ((zetaN N)⁻¹ ^ i) - innerTail N i) / qPochZ N i := by
  unfold ohtsukiSum
  rw [Finset.sum_filter, Finset.sum_product]
  refine Finset.sum_congr rfl (fun i hi => ?_)
  have hiN := Finset.mem_range.mp hi
  have hsplit : innerF N ((zetaN N)⁻¹ ^ i) - innerTail N i
      = ∑ j ∈ Finset.range (N - i), ((zetaN N)⁻¹ ^ i) ^ j / qPochZ N j ^ 2 := by
    unfold innerF innerTail
    rw [← Finset.sum_range_add_sum_Ico _ (show N - i ≤ N by omega)]; ring
  rw [hsplit, Finset.mul_sum, Finset.sum_div]
  rw [← Finset.sum_range_add_sum_Ico _ (show N - i ≤ N by omega)]
  have hzero : ∑ j ∈ Finset.Ico (N - i) N, (if i + j < N then ohtsukiTerm N i j else 0) = 0 :=
    Finset.sum_eq_zero (fun j hj => by
      have := (Finset.mem_Ico.mp hj).1; rw [if_neg (by omega)])
  rw [hzero, add_zero]
  refine Finset.sum_congr rfl (fun j hj => ?_)
  have hj := Finset.mem_range.mp hj
  rw [if_pos (by omega)]
  unfold ohtsukiTerm
  have h1 := qPochZ_ne_zero hiN
  have h2 := qPochZ_ne_zero (show j < N by omega)
  rw [← pow_mul]; field_simp

end QOU.Knot.FiveTwoHorn
