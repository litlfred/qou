import QOU.Transcendental.BraidKnotOctonion.ButruilleModelTwistor
import QOU.Transcendental.BraidKnotOctonion.ChartedActionSimplyConnected

/-!
# The twistor space `ℂP³` is simply connected

The translates of the affine cell are the complements of complex hyperplanes, so the general result
for a homogeneous space with a big cell applies.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.simplyConnected_modelCP3`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open Polynomial MathlibExt.TwistorFrame

/-- **The model `ℂP³` is simply connected.** -/
theorem simplyConnected_modelCP3 : SimplyConnectedSpace modelCP3.X.M := by
  have hc (g : Sp2) : g • charted.o ∈ charted.φ.source ↔ cz (g.1 0 0) ≠ 0 := by
    change point (g * 1) ∈ cellM ↔ _
    rw [mul_one, point_mem_cellM]; rfl
  refine charted.simplyConnectedSpace (e := Flag.ofC)
    (N := fun g x => lin4 g (ptZ x) 0) rfl (fun g h => ?_) Flag.continuous_ofC
    (fun u => ⟨Flag.toC u, Flag.ofC_toC u⟩) (fun g x => ?_) (fun g u v => ?_) exists_den
  · refine (hc _).mpr ?_
    change cz (star (g.1 0 0)) ≠ 0
    rw [cz_star]
    exact star_ne_zero.mpr ((hc g).mp h)
  · refine (mem_source g (Flag.ofC x)).trans ?_
    rw [denZ, Flag.toC_ofC]
  · refine ⟨C (lin4 g (ptZ u) 0) + C (lin4 g (dZ v) 0) * X, fun s => ?_⟩
    simp only [eval_add, eval_mul, eval_C, eval_X, lin4_0]
    simp [ptZ, dZ]
    ring

end QOU.Eightfold.ButruilleNK.Twistor
