import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeConst
import BraidKnotOctonion.ShapeParameter

/-!
# `FlatTetrahedra`, step 1 of 8: `arg_ofReal_zero_or_pi`

Split from `QOU.Transcendental.BraidKnotOctonion.FlatTetrahedra` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 arg_ofReal_zero_or_pi
-/

namespace QOU.Knot.FlatTet

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.MathlibExt

/-! ## §1 — a flat tetrahedron has zero volume, for **every** real shape

`QOU/Archimedean/BlochWignerLobachevsky.lean` has `BlochWigner_lob_real_eq_zero`, but
only for `0 < x < 1`.  The trefoil's shapes are `−1` and `2`, both outside that range, so
the restricted form cannot see them.  The vanishing in fact needs no hypothesis at all. -/

/-- The argument of a real number is `0` or `π` — never anything else.  This is the whole
reason a flat tetrahedron has zero volume: `Λ` vanishes at both. -/
theorem arg_ofReal_zero_or_pi (r : ℝ) :
    ((r : ℂ)).arg = 0 ∨ ((r : ℂ)).arg = π := by
  rcases lt_or_ge r 0 with h | h
  · exact Or.inr (Complex.arg_ofReal_of_neg h)
  · exact Or.inl (Complex.arg_ofReal_of_nonneg h)
end QOU.Knot.FlatTet
