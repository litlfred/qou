import QOU.Transcendental.MathlibExt.LiouvilleThird.FiniteInterOfLocallyIsolated
import QOU.Transcendental.MathlibExt.EllipticDivisorDegree
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# `LiouvilleThird`, step 2 of 4: `exists_clean_radius`

Split from `QOU.Transcendental.MathlibExt.LiouvilleThird` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_clean_radius
-/

open Filter Topology Complex Metric
namespace LiouvilleThird

/-- **A clean radius.** If `g` is meromorphic with finite order at every point
of `ℂ*` and `‖p‖ > 1`, there is `ρ ∈ (1, ‖p‖)` such that `g` is analytic and
nonzero on both circles `|w| = ρ` and `|w| = ‖p‖ ρ`. -/
theorem exists_clean_radius {g : ℂ → ℂ} {p : ℂ} (hp : 1 < ‖p‖)
    (hmero : ∀ w, w ≠ 0 → MeromorphicAt g w)
    (hord : ∀ w, w ≠ 0 → meromorphicOrderAt g w ≠ ⊤) :
    ∃ ρ : ℝ, 1 < ρ ∧ ρ < ‖p‖ ∧
      ∀ z, (‖z‖ = ρ ∨ ‖z‖ = ‖p‖ * ρ) → AnalyticAt ℂ g z ∧ g z ≠ 0 := by
  set B : Set ℂ := {w | ¬ (AnalyticAt ℂ g w ∧ g w ≠ 0)} with hB
  set K : Set ℂ := closedBall (0 : ℂ) (‖p‖ ^ 2) \ ball (0 : ℂ) 1 with hKdef
  have hK : IsCompact K := (isCompact_closedBall _ _).diff isOpen_ball
  have hK0 : ∀ x ∈ K, x ≠ 0 := by
    intro x hx h
    have := hx.2; rw [h] at this; simp at this
  have hloc : ∀ x ∈ K, ∀ᶠ z in 𝓝[≠] x, z ∉ B := by
    intro x hx
    have hx0 := hK0 x hx
    filter_upwards [(hmero x hx0).eventually_analyticAt,
      ((meromorphicOrderAt_ne_top_iff_eventually_ne_zero (hmero x hx0)).mp (hord x hx0))]
      with z h1 h2
    simp only [hB, Set.mem_setOf_eq, not_not]
    exact ⟨h1, h2⟩
  have hfin : (K ∩ B).Finite := finite_inter_of_locally_isolated hK hloc
  set F : Set ℝ := (fun w : ℂ => ‖w‖) '' (K ∩ B) with hF
  have hFfin : F.Finite := hfin.image _
  have hp0 : 0 < ‖p‖ := by linarith
  set X : Set ℝ := F ∪ (fun r => r / ‖p‖) '' F with hX
  have hXfin : X.Finite := hFfin.union (hFfin.image _)
  obtain ⟨ρ, hρI, hρX⟩ := ((Set.Ioo_infinite hp).diff hXfin).nonempty
  refine ⟨ρ, hρI.1, hρI.2, ?_⟩
  intro z hz
  by_contra hbad
  have hzB : z ∈ B := hbad
  have hzK : z ∈ K := by
    rcases hz with hz | hz
    · refine ⟨?_, ?_⟩
      · rw [mem_closedBall, dist_zero_right, hz]; nlinarith [hρI.2]
      · rw [mem_ball, dist_zero_right, hz]; linarith [hρI.1]
    · refine ⟨?_, ?_⟩
      · rw [mem_closedBall, dist_zero_right, hz, sq]
        exact mul_le_mul_of_nonneg_left hρI.2.le hp0.le
      · rw [mem_ball, dist_zero_right, hz]; nlinarith [hρI.1]
  have hnF : ‖z‖ ∈ F := ⟨z, ⟨hzK, hzB⟩, rfl⟩
  apply hρX
  rcases hz with hz | hz
  · exact Or.inl (hz ▸ hnF)
  · refine Or.inr ⟨‖z‖, hnF, ?_⟩
    simp only [hz]; field_simp
end LiouvilleThird
