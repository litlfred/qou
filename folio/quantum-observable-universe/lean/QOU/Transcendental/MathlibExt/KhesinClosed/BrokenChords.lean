import QOU.Transcendental.MathlibExt.KhesinClosed.BrokenChords.AeDisjointBrokenChordProd
import MathlibExt.CurvePieces.Bent

/-!
# Broken chords with independent break points are disjoint

Two chords in `ℝ³`, from `u` to `v` and from `u'` to `v'`, are broken at the points `a + s b` and
`a + s' b`. If `s ≠ s'` and the ends of one chord differ from the ends of the other, then for almost
all `(a, b)` the two broken chords do not meet (`ae_disjoint_brokenChord`). Straight chords can
all meet at one point, for a set of ends of positive measure; see `KhesinCorrected`.

Archimedean step: T2 ae_disjoint_brokenChord proper affine subspace of `ℝ³` is a null set
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set

/-- **Broken chords.** If the two chords have different ends and `s ≠ s'`, then for almost all
`(a, b)` the chords broken at `a + s b` and `a + s' b` do not meet. -/
theorem ae_disjoint_brokenChord {u v u' v' : R3} (h1 : u ≠ u') (h2 : u ≠ v') (h3 : v ≠ u')
    (h4 : v ≠ v') {s s' : ℝ} (hs : s ≠ s') :
    ∀ᵐ p : R3 × R3, Disjoint (brokenChord u (p.1 + s • p.2) v)
      (brokenChord u' (p.1 + s' • p.2) v') := by
  have hdet : LinearMap.det (breakPoints s s') ≠ 0 := fun h0 =>
    (LinearMap.bot_lt_ker_of_det_eq_zero h0).ne'
      (LinearMap.ker_eq_bot.2 (breakPoints_injective hs))
  have h := ae_iff.1 (ae_disjoint_brokenChord_prod h1 h2 h3 h4)
  rw [Measure.volume_eq_prod] at h ⊢
  haveI : ((volume : Measure R3).prod (volume : Measure R3)).IsAddHaarMeasure :=
    Measure.prod.instIsAddHaarMeasure _ _
  have := Measure.addHaar_preimage_linearMap ((volume : Measure R3).prod volume) hdet
    {p | ¬ Disjoint (brokenChord u p.1 v) (brokenChord u' p.2 v')}
  rw [h, mul_zero] at this
  exact ae_iff.2 this

end MathlibExt.KhesinClosed
