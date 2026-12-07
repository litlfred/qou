import QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal.SummableLogLevel

/-!
# `ContactSpectralFunctionalReal`, step 4 of 5: `tsum_triangle_sub_pairwise`

Split from `QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ContactSpectralFunctionalReal.lean`.

Archimedean step: T2 tsum_triangle_sub_pairwise
-/

set_option autoImplicit false
namespace QOU.MassTheory.MTower.ContactSpectralFunctional

/-- **B3, infinite sum.** `Σ'_m 2 ln(1 + 3z_m) < 3 Σ'_m ln(1 + 2z_m)`: `B(K₃) < 3 B(K₂)`. -/
theorem tsum_triangle_sub_pairwise {q s c : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) :
    ∑' m, 2 * Real.log (1 + 3 * slotZ q s c m) <
      3 * ∑' m, Real.log (1 + 2 * slotZ q s c m) := by
  have tri : ∀ z : ℝ, 0 < z → 2 * Real.log (1 + 3 * z) < 3 * Real.log (1 + 2 * z) := by
    intro z hz
    have e1 := Real.log_pow (1 + 3 * z) 2
    have e2 := Real.log_pow (1 + 2 * z) 3
    push_cast at e1 e2
    rw [← e1, ← e2]
    exact Real.log_lt_log (by positivity) (triangle_poly_sub_pairwise hz)
  rw [← tsum_mul_left]
  exact Summable.tsum_lt_tsum (i := 0)
    (fun m => (tri _ (slotZ_pos_real hq hs hc m)).le)
    (tri _ (slotZ_pos_real hq hs hc 0))
    ((summable_log_level hq hs hc (by norm_num)).mul_left 2)
    ((summable_log_level hq hs hc (by norm_num)).mul_left 3)

end QOU.MassTheory.MTower.ContactSpectralFunctional
