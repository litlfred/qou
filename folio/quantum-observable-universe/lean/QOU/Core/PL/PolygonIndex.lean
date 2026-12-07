import BraidKnotOctonion.PLPolygonalLink

/-!
# Index facts for polygons over an ordered ring

For a polygon `P : Polygon 𝕜 E` (at least three vertices): `next` has no fixed point, the last
index is not `0`, and some index precedes the last one. Finite combinatorics of `Fin (n + 1)`.

Extracted from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` by the per-theorem
transcendental strangler (bean `qou-tnz4`); there they were stated over `ℝ`. Names and namespace
are unchanged.

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

namespace Polygon

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] (P : Polygon 𝕜 E)

lemma next_ne_self (i : Fin (P.n + 1)) : P.next i ≠ i := by
  intro h
  have h1 : (1 : Fin (P.n + 1)) = 0 := by
    have : i + 1 = i := by simpa [next, finRotate_succ_apply] using h
    simpa using this
  rw [Fin.one_eq_zero_iff] at h1
  have := P.two_le
  omega

lemma last_ne_zero : Fin.last P.n ≠ 0 := by
  intro h
  have := congrArg Fin.val h
  simp only [Fin.val_last, Fin.val_zero] at this
  have := P.two_le
  omega

/-- The vertex before `a = v n`. -/
lemma exists_prev_last : ∃ ia : Fin (P.n + 1), P.next ia = Fin.last P.n :=
  (finRotate (P.n + 1)).surjective _

end Polygon

end QOU.MathlibExt.PL
