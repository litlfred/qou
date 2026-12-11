import QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal.SumTetraSubPairwise

/-!
# `ContactSpectralFunctionalReal`, step 3 of 5: `summable_log_level`

Split from `QOU.Transcendental.MassTheory.MTower.ContactSpectralFunctionalReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ContactSpectralFunctionalReal.lean`.

Archimedean step: T2 summable_log_level
-/

set_option autoImplicit false
namespace QOU.MassTheory.MTower.ContactSpectralFunctional

theorem summable_log_level {q s c k : ℝ} (hq : 1 < q) (hs : 0 ≤ s) (hc : 0 < c) (hk : 0 ≤ k) :
    Summable (fun m => Real.log (1 + k * slotZ q s c m)) := by
  have summable_slotEps {q : ℝ} (hq : 1 < q) : Summable (slotEps q) := by
    have hq0 : 0 < q⁻¹ := inv_pos.mpr (by linarith)
    have hq1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have hg : Summable (fun m : ℕ => q⁻¹ * (q⁻¹ ^ 2) ^ m) :=
      (summable_geometric_of_lt_one (by positivity) (by nlinarith)).mul_left _
    convert hg using 1
    funext m
    unfold slotEps
    rw [Ring.inverse_eq_inv', pow_succ, pow_mul]; ring
  refine Summable.of_nonneg_of_le (fun m => ?_) (fun m => ?_)
    ((summable_slotEps hq).mul_left (k * c))
  · have := slotZ_pos_real hq hs hc m
    exact Real.log_nonneg (by nlinarith)
  · have hz := slotZ_pos_real hq hs hc m
    have hle := slotZ_le_real hq hs hc.le m
    have h1 := Real.log_le_sub_one_of_pos (show 0 < 1 + k * slotZ q s c m by positivity)
    nlinarith

end QOU.MassTheory.MTower.ContactSpectralFunctional
