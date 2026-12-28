import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothApproximation

/-!
# Discs in general position: `IsMove.isDisc`

One step towards `exists_crosses_all`; see `PerturbDisc.lean`.

Archimedean step: T2 IsMove.isDisc
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The disc `G` crosses the edge `γ` transversally, and not at the ends. -/
def Crosses (k : OpenPartialHomeomorph M R3) (γ : ℝ → R3) (G : ℂ → M) : Prop :=
  ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t ∈ Icc (0 : ℝ) 1, G w = k.symm (γ t) →
    t ∈ Ioo (0 : ℝ) 1 ∧ det3 (fderiv ℝ (fun z => k (G z)) w 1)
      (fderiv ℝ (fun z => k (G z)) w Complex.I) (derivWithin γ (Icc 0 1) t) ≠ 0

/-- A family of moves of a disc, supported inside. -/
structure IsMove (I : ModelWithCorners ℝ KhesinCorrected.E3 H) (G : ℂ → M) (Γ : R3 → ℂ → M) :
    Prop where
  zero : ∀ w, Γ 0 w = G w
  smooth : ContMDiffOn 𝓘(ℝ, R3 × ℂ) I 1 (fun q : R3 × ℂ => Γ q.1 q.2)
    (univ ×ˢ Metric.ball 0 1)
  supp : ∃ K : Set ℂ, IsCompact K ∧ K ⊆ Metric.ball 0 1 ∧ ∀ p, ∀ w ∉ K, Γ p w = G w

lemma IsMove.isDisc {G : ℂ → M} {Γ : R3 → ℂ → M} (h : IsMove I G Γ) (hG : IsDisc I G) (p : R3) :
    IsDisc I (Γ p) ∧ ∀ w ∉ Metric.ball (0 : ℂ) 1, Γ p w = G w := by
  obtain ⟨K, hK, hKb, hs⟩ := h.supp
  have h1 : ∀ w ∉ Metric.ball (0 : ℂ) 1, Γ p w = G w := fun w hw => hs p w fun h => hw (hKb h)
  have h2 : ContMDiffOn 𝓘(ℝ, ℂ) I 1 (Γ p) (Metric.ball 0 1) := by
    have h3 : ContMDiff 𝓘(ℝ, ℂ) 𝓘(ℝ, R3 × ℂ) 1 fun w : ℂ => (p, w) :=
      contMDiff_iff_contDiff.2 (contDiff_const.prodMk contDiff_id)
    exact h.smooth.comp h3.contMDiffOn fun w hw => ⟨mem_univ _, hw⟩
  refine ⟨⟨fun w hw => ?_, h2, ?_⟩, h1⟩
  · by_cases hwb : w ∈ Metric.ball (0 : ℂ) 1
    · exact (h2.continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds hwb)).continuousWithinAt
    · have h4 : Γ p =ᶠ[𝓝 w] G := by
        filter_upwards [hK.isClosed.isOpen_compl.mem_nhds fun h => hwb (hKb h)] with z hz
          using hs p z hz
      exact (hG.cont w hw).congr_of_eventuallyEq (h4.filter_mono nhdsWithin_le_nhds)
        h4.eq_of_nhds
  · obtain ⟨C, hC, hCd⟩ := hG.bdry
    refine ⟨C, hC, fun s hs' => ?_⟩
    have h5 : (fun s => Γ p (ring 0 1 s)) = fun s => G (ring 0 1 s) := funext fun s =>
      h1 _ fun h => by
        have h6 := norm_ring_sub (z := 0) zero_le_one s
        rw [sub_zero] at h6
        exact (mem_ball_zero_iff.1 h).ne h6
    rw [h5]; exact hCd s hs'

end MathlibExt.KhesinClosed
