import QOU.Transcendental.MathlibExt.KhesinClosed.CellCrossings.ClosedCurveCell

/-!
# The boundary of a small cell and a disc

`MCross μ G e L X`: the curve `e : [0, L] → M` crosses the disc `G` exactly in `X`, transversally.
The signs of the crossings are taken with the volume form `μ`. Let the four edges of a cell lie in
one chart `k` with the sign `σ`. Then the winding number of the boundary of the cell along the
boundary of the disc is `σ` times the number of crossings of the first two edges, minus that of the
last two (`windingNo_cell`).

Archimedean step: T2 windingNo_cell number as an intersection number
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [T2Space M]

/-- **The boundary of a cell and the boundary of a disc.** -/
theorem windingNo_cell {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {μ : ThreeForm I M} {σ : SignType} (hσ0 : σ ≠ 0)
    (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ) {G : ℂ → M}
    (hG : ContinuousOn G (Metric.closedBall 0 1))
    (hG1 : ContMDiffOn 𝓘(ℝ, ℂ) I 1 G (Metric.ball 0 1)) {e₁ e₂ e₃ e₄ : ℝ → M}
    (hc : CellEnds e₁ e₂ e₃ e₄)
    (hr : ∀ e ∈ ({e₁, e₂, e₃, e₄} : Set (ℝ → M)), Reg 1 (fun t => k (e t)) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) {X₁ X₂ X₃ X₄ : Finset (ℂ × ℝ)}
    (h₁ : MCross μ G e₁ 1 X₁) (h₂ : MCross μ G e₂ 1 X₂) (h₃ : MCross μ G e₃ 1 X₃)
    (h₄ : MCross μ G e₄ 1 X₄) :
    windingNo k 4 (cellLoop (fun t => k (e₁ t)) (fun t => k (e₂ t)) (fun t => k (e₃ t))
      (fun t => k (e₄ t))) (fun s => G (ring 0 1 s)) 1 =
        ((σ * (mSum μ G e₁ X₁ + mSum μ G e₂ X₂ - mSum μ G e₃ X₃ - mSum μ G e₄ X₄) : ℤ) : ℝ) := by
  have hGd : ∀ w ∈ Metric.ball (0 : ℂ) 1, MDifferentiableAt 𝓘(ℝ, ℂ) I G w := fun w hw =>
    (hG1.contMDiffAt (Metric.isOpen_ball.mem_nhds hw)).mdifferentiableAt one_ne_zero
  obtain ⟨r₁, s₁⟩ := hr e₁ (by simp)
  obtain ⟨r₂, s₂⟩ := hr e₂ (by simp)
  obtain ⟨r₃, s₃⟩ := hr e₃ (by simp)
  obtain ⟨r₄, s₄⟩ := hr e₄ (by simp)
  obtain ⟨c₁, n₁⟩ := h₁.chart hk hσ0 hσ hGd s₁
  obtain ⟨c₂, n₂⟩ := h₂.chart hk hσ0 hσ hGd s₂
  obtain ⟨c₃, n₃⟩ := h₃.chart hk hσ0 hσ hGd s₃
  obtain ⟨c₄, n₄⟩ := h₄.chart hk hσ0 hσ hGd s₄
  obtain ⟨Y₃, d₃, m₃⟩ := c₃.rev
  obtain ⟨Y₄, d₄, m₄⟩ := c₄.rev
  obtain ⟨Y₅, d₅, m₅⟩ := d₃.cat zero_le_one zero_le_one d₄
  obtain ⟨Y₆, d₆, m₆⟩ := c₂.cat zero_le_one (by norm_num) d₅
  obtain ⟨Y₇, d₇, m₇⟩ := c₁.cat zero_le_one (by norm_num) d₆
  have e : (1 : ℝ) + (1 + (1 + 1)) = 4 := by norm_num
  rw [e] at d₇
  have hcl := closedCurve_cell r₁ r₂ r₃ r₄ ⟨congrArg k hc.h₁, congrArg k hc.h₂, congrArg k hc.h₃,
    congrArg k hc.h₄⟩
  have hC : ContDiffOn ℝ 1 (fun z => k (G z)) (Metric.ball 0 1 ∩ G ⁻¹' k.source) := by
    refine contMDiffOn_iff_contDiffOn.1 (hk.smooth.comp (hG1.mono inter_subset_left) ?_)
    exact fun z hz => hz.2
  have key := windingNo_eq_crossings hk.target hcl hG hC d₇
  refine key.trans (congrArg _ (m₇.trans ?_))
  rw [m₆, m₅, m₃, m₄, n₁, n₂, n₃, n₄]
  ring

end MathlibExt.KhesinClosed
