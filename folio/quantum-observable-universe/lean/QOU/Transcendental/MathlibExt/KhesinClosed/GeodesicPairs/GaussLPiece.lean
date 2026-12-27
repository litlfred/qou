import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPairs.GaussZeroRight

/-!
# The absolute Gauss integral of two shortest geodesics: `gaussL_piece`

One step towards `absGauss_geodesics`; see `GeodesicPairs.lean`.

Archimedean step: T2 gaussL_piece
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M}

omit [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M] in
/-- The integral over a piece of a curve, by the time of the curve. -/
lemma gaussL_piece {k : OpenPartialHomeomorph M R3} {c' : ℝ → M} {a b : ℝ} (hab : a < b) (x : M)
    (w : R3) : gaussL k (piece c' a b) x w =
      ∫⁻ t in Icc a b, ‖gauss (k x) (k (c' t)) w (deriv (fun t => k (c' t)) t)‖ₑ := by
  have hba : 0 < b - a := sub_pos.2 hab
  have h2 := lintegral_affine (k := k) (homog_gauss_right k x w) c' (α := b - a) (β := a) hba.ne'
    (Icc a b)
  rw [← h2]
  have h3 : (fun t => (b - a) * t + a) ⁻¹' Icc a b = Icc 0 1 := by
    ext t
    rw [mem_preimage, mem_Icc, mem_Icc, le_add_iff_nonneg_left, mul_nonneg_iff_of_pos_left hba,
      ← le_sub_iff_add_le, mul_le_iff_le_one_right hba]
  rw [h3, gaussL, lineL]
  have h4 : piece c' a b = fun t => c' ((b - a) * t + a) := funext fun t => by
    rw [piece]; congr 1; ring
  rw [h4]

end

end MathlibExt.KhesinClosed
