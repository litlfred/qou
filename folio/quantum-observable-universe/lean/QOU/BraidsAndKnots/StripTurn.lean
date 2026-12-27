import BraidKnotOctonion.Topology.PL.BraidClosure

/-!
# The direction of the half turn at a crossing of a closed braid

In the closed braid `closureLink w` the strands of the strip run in the direction `x`, and `(y, z)` are the coordinates of a cross-section.

* `strip_turn`: at a crossing `σ_i` the two strands turn counterclockwise round each other in the cross-section, and at a crossing `σ_i⁻¹` clockwise.

The coordinates `(x, y, z)` are right-handed, so `σ_i` is a counterclockwise half turn for an observer who sees the strands come towards them.
The half twists of the letters of a word in `R` and `L` are compared with this in `QOU.Transcendental.SimplexGluing.CapOrientation`.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

/-- **The direction of the half turn**: the vector from the strand `i + 1` to the strand `i` turns counterclockwise when the crossing is positive. The
formula is the determinant of this vector at two parameters `u` and `u'` of one half of the crossing. -/
theorem strip_turn {n : ℕ} (w : BraidWord n) {s : ℕ} (hs : s < w.length) (b : ℕ) (u u' : ℝ) :
    let d : ℝ → ℝ × ℝ := fun u => stripYZ w s (loIdx (w.get ⟨s, hs⟩).gen) b u - stripYZ w s (hiIdx (w.get ⟨s, hs⟩).gen) b u
    (d u).1 * (d u').2 - (d u).2 * (d u').1 = 2 * sgn hs * (u' - u) := by
  intro d
  have e : ∀ u, d u = if b = 0 then (1 - u, 2 * u * sgn hs) else (-u, 2 * (1 - u) * sgn hs) := fun u => by
    change _ - _ = _
    rw [stripYZ_lo hs, stripYZ_hi hs]
    split_ifs <;> refine Prod.ext ?_ ?_ <;> dsimp only [Prod.fst_sub, Prod.snd_sub] <;> ring
  rw [e, e]
  split_ifs <;> dsimp only <;> ring

end QOU.MathlibExt.PL.GeomBraid
