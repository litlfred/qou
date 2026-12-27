import QOU.BringsSurface.BringH1ModTwo
import Mathlib.Data.ZMod.Basic

/-!
# No unbranched double cover of Bring's surface keeps its symmetry

Connected unbranched double covers of a surface are the nonzero classes of `H¹( ; 𝔽₂)`. On Bring's map
`{5,4}` this is `𝔽₂⁸` with the action of `S₅` computed in `BringH1ModTwo`.

* `no_invariant_class`: a class fixed by `S₅` is zero.
* `no_invariant_class_even`: a class fixed by the two even permutations `S²` and `S A` is zero.
* `twisted_unique`: two classes that differ from their translates by the same cocycle are equal. So, for a
  branch set kept by `S₅`, at most one double cover is kept by `S₅`.
-/

namespace QOU.BringsSurface.BringSymmetricDoubleCovers

open QOU.BringsSurface.BringH1ModTwo QOU.BringsSurface.BringH1Standard
open QOU.BringRegularMap

theorem two_eq_zero : (2 : ZMod 2) = 0 := by decide

theorem tgt_fixed : ∀ v : Fin 2 × Fin 4 → ZMod 2, tgt S v = v → tgt A v = v → v = 0 := by
  decide +kernel

theorem tgt_fixed_even : ∀ v : Fin 2 × Fin 4 → ZMod 2,
    tgt (S * S) v = v → tgt (S * A) v = v → v = 0 := by
  decide +kernel

/-- A class fixed by `S₅` is zero. -/
theorem no_invariant_class (x : H1 (ZMod 2)) (hx : ∀ σ, h1Rep (R := ZMod 2) σ x = x) : x = 0 := by
  have h := h1Equiv2_equivariant two_eq_zero
  refine (h1Equiv2 two_eq_zero).map_eq_zero_iff.1 (tgt_fixed _ ?_ ?_)
  · rw [← h, hx]
  · rw [← h, hx]

/-- A class fixed by the even permutations is zero. -/
theorem no_invariant_class_even (x : H1 (ZMod 2)) (h1 : h1Rep (R := ZMod 2) (S * S) x = x)
    (h2 : h1Rep (R := ZMod 2) (S * A) x = x) : x = 0 := by
  have h := h1Equiv2_equivariant two_eq_zero
  refine (h1Equiv2 two_eq_zero).map_eq_zero_iff.1 (tgt_fixed_even _ ?_ ?_)
  · rw [← h, h1]
  · rw [← h, h2]

/-- At most one class solves the equation of an invariant double cover with a given branch cocycle. -/
theorem twisted_unique (c : _ → H1 (ZMod 2)) (x y : H1 (ZMod 2))
    (hx : ∀ σ, h1Rep (R := ZMod 2) σ x = x + c σ) (hy : ∀ σ, h1Rep (R := ZMod 2) σ y = y + c σ) : x = y :=
  sub_eq_zero.1 (no_invariant_class _ fun σ => by rw [map_sub, hx, hy]; abel)

end QOU.BringsSurface.BringSymmetricDoubleCovers
