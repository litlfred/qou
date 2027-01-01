import QOU.Transcendental.MathlibExt.KhesinClosed.OrbitNull.MeetsNullNear

/-!
# An orbit almost never meets a given curve

`g` is the flow of a field with a potential on a closed `3`-manifold, and `b` a piecewise `C¹`
curve. The points whose orbit meets the curve form a null set (`orbit_meets_null`): they are the
points `g_{-s} (b t)`, a Lipschitz image of a set of the plane.

Archimedean step: T2 orbit_meets_null Hausdorff dimension of a Lipschitz image
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M}
variable [IsManifold I ∞ M] [T2Space M] [CompactSpace M] {ξ : Field I M} {g : ℝ → M → M}

/-- **An orbit almost never meets a given curve.** -/
theorem orbit_meets_null (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g)
    {b : ℝ → M} {L : ℝ} (hb : PiecewiseC1 I b L) : ν (meets g b (Icc 0 L)) = 0 := by
  have e : ∀ (b : ℝ → M) (T : Set ℝ), meets g b T = {x | ∃ t ∈ T, ∃ s, g s x = b t} := by
    intro b T
    ext x
    exact ⟨fun ⟨s, t, ht, h⟩ => ⟨t, ht, s, h⟩, fun ⟨t, ht, s, h⟩ => ⟨s, t, ht, h⟩⟩
  rw [e]
  refine null_of_near (R := fun x p => ∃ s, g s x = p) (fun b a c hb t₀ ht => ?_) hb
  obtain ⟨U, hU, h0⟩ := meets_null_near h hν hg hb ht
  exact ⟨U, hU, by rw [← e]; exact h0⟩

end

end MathlibExt.KhesinClosed
