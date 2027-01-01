import QOU.Transcendental.MathlibExt.KhesinClosed.PiecewiseCurves.ExistsEdgeCover

/-!
# Piecewise `C¹` curves as finitely many edges

A piecewise `C¹` curve is differentiable off a finite set (`exists_countable_mdiff`), its pieces are
regular in every chart (`preg_of_piecewise`), and it is covered by finitely many edges, each `C¹` in
a chart (`exists_edge_cover`). So a disc whose boundary misses finitely many such curves can be
moved so that it crosses all of them transversally (`exists_crossing_disc`).

Archimedean step: T1 exists_crossing_disc of the unit interval
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section edges

variable [IsManifold I ∞ M]
variable [T2Space M]

/-- **A disc that crosses finitely many curves transversally**, with a given boundary. -/
theorem exists_crossing_disc (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {μ : ThreeForm I M} (hμ : IsVolumeForm μ) {G : ℂ → M} (hG : IsDisc I G) {J : Type*} [Finite J]
    {b : J → ℝ → M} (hb : ∀ j, PiecewiseC1 I (b j) 1)
    (hd : ∀ j, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) ≠ b j t) :
    ∃ G', IsDisc I G' ∧ (∀ s, G' (ring 0 1 s) = G (ring 0 1 s)) ∧
      ∀ j, ∃ X, MCross μ G' (b j) 1 X := by
  choose F hF hF1 hF2 using fun j => exists_edge_cover hI (hb j)
  haveI : ∀ j, Finite (F j) := fun j => (hF j).to_subtype
  let ι := Σ j, F j
  choose k hk hks hkc using fun i : ι => (hF1 i.1 i.2 i.2.2).2.2.2
  let u : ι → ℝ := fun i => i.2.1.1
  let v : ι → ℝ := fun i => i.2.1.2
  have huv : ∀ i, 0 ≤ u i ∧ u i < v i ∧ v i ≤ 1 := fun i =>
    ⟨(hF1 i.1 i.2 i.2.2).1, (hF1 i.1 i.2 i.2.2).2.1, (hF1 i.1 i.2 i.2.2).2.2.1⟩
  let γ : ι → ℝ → R3 := fun i t => k i (piece (b i.1) (u i) (v i) t)
  have hγ : ∀ i, ContDiffOn ℝ 1 (γ i) (Icc 0 1) := fun i => by
    have h1 : ContDiff ℝ 1 fun s : ℝ => u i + s * (v i - u i) := by fun_prop
    exact (hkc i).comp h1.contDiffOn fun s hs => piece_mem (huv i).2.1.le hs
  have hγs : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, (k i).symm (γ i t) = piece (b i.1) (u i) (v i) t :=
    fun i t ht => (k i).left_inv (hks i _ (piece_mem (huv i).2.1.le ht))
  have hbd : ∀ i, ∀ w ∈ Metric.closedBall (0 : ℂ) 1, w ∉ Metric.ball (0 : ℂ) 1 →
      ∀ t ∈ Icc (0 : ℝ) 1, G w ≠ (k i).symm (γ i t) := fun i w hw hwb t ht => by
    have h1 : ‖w‖ = 1 := le_antisymm (mem_closedBall_zero_iff.1 hw)
      (not_lt.1 fun h => hwb (mem_ball_zero_iff.2 h))
    obtain ⟨s, hs, rfl⟩ := exists_ring h1
    rw [hγs i t ht]
    have h2 := piece_mem (huv i).2.1.le ht
    exact hd i.1 s hs _ ⟨(huv i).1.trans h2.1, h2.2.trans (huv i).2.2⟩
  obtain ⟨G', h1, h2, h3⟩ := exists_crosses_all hG hk hγ hbd
  have h4 : ∀ s, G' (ring 0 1 s) = G (ring 0 1 s) := fun s => h2 _ fun h => by
    have h6 := norm_ring_sub (z := 0) zero_le_one s
    rw [sub_zero] at h6
    exact (mem_ball_zero_iff.1 h).ne h6
  refine ⟨G', h1, h4, fun j => exists_mcross hI hμ h1.cont (fun w hw => h1.mdiff hw)
    (continuousOn_of_piecewise (hb j)) fun w hw t ht hwt => ?_⟩
  have hwb : w ∈ Metric.ball (0 : ℂ) 1 := by
    by_contra hwb
    have h5 : ‖w‖ = 1 := le_antisymm (mem_closedBall_zero_iff.1 hw)
      (not_lt.1 fun h => hwb (mem_ball_zero_iff.2 h))
    obtain ⟨s, hs, rfl⟩ := exists_ring h5
    rw [h4] at hwt
    exact hd j s hs t ht hwt
  obtain ⟨p, hp, htp⟩ := hF2 j t ht
  let i : ι := ⟨j, p, hp⟩
  have hvu : 0 < v i - u i := sub_pos.2 (huv i).2.1
  have htp' : t ∈ Icc (u i) (v i) := htp
  let r := (t - u i) / (v i - u i)
  have hr : u i + r * (v i - u i) = t := by
    simp only [r]; rw [div_mul_cancel₀ _ hvu.ne']; ring
  have hrI : r ∈ Icc (0 : ℝ) 1 := ⟨div_nonneg (by linarith [htp'.1]) hvu.le,
    (div_le_one hvu).2 (by linarith [htp'.2])⟩
  have hpr : piece (b i.1) (u i) (v i) r = b j t := by
    change b j (u i + r * (v i - u i)) = b j t
    rw [hr]
  obtain ⟨hr', hdet⟩ := h3 i w hw r hrI (by rw [hγs i r hrI, hpr]; exact hwt)
  have ht' : t ∈ Ioo (u i) (v i) := by
    rw [← hr]
    exact ⟨by nlinarith [hr'.1], by nlinarith [hr'.2]⟩
  have hnh := Icc_mem_nhds ht'.1 ht'.2
  have hbs : b j t ∈ (k i).source := hks i t htp'
  have hcd : DifferentiableAt ℝ (fun t => k i (b j t)) t :=
    ((hkc i).contDiffAt hnh).differentiableAt one_ne_zero
  have hbm : MDifferentiableAt 𝓘(ℝ, ℝ) I (b j) t := by
    have h5 : MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => (k i).symm (k i (b j s))) t :=
      ((hk i).mdiff_symm _).comp t (mdifferentiableAt_iff_differentiableAt.2 hcd)
    refine h5.congr_of_eventuallyEq ?_
    filter_upwards [hnh] with s hs using ((k i).left_inv (hks i s hs)).symm
  refine ⟨hwb, ⟨(huv i).1.trans_lt ht'.1, ht'.2.trans_le (huv i).2.2⟩, hbm, ?_⟩
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign (hk i) hμ
  rw [edgeSign_eq (hk i) hσ (h1.mdiff hwb) hbm hwt (by rw [hwt]; exact hbs), chartSign]
  refine mul_ne_zero (sign_ne_zero.2 fun h0 => hdet ?_) hσ0
  have h6 : derivWithin (γ i) (Icc 0 1) r = (v i - u i) • deriv (fun t => k i (b j t)) t := by
    rw [derivWithin_of_mem_nhds (Icc_mem_nhds hr'.1 hr'.2)]
    have h7 : HasDerivAt (fun s => u i + s * (v i - u i)) (v i - u i) r := by
      simpa using ((hasDerivAt_id r).mul_const (v i - u i)).const_add (u i)
    have h8 : HasDerivAt (fun t => k i (b j t)) (deriv (fun t => k i (b j t)) t)
        (u i + r * (v i - u i)) := by rw [hr]; exact hcd.hasDerivAt
    exact (h8.scomp r h7).deriv
  rw [h6]
  have h9 : ∀ (p q w : R3) (c : ℝ), det3 p q (c • w) = c * det3 p q w := fun p q w c => by
    simp only [det3_expand, Pi.smul_apply, smul_eq_mul]; ring
  rw [h9, h0, mul_zero]

end edges

end MathlibExt.KhesinClosed
