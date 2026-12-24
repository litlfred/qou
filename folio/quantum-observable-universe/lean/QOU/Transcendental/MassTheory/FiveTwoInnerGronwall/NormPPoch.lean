import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.NormOneAddPNPow

/-!
# `FiveTwoInnerGronwall`, step 6 of 11: `norm_pPoch`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T3 norm_pPoch
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

noncomputable def pPoch (N i : ℕ) : ℂ := ∏ k ∈ Finset.Icc 1 i, (1 - pN N ^ k)

theorem norm_pPoch {N i : ℕ} (hi : i ≤ 2 * N) : ‖pPoch N i‖ = sinProd (2 * N) i := by
  unfold pPoch sinProd
  rw [norm_prod]
  refine Finset.prod_congr rfl (fun k hk => ?_)
  exact norm_one_sub_pN_pow (by have := (Finset.mem_Icc.mp hk).2; omega)

/-! ## The neutral recurrence for `R_i = F(ζ^{−i})·(p;p)_i` -/

end QOU.Knot.FiveTwoHorn
