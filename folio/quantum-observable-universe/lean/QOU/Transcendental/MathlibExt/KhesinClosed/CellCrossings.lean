import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign

/-!
# The boundary of a small cell and a disc

`MCross μ G e L X`: the curve `e : [0, L] → M` crosses the disc `G` exactly in `X`, transversally.
The signs of the crossings are taken with the volume form `μ`. Let the four edges of a cell lie in
one chart `k` with the sign `σ`. Then the winding number of the boundary of the cell along the
boundary of the disc is `σ` times the number of crossings of the first two edges, minus that of the
last two (`windingNo_cell`).

Archimedean step: T2 linking number as an intersection number
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The value of `μ` on three vectors, written in the model space. -/
def triple (μ : ThreeForm I M) (x : M) (a b c : KhesinCorrected.E3) : ℝ :=
  (μ x : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c]

/-- The sign of the crossing of the disc `G` at `w` with the curve `e` at the time `t`. -/
noncomputable def edgeSign (μ : ThreeForm I M) (G : ℂ → M) (e : ℝ → M) (w : ℂ) (t : ℝ) :
    SignType :=
  SignType.sign (triple μ (G w) (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ))
    (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I) (vel (I := I) e t))

/-- The curve `e : [0, L] → M` crosses the disc `G` exactly in `X`, transversally. -/
structure MCross (μ : ThreeForm I M) (G : ℂ → M) (e : ℝ → M) (L : ℝ) (X : Finset (ℂ × ℝ)) :
    Prop where
  mem : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t ∈ Icc 0 L, G w = e t ↔ (w, t) ∈ X
  inner : ∀ p ∈ X, p.1 ∈ Metric.ball (0 : ℂ) 1 ∧ p.2 ∈ Ioo 0 L
  diff : ∀ p ∈ X, MDifferentiableAt 𝓘(ℝ, ℝ) I e p.2
  sign : ∀ p ∈ X, edgeSign μ G e p.1 p.2 ≠ 0

/-- The number of the crossings `X`, with signs. -/
noncomputable def mSum (μ : ThreeForm I M) (G : ℂ → M) (e : ℝ → M) (X : Finset (ℂ × ℝ)) : ℤ :=
  ∑ p ∈ X, (edgeSign μ G e p.1 p.2 : ℤ)

