import QOU.Core.FiveTwoShapeCubicRoots
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

/-!
# The sum over the shape roots of `5₂` has one term

`volFiveTwoBloch` is three times the sum of `D(z)` over the roots of `z³ − z² + 1` in the upper
half plane. If `z ≠ w` were two such roots, then `z, w, z̄` and `z, w, w̄` would be two triples of
different roots, both with sum `1`, so `z̄ = w̄`. So there is one term.

Archimedean step: T3 volFiveTwoBloch_eq
-/

namespace QOU.Transcendental.VolumeTriple

open QOU.Core.FiveTwoShapeCubicRoots BlochWignerLobachevsky

/-- **`volFiveTwoBloch = 3 D(z)`** for every root `z` of the cubic in the upper half plane. -/
theorem volFiveTwoBloch_eq {z : ℂ} (hz : QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic z = 0)
    (h : 0 < z.im) : Volumes.volFiveTwoBloch = 3 * BlochWigner_lob z := by
  have hconj {w : ℂ} (hw : QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic w = 0) :
      QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic (starRingEnd ℂ w) = 0 := by
    have := congrArg (starRingEnd ℂ) hw
    simpa [QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic] using this
  have hne {u w : ℂ} (hu : 0 < u.im) (hw : 0 < w.im) : u ≠ starRingEnd ℂ w := by
    intro e
    have := congrArg Complex.im e
    rw [Complex.conj_im] at this
    linarith
  have huniq {w : ℂ} (hw : QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic w = 0) (h' : 0 < w.im) :
      w = z := by
    by_contra hwz
    have e₁ := add_add_eq_one hw hz (hconj hz) hwz (hne h' h) (hne h h)
    have e₂ := add_add_eq_one hw hz (hconj hw) hwz (hne h' h') (hne h h')
    exact hwz ((starRingEnd ℂ).injective (by linear_combination e₂ - e₁))
  have hp : Volumes.fiveTwoShapeCubic ≠ 0 := by
    intro e
    have := congrArg (Polynomial.eval 0) e
    simp [Volumes.fiveTwoShapeCubic] at this
  have hs : (Volumes.fiveTwoShapeCubic.aroots ℂ).toFinset.filter (fun w => 0 < w.im) = {z} := by
    ext w
    have hr : w ∈ Volumes.fiveTwoShapeCubic.aroots ℂ ↔
        QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic w = 0 := by
      rw [Polynomial.mem_aroots]
      refine (and_iff_right hp).trans ?_
      simp [Volumes.fiveTwoShapeCubic, QOU.Core.FiveTwoSaddleCubic.fiveTwoShapeCubic]
    rw [Finset.mem_filter, Multiset.mem_toFinset, hr, Finset.mem_singleton]
    exact ⟨fun ⟨a, b⟩ => huniq a b, fun e => e ▸ ⟨hz, h⟩⟩
  rw [Volumes.volFiveTwoBloch, hs, Finset.sum_singleton]

end QOU.Transcendental.VolumeTriple
