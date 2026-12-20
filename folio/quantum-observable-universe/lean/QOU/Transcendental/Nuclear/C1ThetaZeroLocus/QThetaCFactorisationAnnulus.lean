import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCNeZeroOfPos
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 6 of 14: `qThetaC_factorisation_annulus`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qThetaC_factorisation_annulus
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **`θ_P` factorises over its zeros on any open annulus.**

`exists_finset_factorisation` with `V` the open annulus and `K` the closed one
around it; `qTheta_pos_of_pos` supplies the non-vanishing point the identity
theorem needs, so this carries no hypothesis beyond `0 < c < d`. -/
theorem qThetaC_factorisation_annulus (P : ℝ) (hP : 1 < P) (c d : ℝ) (hc : 0 < c) (hcd : c < d) :
    ∃ (S : Finset ℂ) (m : ℂ → ℕ) (g : ℂ → ℂ),
      AnalyticOnNhd ℂ g {z : ℂ | c < ‖z‖ ∧ ‖z‖ < d} ∧
      (∀ z : ℂ, c < ‖z‖ → ‖z‖ < d → g z ≠ 0) ∧
      (∀ a ∈ S, 0 < m a) ∧ (∀ a ∈ S, c < ‖a‖ ∧ ‖a‖ < d) ∧
      Set.EqOn (qThetaC P) (fun z => (∏ a ∈ S, (z - a) ^ (m a)) * g z)
        {z : ℂ | c < ‖z‖ ∧ ‖z‖ < d} := by
  set V : Set ℂ := {z : ℂ | c < ‖z‖ ∧ ‖z‖ < d} with hVdef
  set K : Set ℂ := closedBall (0:ℂ) d \ ball (0:ℂ) c with hKdef
  have hVopen : IsOpen V := isOpen_openAnnulus
  have hVconn : IsPreconnected V := isPreconnected_openAnnulus hc hcd
  -- the midpoint of the annulus on the positive real axis, where `θ_P > 0`
  have hmid0 : 0 < (c + d) / 2 := by linarith
  have hnormmid : ‖(((c + d) / 2 : ℝ) : ℂ)‖ = (c + d) / 2 := by
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos hmid0]
  have hmidV : (((c + d) / 2 : ℝ) : ℂ) ∈ V := by
    rw [hVdef]
    exact ⟨by rw [hnormmid]; linarith, by rw [hnormmid]; linarith⟩
  have hVne : V.Nonempty := ⟨_, hmidV⟩
  have hK : IsCompact K := (isCompact_closedBall _ _).diff isOpen_ball
  have hVK : V ⊆ K := by
    intro z hz
    rw [hVdef] at hz
    refine ⟨?_, ?_⟩
    · simpa [mem_closedBall, dist_zero_right] using hz.2.le
    · simp only [mem_ball, dist_zero_right, not_lt]
      exact hz.1.le
  have hK0 : K ⊆ ({(0:ℂ)}ᶜ) := by
    intro z hz h
    simp only [Set.mem_singleton_iff] at h
    have h2 := hz.2
    simp only [mem_ball, dist_zero_right, not_lt] at h2
    rw [h, norm_zero] at h2
    linarith
  have hf : AnalyticOnNhd ℂ (qThetaC P) K :=
    ((differentiableOn_qThetaC P hP).analyticOnNhd isOpen_compl_singleton).mono hK0
  have hfV : AnalyticOnNhd ℂ (qThetaC P) V := hf.mono hVK
  have hmidne : qThetaC P (((c + d) / 2 : ℝ) : ℂ) ≠ 0 :=
    qThetaC_ne_zero_of_pos P _ hP hmid0
  -- `θ_P` is not locally zero anywhere on `V`: it is nonzero at the midpoint,
  -- and `V` is connected, so the identity theorem forbids a zero neighbourhood
  have hord : ∀ u : V, meromorphicOrderAt (qThetaC P) u ≠ ⊤ := by
    rintro ⟨u, hu⟩ hcon
    rw [(hfV u hu).meromorphicOrderAt_eq, ENat.map_eq_top_iff, analyticOrderAt_eq_top] at hcon
    have := hfV.eqOn_zero_of_preconnected_of_eventuallyEq_zero hVconn hu hcon hmidV
    exact hmidne (by simpa using this)
  obtain ⟨S, m, g, hg, hgne, hmpos, hSV, hEq⟩ :=
    CircleIntegralFinsetSum.exists_finset_factorisation hVopen hVconn hVne hK hVK hf hord
  refine ⟨S, m, g, hg, fun z h1 h2 => hgne ⟨z, ?_⟩, hmpos, fun a ha => ?_, hEq⟩
  · rw [hVdef]; exact ⟨h1, h2⟩
  · have := hSV a ha; rw [hVdef] at this; exact this

end QOU.QBeta.C1Poles
