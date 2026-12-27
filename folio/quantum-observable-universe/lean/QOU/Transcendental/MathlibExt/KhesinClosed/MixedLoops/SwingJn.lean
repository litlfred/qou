import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops.TurnJHomog

/-!
# The loops of an orbit that is closed by a shortest geodesic: `swing_jn`

One step towards `mix_err`; see `MixedLoops.lean`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

lemma swing_jn {M : Type*} [TopologicalSpace M] (k : OpenPartialHomeomorph M R3) (r : ℝ)
    (a b : ℝ → M) (q : R3) : swing k r (jn a b) q = swing k r a q + swing k r b q := by
  have hF : Homog fun (x : M) (v : R3) => (chartCBall k (r + 1)).indicator (fun x =>
      turnJ (k x - q) v) x := fun x c v => by
    by_cases h : x ∈ chartCBall k (r + 1)
    · simp only [indicator_of_mem h]; exact turnJ_homog _ _ _
    · simp only [indicator_of_notMem h, mul_zero]
  exact lineL_jn hF a b

end

end MathlibExt.KhesinClosed
