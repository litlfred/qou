import QOU.Transcendental.MathlibExt.KhesinClosed.ErrorMean
import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops
import QOU.Transcendental.MathlibExt.KhesinClosed.Families
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.BoxOrbitMean
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.EdgeFam

/-!
# The orbit box of a linking form, against the unit loops of the cone legs

Take a closed simply connected manifold and a linking form `K` with the inverse-square bound.
Close the unit orbit loops by the cone legs to two different points of a chart, and let `Λ` be
their linking number. Then the integral of `K(g_s x, g_t y)(ξ, ξ)` over `[0, T₁] × [0, T₂]`
differs from the orbit sum of `Λ` by at most `C (1 + T₁ + T₂)` in the mean (`box_error_mean`).

The linking numbers of the unit loops exist at every grid point for almost every pair. The edge
terms are linking integrals of an orbit family against a cone family, or of two cone families.
These families run near different points, so the edge terms have integrable bounds.

Archimedean step: T2 error_mean kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
  [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] [IsFiniteMeasure ν]

/-- **The orbit box is the orbit sum of the unit-loop linking numbers, up to `O(1 + T₁ + T₂)`
in the mean.** -/
theorem box_error_mean (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M}
    (hg : IsFlow ξ g) {G : Metric2 I M} (hG : IsMetric G) {K : Kernel I M}
    (hK : IsLinkingForm μ ν K) (hKb : HasInverseSquareBound G K) {z₁ z₂ : R3} (hz : z₁ ≠ z₂) :
    ∃ Λ : M × M → ℝ, Integrable Λ (ν.prod ν) ∧
      (∀ p, ∀ n : ℤ, Link μ (legLoop g (cone k ρ z₁) 1 p.1) (legLoop g (cone k ρ z₂) 1 p.2) n →
        Λ p = n) ∧
      ∃ C : ℝ, ∀ T : ℝ × ℝ, 0 ≤ T.1 → 0 ≤ T.2 →
        n1 (ν.prod ν) (fun p => boxInt K ξ g T p -
          orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ T p) ≤
          ENNReal.ofReal (C * (1 + T.1 + T.2)) := by
  obtain ⟨Λ, hΛi, hΛ, -⟩ := error_mean hk hρ hI hμ hν h hg 0 0 hz
  refine ⟨Λ, hΛi, hΛ, ?_⟩
  have hadd : ∀ s t x, g (s + t) x = g s (g t x) := flow_add_manifold h hg
  have pr := flow_pres h hν hg
  have gm : Measurable fun q : ℝ × M => g q.1 q.2 :=
    (continuous_flow_manifold h hν hg).measurable
  have hξ : SmoothField 0 ξ := fun x₀ => (h.smooth x₀).of_le (by simp)
  have hinj : k.symm z₁ ≠ k.symm z₂ := fun e => hz (by
    rw [← k.right_inv (x := z₁) (by rw [hk.target]; trivial), e,
      k.right_inv (by rw [hk.target]; trivial)])
  have f₁ := fam_leg hI hμ hν hk hρ h hg z₁
  have f₂ := fam_leg hI hμ hν hk hρ h hg z₂
  have cl : ∀ z (p : Icc (0 : ℝ) 1) x, legLoop g (cone k ρ z) p x 1 = legLoop g (cone k ρ z) p x
      0 :=
    fun z p x => legLoop_closed hg.zero (fun x => (isPath_cone hk hρ z x).1) _ _
  let e1 : Icc (0 : ℝ) 1 := ⟨1, right_mem_Icc.2 zero_le_one⟩
  have l₁ : ∀ x, IsLoop I (legLoop g (cone k ρ z₁) 1 x) := fun x => ⟨f₁.smooth e1 x, cl _ e1 x⟩
  have l₂ : ∀ x, IsLoop I (legLoop g (cone k ρ z₂) 1 x) := fun x => ⟨f₂.smooth e1 x, cl _ e1 x⟩
  have hlk := ae_link_grid hI hμ f₁ (cl z₁) f₂ (cl z₂) hinj pr e1 e1
  have o₁ := fam_orbit h hν hg (k.symm z₁)
  have o₂ := fam_orbit h hν hg (k.symm z₂)
  have c₁ := fam_cone_leg hI hμ hν hk hρ z₁
  have c₂ := fam_cone_leg hI hμ hν hk hρ z₂
  obtain ⟨ΦF, mF, bF, iF⟩ := exists_edge_bound hI hμ hν hG hKb hinj o₁ c₂ e1 ()
  obtain ⟨ΦG, mG, bG, iG⟩ := exists_edge_bound hI hμ hν hG hKb hinj c₁ o₂ () e1
  obtain ⟨ΦH, mH, bH, iH⟩ := exists_edge_bound hI hμ hν hG hKb hinj c₁ c₂ () ()
  exact box_orbit_mean hK hξ hg hadd gm pr l₁ l₂ hΛ hlk mF mG mH bF bG bH iF iG iH

end

end MathlibExt.KhesinClosed
