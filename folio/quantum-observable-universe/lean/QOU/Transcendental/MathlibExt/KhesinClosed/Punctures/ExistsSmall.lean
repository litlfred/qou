import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.ExistsFill

/-!
# The winding number on a disc with finitely many punctures: `exists_small`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 exists_small
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma exists_small {Z : Finset ℂ} {z : ℂ} (hz : z ∈ Metric.ball (0 : ℂ) 1) (hzZ : z ∉ Z) :
    ∀ᶠ r : ℝ in 𝓝[>] 0, 0 < r ∧ Metric.closedBall z r ⊆ Metric.ball 0 1 ∧
      ∀ w ∈ Metric.closedBall z r, w ∉ Z := by
  have h1 : (Metric.ball (0 : ℂ) 1 ∩ (Z : Set ℂ)ᶜ) ∈ 𝓝 z :=
    (Metric.isOpen_ball.inter Z.finite_toSet.isClosed.isOpen_compl).mem_nhds ⟨hz, hzZ⟩
  obtain ⟨ε, hε, h2⟩ := Metric.mem_nhds_iff.1 h1
  filter_upwards [Ioo_mem_nhdsGT hε] with r hr
  have h3 := (Metric.closedBall_subset_ball hr.2).trans h2
  exact ⟨hr.1, h3.trans inter_subset_left, fun w hw => (h3 hw).2⟩

end MathlibExt.KhesinClosed
