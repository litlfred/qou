import QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra.LineOne

/-!
# The derivatives of the action at the identity

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleS3S3Algebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.line_coord`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology

/-- **The derivatives of the action at the identity.** -/
theorem line_coord (a : EndQQ) :
    HasDerivAt (fun t : ℝ => mvPt (1 + t • a)) ((a.1 (1, 0)).2, (a.2 (1, 0)).2) 0 ∧
    ∀ w : V3 × V3, HasDerivAt (fun t : ℝ => mvDiff (1 + t • a) w)
      ((a.1 (0, w.1)).2 - (a.1 (1, 0)).1 • w.1, (a.2 (0, w.2)).2 - (a.2 (1, 0)).1 • w.2) 0 :=
  ⟨(line_one a.1).1.prodMk (line_one a.2).1,
    fun w => ((line_one a.1).2 w.1).prodMk ((line_one a.2).2 w.2)⟩

end QOU.Eightfold.ButruilleNK.SU2
