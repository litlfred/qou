import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.SquareSplit
import QOU.Transcendental.MathlibExt.KhesinClosed.Translate
import MathlibExt.CurvePieces.OrbitLoops

/-!
# The kernel integral over two linked loops

A linking form integrates to the linking number over two disjoint loops run through in unit time
(`kI_link`). For the loops of the theorem, an orbit for unit time closed by paths to a fixed point,
the nine-part split then writes the linking number through the kernel integrals over the orbit
pieces and the paths (`link_legLoop`). The terms in the paths are differences in the start point,
so they telescope along an orbit.

Archimedean step: T1 the linking integral of a linking form
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  {μ : ThreeForm I M} {ν : Measure M} {K : Kernel I M}

/-- **A linking form integrates to the linking number over two loops.** -/
lemma kI_link (hK : IsLinkingForm μ ν K) {a b : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) {n : ℤ}
    (hl : Link μ a b n) : IntegrableOn (kint K a b) usq ∧ kI K a b = n := by
  have ha' : IsLoop I fun s => a (1 * s) := by simpa only [one_mul] using ha
  have hb' : IsLoop I fun s => b (1 * s) := by simpa only [one_mul] using hb
  have hn : IsLinkingNumber μ a 1 b 1 n :=
    (isLinkingNumber_iff one_pos one_pos ha' hb').2 (by simpa only [one_mul] using hl)
  exact hK.linking a b 1 1 n one_pos one_pos ha.closed hb.closed ha.piecewise hb.piecewise hn

/-- **The linking number of two closed unit orbits in nine parts.** -/
lemma link_legLoop (hK : IsLinkingForm μ ν K) {g : ℝ → M → M} {C₁ C₂ : M → ℝ → M} {x y : M}
    (h₁ : IsLoop I (legLoop g C₁ 1 x)) (h₂ : IsLoop I (legLoop g C₂ 1 y)) {n : ℤ}
    (hl : Link μ (legLoop g C₁ 1 x) (legLoop g C₂ 1 y) n) :
    (n : ℝ) = kI K (orb g 1 x) (orb g 1 y) +
      (kI K (orb g 1 x) (C₂ (g 1 y)) - kI K (orb g 1 x) (C₂ y)) +
      (kI K (C₁ (g 1 x)) (orb g 1 y) - kI K (C₁ x) (orb g 1 y)) +
      (kI K (C₁ (g 1 x)) (C₂ (g 1 y)) - kI K (C₁ (g 1 x)) (C₂ y) - kI K (C₁ x) (C₂ (g 1 y)) +
        kI K (C₁ x) (C₂ y)) := by
  obtain ⟨hi, e⟩ := kI_link hK h₁ h₂ hl
  rw [← e]
  exact kI_loop_loop hi

end

end MathlibExt.KhesinClosed
