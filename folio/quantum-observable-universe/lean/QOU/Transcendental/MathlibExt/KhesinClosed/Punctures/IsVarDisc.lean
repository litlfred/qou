import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.IsVarDir

/-!
# The winding number on a disc with finitely many punctures: `isVar_disc`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 isVar_disc
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- A map that is continuous on a disc does not wind along its boundary. -/
lemma isVar_disc {g : ℂ → Circle} {z : ℂ} {r : ℝ} (hr : 0 ≤ r)
    (hg : ContinuousOn g (Metric.closedBall z r)) : IsVar (fun s => g (ring z r s)) 0 1 0 := by
  have hm : ∀ p ∈ Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1, ring z (r * p.1) p.2 ∈ Metric.closedBall z r :=
    fun p hp => by
      rw [Metric.mem_closedBall, dist_eq_norm, norm_ring_sub (mul_nonneg hr hp.1.1)]
      exact mul_le_of_le_one_right hr hp.1.2
  have hc : ContinuousOn (fun p : ℝ × ℝ => g (ring z (r * p.1) p.2)) (Icc 0 1 ×ˢ Icc 0 1) :=
    hg.comp ((continuous_ring z).comp (f := fun p : ℝ × ℝ => (r * p.1, p.2))
      (by fun_prop)).continuousOn hm
  obtain ⟨w, hw⟩ := exists_isVar zero_le_one (hc.comp (f := fun s : ℝ => ((1 : ℝ), s))
    (by fun_prop) fun s hs => ⟨⟨zero_le_one, le_rfl⟩, hs⟩)
  have h0 : IsVar (fun s => g (ring z (r * 0) s)) 0 1 0 :=
    (IsVar.const (g z) 0 1).congr fun s _ => by simp [ring]
  have h1 := h0.deform zero_le_one (H := fun τ s => g (ring z (r * τ) s)) hc
    (fun τ _ => by beta_reduce; rw [ring_one]) hw
  have h2 := hw.congr (g := fun s => g (ring z r s)) fun s _ => by simp
  rwa [← h1] at h2

end MathlibExt.KhesinClosed
