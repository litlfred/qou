import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag
import QOU.Transcendental.BraidKnotOctonion.ChartedActionSimplyConnected

/-!
# The flag manifold `SU(3)/U(1)²` is simply connected

The translates of the big cell are the sets where the product of two complex polynomials is not
zero, so the general result for a homogeneous space with a big cell applies.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.simplyConnected_modelFlag`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open Polynomial MathlibExt.FlagFrame

/-- **The model `SU(3)/U(1)²` is simply connected.** -/
theorem simplyConnected_modelFlag : SimplyConnectedSpace modelFlag.X.M := by
  have hc (g : SU 3) : g • charted.o ∈ charted.φ.source ↔ g.1 0 0 ≠ 0 ∧ g.1 2 2 ≠ 0 := by
    change ((g * 1 : SU 3) : FlagM) ∈ cellM ↔ _
    rw [mul_one, mk_mem_cellM]; rfl
  refine charted.simplyConnectedSpace (e := ofC)
    (N := fun g x => lin g (ptP x) 0 * lin' g (ptQ x) 2) rfl (fun g h => ?_) continuous_ofC
    (fun u => ⟨toC u, ofC_toC u⟩) (fun g x => ?_) (fun g u v => ?_) fun g => ?_
  · refine (hc _).mpr ?_
    rw [inv_entry, inv_entry]
    exact ⟨star_ne_zero.mpr ((hc g).mp h).1, star_ne_zero.mpr ((hc g).mp h).2⟩
  · refine (mem_source g (ofC x)).trans ?_
    rw [den0, den2, toC_ofC, mul_ne_zero_iff]
  · refine ⟨(C (lin g (ptP u) 0) + C (g.1 0 1 * v 0 + g.1 0 2 * v 1) * X) *
      (C (lin' g (ptQ u) 2) + C (star (g.1 2 0) * (v 0 * u 2 + u 0 * v 2 - v 1) -
        star (g.1 2 1) * v 2) * X + C (star (g.1 2 0) * (v 0 * v 2)) * X ^ 2), fun s => ?_⟩
    simp only [eval_add, eval_mul, eval_C, eval_X, eval_pow, lin_apply, lin'_apply]
    simp [ptP, ptQ]
    ring
  · obtain ⟨x, h1, h2⟩ := exists_den g
    exact ⟨x, mul_ne_zero h1 h2⟩

end QOU.Eightfold.ButruilleNK.Flag
