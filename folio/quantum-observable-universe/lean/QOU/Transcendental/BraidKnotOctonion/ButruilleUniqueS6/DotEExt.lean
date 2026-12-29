import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6.DotEPos

/-!
# The invariant structure of `S⁶` is unique, step 6 of 9: `dotE_ext`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.dotE_ext`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology

open MathlibExt.CrossSeven

theorem dotE_ext {v w : E6} (h : ∀ z, dotE v z = dotE w z) : v = w := by
  by_contra hne
  refine (dotE_pos (sub_ne_zero.mpr hne)).ne' ?_
  have h1 : dotE (v - w) (v - w) = dotE v (v - w) - dotE w (v - w) :=
    DFunLike.congr_fun (map_sub dotE v w) _
  rw [h1, h, sub_self]

end QOU.Eightfold.ButruilleNK.S6
