import Mathlib.Data.Complex.Basic
import Mathlib.Data.Sign.Defs

/-!
# Orientation of an ideal-tetrahedron shape

Core part of `QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.SignedTiling`
(`prop:thurston-volume-additivity`, bean `qou-volg`). A shape `z ∈ ℂ` with `Im z > 0` is a
positively oriented ideal tetrahedron, one with `Im z < 0` a negatively oriented one that
occupies the tetrahedron of shape `z̄`, and one with `Im z = 0` a flat one. This file
records the sign and the upper-half-plane representative; no analysis is used.
-/

namespace QOU.Core.IdealShapeOrientation

/-- The upper-half-plane representative of a shape: `z` if `Im z > 0`, else `z̄`. -/
noncomputable def upperShape (z : ℂ) : ℂ := if 0 < z.im then z else (starRingEnd ℂ) z

/-- The orientation sign of a shape: `+1`, `-1` or `0` (flat) as `Im z` is positive,
negative or zero. -/
noncomputable def shapeSign (z : ℂ) : ℝ := (SignType.sign z.im : ℝ)

/-- A non-flat shape has its representative in the upper half plane. -/
lemma upperShape_im_pos {z : ℂ} (hz : z.im ≠ 0) : 0 < (upperShape z).im := by
  unfold upperShape
  split_ifs with h
  · exact h
  · rw [Complex.conj_im]; exact neg_pos.2 (lt_of_le_of_ne (not_lt.1 h) hz)

end QOU.Core.IdealShapeOrientation
