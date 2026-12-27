import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicLimit

/-!
# Khesin's Theorem 2.5

Khesin's Theorem 2.5 on closed simply connected `3`-manifolds (`khesin_theorem_2_5`): the linking
numbers of long orbits of a field without divergence, closed by short paths and divided by the
product of the times, converge in the mean to one integrable function, whose integral is the
helicity. There is a system of paths for which almost all pairs of closed orbits have a linking
number. Shortest geodesics of every Riemannian metric give the same limit, if almost all pairs of
the orbits that they close have a linking number.

Source: B. Khesin, *Topological fluid dynamics*, Theorem 2.5. The condition for geodesics is not in
the source; `KhesinCorrected` says why it is needed.

Archimedean step: T3 the mean ergodic theorem
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

universe u

theorem khesin_metric {H : Type*} [TopologicalSpace H]
    {I : ModelWithCorners ℝ KhesinCorrected.E3 H} {M : Type u} [MetricSpace M] [ChartedSpace H M]
    [IsManifold I ∞ M] [CompactSpace M] [SimplyConnectedSpace M] [MeasurableSpace M]
    [BorelSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) :
    KhesinTheorem25 I M := by
  intro μ ν ξ g hs
  have h : IsFieldOn I μ ξ := ⟨hs.volume, hs.smooth, hs.potential, hI⟩
  haveI := isFiniteMeasure_volume hI hs.volume hs.measure
  obtain ⟨k, ρ, A, B, Q, hk, hρ, hp, hQ, hQi, hex, hlim⟩ := exists_mid_limit h hs.measure hs.flow
  have hiff := fun {c : M → M → ℝ → M} (hc : ∀ x y, IsPath I (c x y) x y) {T : ℝ × ℝ}
      (hT : 0 < T.1 ∧ 0 < T.2) => orbitLinking_iff (T := T) h hs.flow hc hT.1 hT.2
  refine ⟨Q, hQ, hQi, ⟨midPath k ρ A B, hp, ?_, fun N hN => ?_⟩, fun G c hG hc N hN => ?_⟩
  · filter_upwards [hex, large_pos] with T h1 hT
    filter_upwards [h1] with p ⟨n, hn⟩ using ⟨n, (hiff hp.path hT p n).2 hn⟩
  · obtain ⟨h1, h2⟩ := hlim (fun T p => (N T p : ℝ)) (by
      filter_upwards [hN, large_pos] with T h1 hT
      filter_upwards [h1] with p hp' n hn
      exact congrArg _ (Link.unique hI hs.volume (isLoop_orbit h hs.flow hp.path hT.2 _)
        ((hiff hp.path hT p _).1 hp') hn))
    exact ⟨h1, h2⟩
  · obtain ⟨h1, h2⟩ := geodesic_limit hk hρ hs.measure h hs.flow hG hc hQ hex hlim
      (N' := fun T p => (N T p : ℝ)) (by
        filter_upwards [hN, large_pos] with T h1 hT
        filter_upwards [h1] with p hp'
        exact ⟨N T p, (hiff hc.path hT p _).1 hp', rfl⟩)
    exact ⟨h1, h2⟩

/-- **Khesin's Theorem 2.5** on every closed simply connected `3`-manifold. -/
theorem khesin_theorem_2_5 : KhesinTheorem25Closed := by
  intro H M _ I _ _ _ _ _ _ _ _ hI
  haveI : TopologicalSpace.MetrizableSpace M := Manifold.metrizableSpace I M
  letI := TopologicalSpace.metrizableSpaceMetric M
  exact khesin_metric hI

end MathlibExt.KhesinClosed
