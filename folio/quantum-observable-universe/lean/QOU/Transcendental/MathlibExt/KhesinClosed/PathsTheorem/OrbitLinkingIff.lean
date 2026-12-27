import QOU.Transcendental.MathlibExt.KhesinClosed.PathsTheorem.IsLoopOrbit

/-!
# Khesin's Theorem 2.5 for suitable paths: `orbitLinking_iff`

One step towards `khesin_paths`; see `PathsTheorem.lean`.

Archimedean step: T3 orbitLinking_iff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {ξ : Field I M} {g : ℝ → M → M}

/-- The linking number of closed orbits, in unit time. -/
lemma orbitLinking_iff (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) {c : M → M → ℝ → M}
    (hc : ∀ x y, IsPath I (c x y) x y) {T : ℝ × ℝ} (h₁ : 0 < T.1) (h₂ : 0 < T.2) (p : M × M)
    (n : ℤ) : OrbitLinking μ g c T p n ↔
      Link μ (unitOrbit g c T.1 p.1) (unitOrbit g c T.2 p.2) n :=
  isLinkingNumber_iff (by linarith) (by linarith) (isLoop_orbit h hg hc h₁ _)
    (isLoop_orbit h hg hc h₂ _)

end

end

end MathlibExt.KhesinClosed
