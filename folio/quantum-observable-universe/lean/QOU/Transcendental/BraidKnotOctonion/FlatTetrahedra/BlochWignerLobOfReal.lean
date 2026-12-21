import QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra.ArgOfRealZeroOrPi
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeConst
import BraidKnotOctonion.ShapeParameter

/-!
# `FlatTetrahedra`, step 2 of 8: `BlochWigner_lob_ofReal`

Split from `QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 BlochWigner_lob_ofReal
-/

namespace QOU.Knot.FlatTet
open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.MathlibExt

/-- **A real shape parameter gives zero volume — unconditionally.**

Generalises `BlochWigner_lob_real_eq_zero`, which assumed `0 < x < 1`.  No hypothesis is
needed, and that includes the two junk-value cases: at `x = 1` Lean's `1/0 = 0` makes
`1/(1−x) = 0`, and at `x = 0` it makes `1 − 1/x = 1`; both give `arg = 0`, so the formula
still returns `0`. -/
theorem BlochWigner_lob_ofReal (x : ℝ) : BlochWigner_lob (x : ℂ) = 0 := by
  have h2 : (1 : ℂ) / (1 - (x : ℂ)) = ((1 / (1 - x) : ℝ) : ℂ) := by push_cast; ring
  have h3 : (1 : ℂ) - 1 / (x : ℂ) = ((1 - 1 / x : ℝ) : ℂ) := by push_cast; ring
  refine BlochWigner_lob_eq_zero_of_angles _ (arg_ofReal_zero_or_pi x) ?_ ?_
  · show tetAngle₂ (x : ℂ) = 0 ∨ tetAngle₂ (x : ℂ) = π
    unfold tetAngle₂; rw [h2]; exact arg_ofReal_zero_or_pi _
  · show tetAngle₃ (x : ℂ) = 0 ∨ tetAngle₃ (x : ℂ) = π
    unfold tetAngle₃; rw [h3]; exact arg_ofReal_zero_or_pi _
end QOU.Knot.FlatTet