/-- The set of crossings is determined by the curve and the disc. -/
lemma MCross.unique {μ : ThreeForm I M} {G : ℂ → M} {e : ℝ → M} {L : ℝ} {X X' : Finset (ℂ × ℝ)}
    (h : MCross μ G e L X) (h' : MCross μ G e L X') : X = X' := by
  have key : ∀ {X X' : Finset (ℂ × ℝ)}, MCross μ G e L X → MCross μ G e L X' → X ⊆ X' :=
    fun {X X'} h h' p hp => by
      have h1 := Metric.ball_subset_closedBall (h.inner p hp).1
      have h2 := Ioo_subset_Icc_self (h.inner p hp).2
      exact (h'.mem p.1 h1 p.2 h2).1 ((h.mem p.1 h1 p.2 h2).2 hp)
  exact (key h h').antisymm (key h' h)

/-- The sign of a crossing, in the chart. -/
lemma edgeSign_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {μ : ThreeForm I M}
    {σ : SignType} (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ) {G : ℂ → M} {e : ℝ → M}
    {w : ℂ} {t : ℝ} (hG : MDifferentiableAt 𝓘(ℝ, ℂ) I G w) (he : MDifferentiableAt 𝓘(ℝ, ℝ) I e t)
    (h : G w = e t) (hx : G w ∈ k.source) :
    edgeSign μ G e w t = chartSign k G (fun s => k (e s)) w t * σ := by
  have hG' : ∀ v : ℂ, mfderiv I 𝓘(ℝ, R3) k (G w) (mfderiv 𝓘(ℝ, ℂ) I G w v) =
      fderiv ℝ (fun z => k (G z)) w v := fun v => by
    have h1 := mfderiv_comp w (hk.mdiff hx) hG
    have h2 := congrArg (fun T => T v) h1
    rw [← mfderiv_eq_fderiv]
    exact h2.symm
  have key : ∀ y (hy : y = e t) (hyk : y ∈ k.source),
      (mfderiv I 𝓘(ℝ, R3) k y : KhesinCorrected.E3 →L[ℝ] R3) (vel (I := I) e t) =
        deriv (fun s => k (e s)) t := by
    rintro y rfl hyk
    have h1 := mfderiv_comp t (hk.mdiff hyk) he
    have h2 := congrArg (fun T => T (1 : ℝ)) h1
    have h3 : deriv (fun s => k (e s)) t = fderiv ℝ (fun s => k (e s)) t 1 := rfl
    rw [h3, ← mfderiv_eq_fderiv]
    exact h2.symm
  have h3 := form_eq hk μ hx (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ)) (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I)
    (vel (I := I) e t : KhesinCorrected.E3)
  rw [hG', hG'] at h3
  have h4 : triple μ (G w) (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ)) (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I)
      (vel (I := I) e t) = det3 (fderiv ℝ (fun z => k (G z)) w 1)
        (fderiv ℝ (fun z => k (G z)) w Complex.I) (deriv (fun s => k (e s)) t) *
          chartDensity μ k (k (G w)) := by
    rw [← key _ h hx]
    exact h3
  rw [edgeSign, h4, sign_mul, hσ, chartSign]

section

variable {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {μ : ThreeForm I M}
  {σ : SignType} (hσ0 : σ ≠ 0) (hσ : ∀ z, SignType.sign (chartDensity μ k z) = σ) {G : ℂ → M}
  (hG : ∀ w ∈ Metric.ball (0 : ℂ) 1, MDifferentiableAt 𝓘(ℝ, ℂ) I G w)

include hk hσ0 hσ hG

/-- Crossings of an edge that lies in the chart. -/
lemma MCross.chart {e : ℝ → M} {X : Finset (ℂ × ℝ)} (h : MCross μ G e 1 X)
    (hs : ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) :
    CrossesAt k G 1 (fun t => k (e t)) X ∧
      crossSum k G (fun t => k (e t)) X = σ * mSum μ G e X := by
  have key : ∀ p ∈ X, edgeSign μ G e p.1 p.2 = chartSign k G (fun s => k (e s)) p.1 p.2 * σ :=
    fun p hp => by
      have h1 := Ioo_subset_Icc_self (h.inner p hp).2
      have h2 := (h.mem p.1 (Metric.ball_subset_closedBall (h.inner p hp).1) p.2 h1).2 hp
      exact edgeSign_eq hk hσ (hG _ (h.inner p hp).1) (h.diff p hp) h2 (h2 ▸ hs _ h1)
  refine ⟨⟨fun w hw t ht => ?_, h.inner, fun p hp => ?_, fun p hp h1 => ?_⟩, ?_⟩
  · rw [k.left_inv (hs t ht)]; exact h.mem w hw t ht
  · have h1 := hs _ (Ioo_subset_Icc_self (h.inner p hp).2)
    exact mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff h1).comp p.2 (h.diff p hp))
  · exact h.sign p hp (by rw [key p hp, h1, zero_mul])
  · rw [crossSum, mSum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun p hp => ?_
    rw [key p hp]
    revert hσ0
    generalize chartSign k G (fun s => k (e s)) p.1 p.2 = τ
    cases σ <;> cases τ <;> decide

end

/-! ### The boundary of a cell -/

/-- The boundary of a cell: `e₁`, `e₂`, then `e₃` and `e₄` backwards. -/
noncomputable def cellLoop {Y : Type*} (e₁ e₂ e₃ e₄ : ℝ → Y) : ℝ → Y :=
  cat 1 e₁ (cat 1 e₂ (cat 1 (rev 1 e₃) (rev 1 e₄)))

/-- The end points of the edges of a cell. -/
structure CellEnds {Y : Type*} (e₁ e₂ e₃ e₄ : ℝ → Y) : Prop where
  h₁ : e₁ 1 = e₂ 0
  h₂ : e₂ 1 = e₃ 1
  h₃ : e₃ 0 = e₄ 1
  h₄ : e₄ 0 = e₁ 0

lemma closedCurve_cell {e₁ e₂ e₃ e₄ : ℝ → R3} (h₁ : Reg 1 e₁) (h₂ : Reg 1 e₂) (h₃ : Reg 1 e₃)
    (h₄ : Reg 1 e₄) (hc : CellEnds e₁ e₂ e₃ e₄) : ClosedCurve 4 (cellLoop e₁ e₂ e₃ e₄) := by
  have r3 : Reg (1 + 1) (cat 1 (rev 1 e₃) (rev 1 e₄)) :=
    Reg.cat zero_le_one zero_le_one h₃.rev h₄.rev (by simp [rev, hc.h₃])
  have r2 : Reg (1 + (1 + 1)) (cat 1 e₂ (cat 1 (rev 1 e₃) (rev 1 e₄))) :=
    Reg.cat zero_le_one (by norm_num) h₂ r3 (by
      rw [cat_of_lt one_pos, rev, sub_zero, hc.h₂])
  have r1 : Reg (1 + (1 + (1 + 1))) (cellLoop e₁ e₂ e₃ e₄) :=
    Reg.cat zero_le_one (by norm_num) h₁ r2 (by rw [cat_of_lt one_pos, hc.h₁])
  have e : (1 : ℝ) + (1 + (1 + 1)) = 4 := by norm_num
  rw [e] at r1
  refine r1.closedCurve (by norm_num) ?_
  rw [cellLoop, cat_of_ge (by norm_num), cat_of_ge (by norm_num), cat_of_ge (by norm_num),
    cat_of_lt one_pos, rev, ← hc.h₄]
  norm_num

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
    (hG1.contMDiffAt (Metric.isOpen_ball.mem_nhds hw)).mdifferentiableAt le_rfl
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
