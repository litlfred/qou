import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TendstoInChart
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ExistsLogOnBall
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.PuncturedConst
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartChange
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt
import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `LiWangRegulatorPeriods`, step 36 of 51: `exists_localForm`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 exists_localForm
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- Near every point off `S`, the section has the local form `C exp(N P/2πi)`. -/
theorem exists_localForm [T2Space M] [IsManifold 𝓘(ℂ) ∞ M] {S T : Set M} (hT : T.Finite) (hST : S ⊆ T)
    {N : ℕ} {l m : M → ℂ} {Φ : M → ℂ → ℂ} (hl : ∀ y ∉ S, DifferentiableAt ℂ (inChart y l) (chartPoint y))
    (hm : ∀ y ∉ S, DifferentiableAt ℂ (inChart y m) (chartPoint y)) (l0 : ∀ y ∉ S, l y ≠ 0) (m0 : ∀ y ∉ S,
        m y ≠ 0)
    (h : FlatOff T N l m Φ) {p : M} (hp : p ∉ S) : ∃ r q P C, LocalForm S T N l m Φ p r q P C := by
  have o1 : IsOpen (T \ {p})ᶜ := (hT.subset Set.diff_subset).isClosed.isOpen_compl
  have ht := tendsto_inChart p
  have e1 : ∀ᶠ w in 𝓝 (chartPoint p), w ∈ (chartAt ℂ p).target ∧ (chartAt ℂ p).symm w ∈ (T \ {p})ᶜ :=
    Filter.Eventually.and (p := fun w => w ∈ (chartAt ℂ p).target) ((chartAt ℂ p).open_target.mem_nhds
        (mem_chart_target ℂ p))
      (ht.eventually (o1.mem_nhds fun h => h.2 rfl))
  obtain ⟨r, hr, hb⟩ := Metric.eventually_nhds_iff_ball.1 e1
  have inj : ∀ w ∈ ball (chartPoint p) r, (chartAt ℂ p).symm w = p → w = chartPoint p := by
    intro w hw h
    rw [chartPoint, ← (chartAt ℂ p).right_inv (hb w hw).1, h]
  have offT : ∀ w ∈ ball (chartPoint p) r, w ≠ chartPoint p → (chartAt ℂ p).symm w ∉ T := fun w hw h1 h2 =>
    (hb w hw).2 ⟨h2, fun h3 => h1 (inj w hw h3)⟩
  have off : ∀ w ∈ ball (chartPoint p) r, (chartAt ℂ p).symm w ∉ S := by
    intro w hw
    by_cases h1 : w = chartPoint p
    · rw [h1, chartPoint, OpenPartialHomeomorph.left_inv _ (mem_chart_source ℂ _)]; exact hp
    · exact fun h2 => offT w hw h1 (hST h2)
  have dl : ∀ w ∈ ball (chartPoint p) r, DifferentiableAt ℂ (inChart p l) w := fun w hw => by
    obtain ⟨τ, h1⟩ := inChart_change p (hb w hw).1
    exact (h1 l _ (hl _ (off w hw)).hasDerivAt).differentiableAt
  have dm : ∀ w ∈ ball (chartPoint p) r, DifferentiableAt ℂ (inChart p m) w := fun w hw => by
    obtain ⟨τ, h1⟩ := inChart_change p (hb w hw).1
    exact (h1 m _ (hm _ (off w hw)).hasDerivAt).differentiableAt
  obtain ⟨q, hq⟩ := exists_log_on_ball hr (fun w hw => (dm w hw).differentiableWithinAt) fun w hw => m0 _
      (off w hw)
  have dq : DifferentiableOn ℂ q (ball (chartPoint p) r) := fun w hw =>
      (hq w hw).1.differentiableAt.differentiableWithinAt
  have dl' : DifferentiableOn ℂ (inChart p l) (ball (chartPoint p) r) := fun w hw =>
      (dl w hw).differentiableWithinAt
  obtain ⟨P, hP⟩ := exists_primitive (dq.mul ((dl'.deriv isOpen_ball).div dl' fun w hw => l0 _ (off w hw)))
  -- `Φ exp(-N P/2πi)` is locally constant off `T`
  let F : M → ℂ := fun x => Φ x (q (chartAt ℂ p x))
  let G : ℂ → ℂ := fun w => inChart p F w * exp (-(N * P w / (2 * Real.pi * I)))
  have hG : ∀ w ∈ ball (chartPoint p) r, (chartAt ℂ p).symm w ∉ T → HasDerivAt G 0 w := by
    intro w hw h1
    obtain ⟨τ, h2⟩ := inChart_change p (hb w hw).1
    set y := (chartAt ℂ p).symm w with hy
    have ew : chartAt ℂ p y = w := (chartAt ℂ p).right_inv (hb w hw).1
    have ys : y ∈ (chartAt ℂ p).source := (chartAt ℂ p).map_target (hb w hw).1
    have cy : ContinuousAt (chartAt ℂ p) y := (chartAt ℂ p).continuousAt ys
    have a1 : ContinuousAt (fun x => q (chartAt ℂ p x)) y :=
      ContinuousAt.comp (g := q) (by rw [ew]; exact (hq w hw).1.continuousAt) cy
    have a2 : ∀ᶠ x in 𝓝 y, exp (q (chartAt ℂ p x)) = m x := by
      filter_upwards [cy.eventually_mem (isOpen_ball.mem_nhds (by rw [ew]; exact hw)),
        (chartAt ℂ p).open_source.mem_nhds ys] with x h3 h4
      rw [(hq _ h3).2, inChart, (chartAt ℂ p).left_inv h4]
    have d1 := h2 F _ (h.flat y h1 _ a1 a2)
    have d2 := h2 l _ (hl y (off w hw)).hasDerivAt
    have d3 := ((hP w hw).const_mul (N : ℂ)).div_const (2 * Real.pi * I)
    refine (d1.mul d3.neg.cexp).congr_deriv ?_
    simp only [Pi.mul_apply, Pi.div_apply]
    rw [d2.deriv]
    have e3 : inChart p F w = Φ y (q w) := by simp only [inChart, F]; rw [← hy, ew]
    have e4 : inChart p l w = l y := rfl
    rw [e3, e4, ew]; ring
  obtain ⟨C, hC⟩ := punctured_const (G := G) fun w hw => hG w hw.1 (offT w hw.1 hw.2)
  have rel : ∀ w ∈ ball (chartPoint p) r, inChart p F w = Φ ((chartAt ℂ p).symm w) (q w) := fun w hw => by
    simp only [inChart, F]; rw [(chartAt ℂ p).right_inv (hb w hw).1]
  have frm : ∀ w ∈ ball (chartPoint p) r, G w = C → Φ ((chartAt ℂ p).symm w) (q w) = C * exp (N * P w /
      (2 * Real.pi * I)) := by
    intro w hw h1
    rw [← h1, ← rel w hw]; simp only [G]
    rw [mul_assoc, ← exp_add, neg_add_cancel, exp_zero, mul_one]
  obtain ⟨w1, hw1, hw2⟩ : ∃ w1 ∈ ball (chartPoint p) r, w1 ≠ chartPoint p :=
    ⟨chartPoint p + (r / 2 : ℝ),
        by rw [mem_ball, dist_eq_norm, add_sub_cancel_left, norm_real, Real.norm_of_nonneg (by linarith)]; linarith,
      by simpa using hr.ne'⟩
  refine ⟨r, q, P, C, hr, ?_, fun w hw => (hb w hw).1, off, dl', fun w hw => (hq w hw).1.continuousAt,
    fun w hw => (hq w hw).2, hP, offT, ?_⟩
  · intro h0
    have := frm w1 hw1 (hC w1 ⟨hw1, hw2⟩)
    rw [h0, zero_mul] at this
    exact h.ne _ (offT w1 hw1 hw2) _ (hq w1 hw1).2 this
  · rintro w hw h1
    refine frm w hw ?_
    by_cases h2 : w = chartPoint p
    · subst h2
      have hpT := h1.resolve_left (fun h => h rfl)
      have hc := (hG _ hw (by rw [chartPoint, OpenPartialHomeomorph.left_inv _ (mem_chart_source ℂ _)]; exact hpT)).continuousAt
      refine tendsto_nhds_unique (hc.tendsto.mono_left nhdsWithin_le_nhds) (tendsto_const_nhds.congr' (f₁ :=
          fun _ => C) (l₁ := 𝓝[≠] (chartPoint p)) ?_)
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ hr)] with v h3 h4
      exact (hC v ⟨h4, h3⟩).symm
    · exact hC w ⟨hw, h2⟩

end QOU.MassTheory.LiWangRegulatorPeriods
