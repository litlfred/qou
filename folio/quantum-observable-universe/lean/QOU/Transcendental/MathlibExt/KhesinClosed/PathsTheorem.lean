import QOU.Transcendental.MathlibExt.KhesinClosed.UnitLimit
import QOU.Transcendental.MathlibExt.KhesinClosed.Translate
import Mathlib.Geometry.Manifold.Metrizable

/-!
# Khesin's Theorem 2.5 for suitable paths

On a closed simply connected `3`-manifold there is a system of paths of bounded length for which
almost all pairs of long closed orbits have a linking number, and these numbers, divided by the
product of the times, converge in `L¹` to a function with integral `∫ α(ξ)` (`khesin_paths`).

Archimedean step: T3 the mean ergodic theorem
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- **Khesin's Theorem 2.5 for suitable paths**: the part of `KhesinTheorem25` without geodesics. -/
def KhesinPaths {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ KhesinCorrected.E3 H)
    (M : Type*) [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] : Prop :=
  ∀ (μ : ThreeForm I M) (ν : Measure M) (ξ : Field I M) (g : ℝ → M → M), IsSetting μ ν ξ g →
    ∃ lam : M × M → ℝ, Integrable lam (ν.prod ν) ∧
      (∀ α, IsPotential μ ξ α → ∫ p, lam p ∂(ν.prod ν) = ∫ x, α x (ξ x) ∂ν) ∧
      ∃ c : M → M → ℝ → M, IsPathSystem I c ∧ HasLinkingNumbers μ ν g c ∧ LinkingLimit μ ν g c lam

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {ξ : Field I M} {g : ℝ → M → M}

lemma piecewise_orb (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) (p : ℝ) (x : M) :
    PiecewiseC1 I (orb g p x) 1 := by
  have h1 : ContDiff ℝ 1 fun t : ℝ => p * t := by fun_prop
  exact ⟨∅, fun s t _ _ _ _ => (((isCurve_flow hg x).contMDiff h.smooth h.interior).comp
    h1.contMDiff).contMDiffOn⟩

lemma isLoop_orbit (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) {c : M → M → ℝ → M}
    (hc : ∀ x y, IsPath I (c x y) x y) {T : ℝ} (hT : 0 < T) (x : M) :
    IsLoop I (unitOrbit g c T x) := isLoop_unitOrbit hg.zero hc hT (piecewise_orb h hg _ _)

/-- The linking number of closed orbits, in unit time. -/
lemma orbitLinking_iff (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) {c : M → M → ℝ → M}
    (hc : ∀ x y, IsPath I (c x y) x y) {T : ℝ × ℝ} (h₁ : 0 < T.1) (h₂ : 0 < T.2) (p : M × M)
    (n : ℤ) : OrbitLinking μ g c T p n ↔
      Link μ (unitOrbit g c T.1 p.1) (unitOrbit g c T.2 p.2) n :=
  isLinkingNumber_iff (by linarith) (by linarith) (isLoop_orbit h hg hc h₁ _)
    (isLoop_orbit h hg hc h₂ _)

lemma large_pos : ∀ᶠ T : ℝ × ℝ in large, 0 < T.1 ∧ 0 < T.2 := by
  have : ∀ᶠ T : ℝ × ℝ in atTop ×ˢ atTop, 0 < T.1 ∧ 0 < T.2 :=
    (eventually_gt_atTop 0).prod_mk (eventually_gt_atTop 0)
  exact this.filter_mono inf_le_left

theorem khesinPaths_metric [CompactSpace M] [SimplyConnectedSpace M] [MeasurableSpace M]
    [BorelSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) : KhesinPaths I M := by
  intro μ ν ξ g hs
  have h : IsFieldOn I μ ξ := ⟨hs.volume, hs.smooth, hs.potential, hI⟩
  haveI := isFiniteMeasure_volume hI hs.volume hs.measure
  obtain ⟨c, Q, hc, hQ, hQi, hex, hlim⟩ := exists_unit_limit h hs.measure hs.flow
  have hiff := fun {T : ℝ × ℝ} (hT : 0 < T.1 ∧ 0 < T.2) =>
    orbitLinking_iff (T := T) h hs.flow hc.path hT.1 hT.2
  refine ⟨Q, hQ, hQi, c, hc, ?_, fun N hN => ?_⟩
  · filter_upwards [hex, large_pos] with T h1 hT
    filter_upwards [h1] with p ⟨n, hn⟩ using ⟨n, (hiff hT p n).2 hn⟩
  · obtain ⟨h1, h2⟩ := hlim (fun T p => (N T p : ℝ)) (by
      filter_upwards [hN, large_pos] with T h1 hT
      filter_upwards [h1] with p hp n hn
      exact congrArg _ (Link.unique hI hs.volume (isLoop_orbit h hs.flow hc.path hT.2 _)
        ((hiff hT p _).1 hp) hn))
    exact ⟨h1, h2⟩

end

/-- **Khesin's Theorem 2.5 for suitable paths**, on every closed simply connected `3`-manifold. -/
theorem khesin_paths : OnClosed fun _ M _ I _ _ _ => KhesinPaths I M := by
  intro H M _ I _ _ _ _ _ _ _ _ hI
  haveI : TopologicalSpace.MetrizableSpace M := Manifold.metrizableSpace I M
  letI := TopologicalSpace.metrizableSpaceMetric M
  exact khesinPaths_metric hI

end

end MathlibExt.KhesinClosed

