import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothApproximation
import QOU.Transcendental.MathlibExt.KhesinClosed.DiscIndependence
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# Every closed curve bounds a disc

A closed curve in a compact simply connected manifold, differentiable off a countable set, is the
boundary curve of a disc that is `C¹` inside (`exists_isDisc`). A contraction of the curve gives a
continuous disc (`exists_disc_map`), and the disc is made smooth with an error that vanishes at the
boundary.

Archimedean step: T1 a continuous bijection from a compact space is a homeomorphism
-/

set_option autoImplicit false

open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

/-- Points in polar coordinates agree only in the obvious cases. -/
lemma ring_eq_ring {r r' s s' : ℝ} (hr : 0 ≤ r) (hr' : 0 ≤ r') (hs : s ∈ Icc (0 : ℝ) 1)
    (hs' : s' ∈ Icc (0 : ℝ) 1) (h : ring 0 r s = ring 0 r' s') :
    r = r' ∧ (r = 0 ∨ s = s' ∨ (s = 0 ∧ s' = 1) ∨ (s = 1 ∧ s' = 0)) := by
  have h1 : r = r' := by
    rw [← norm_ring_sub (z := 0) hr s, h, norm_ring_sub hr']
  refine ⟨h1, ?_⟩
  subst h1
  by_cases h0 : r = 0
  · exact Or.inl h0
  right
  have h2 : (Circle.exp (2 * Real.pi * s) : ℂ) = Circle.exp (2 * Real.pi * s') := by
    simp only [ring, zero_add] at h
    exact mul_left_cancel₀ (Complex.ofReal_ne_zero.2 h0) h
  obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 (Circle.ext h2)
  have h3 : s = s' + m := by
    have := Real.pi_pos
    have h4 : 2 * Real.pi * s = 2 * Real.pi * (s' + m) := by linarith
    exact mul_left_cancel₀ (by positivity) h4
  have h5 : (-2 : ℝ) < m ∧ (m : ℝ) < 2 := ⟨by linarith [hs.1, hs'.2], by linarith [hs.2, hs'.1]⟩
  have h6 : -2 < m ∧ m < 2 := ⟨by exact_mod_cast h5.1, by exact_mod_cast h5.2⟩
  have h7 : m = -1 ∨ m = 0 ∨ m = 1 := by omega
  rcases h7 with rfl | rfl | rfl
  · push_cast at h3
    exact Or.inr (Or.inl ⟨by linarith [hs.1, hs'.2], by linarith [hs.1, hs'.2]⟩)
  · exact Or.inl (by simpa using h3)
  · push_cast at h3
    exact Or.inr (Or.inr ⟨by linarith [hs.2, hs'.1], by linarith [hs.2, hs'.1]⟩)

/-- **A contractible closed curve bounds a continuous disc.** -/
theorem exists_disc_map {M : Type*} [TopologicalSpace M] [SimplyConnectedSpace M] {a : ℝ → M}
    (ha : ContinuousOn a (Icc 0 1)) (hac : a 1 = a 0) :
    ∃ G : ℂ → M, ContinuousOn G (Metric.closedBall 0 1) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) = a s := by
  obtain ⟨Φ, hΦ, Φa, Φp, Φc⟩ := exists_contraction ha hac
  let S := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1
  haveI : CompactSpace S := isCompact_iff_compactSpace.1 (isCompact_Icc.prod isCompact_Icc)
  let q : S → Metric.closedBall (0 : ℂ) 1 := fun p => ⟨ring 0 p.1.1 p.1.2, by
    have h1 := norm_ring_sub (z := 0) p.2.1.1 p.1.2
    rw [sub_zero] at h1
    rw [mem_closedBall_zero_iff, h1]; exact p.2.1.2⟩
  have hq : Continuous q := ((continuous_ring 0).comp continuous_subtype_val).subtype_mk _
  have hsurj : Function.Surjective q := by
    rintro ⟨w, hw⟩
    by_cases h0 : w = 0
    · exact ⟨⟨(0, 0), ⟨le_rfl, zero_le_one⟩, ⟨le_rfl, zero_le_one⟩⟩, Subtype.ext (by
        simp [q, ring, h0])⟩
    · have h1 : ‖w‖ ≠ 0 := norm_ne_zero_iff.2 h0
      obtain ⟨s, hs, h2⟩ := exists_ring (w := w / ‖w‖) (by
        rw [norm_div, Complex.norm_real, norm_norm, div_self h1])
      refine ⟨⟨(‖w‖, s), ⟨norm_nonneg _, mem_closedBall_zero_iff.1 hw⟩, hs⟩, Subtype.ext ?_⟩
      change ring 0 ‖w‖ s = w
      have h3 : (‖w‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 h1
      have h4 : ring 0 ‖w‖ s = ‖w‖ * ring 0 1 s := by simp [ring]
      rw [h4, ← h2]; field_simp
  have hquot : IsQuotientMap q := hq.isClosedMap.isQuotientMap hq hsurj
  let Ψ : C(S, M) := ⟨fun p => Φ (1 - p.1.1, p.1.2), by fun_prop⟩
  have hfac : ∀ p p' : S, q p = q p' → Ψ p = Ψ p' := by
    rintro ⟨⟨r, s⟩, hr, hs⟩ ⟨⟨r', s'⟩, hr', hs'⟩ h
    obtain ⟨h1, h2⟩ := ring_eq_ring hr.1 hr'.1 hs hs' (congrArg Subtype.val h)
    change Φ (1 - r, s) = Φ (1 - r', s')
    have h1' : r = r' := h1
    subst h1'
    rcases h2 with h2 | h2 | h2 | h2
    · have h3 : r = 0 := h2
      rw [h3, sub_zero, Φc, Φc]
    · have h3 : s = s' := h2
      rw [h3]
    · have h3 : s = 0 := h2.1
      have h4 : s' = 1 := h2.2
      rw [h3, h4, Φp]
    · have h3 : s = 1 := h2.1
      have h4 : s' = 0 := h2.2
      rw [h3, h4, Φp]
  choose r hr using hsurj
  let G₀ : Metric.closedBall (0 : ℂ) 1 → M := fun w => Ψ (r w)
  have hG₀ : ∀ p, G₀ (q p) = Ψ p := fun p => hfac _ _ (hr (q p))
  have hG₀c : Continuous G₀ := hquot.continuous_iff.2 (Ψ.continuous.congr fun p => (hG₀ p).symm)
  have hex : ∀ w : ℂ, ∃ x : M, ∀ hw : w ∈ Metric.closedBall (0 : ℂ) 1, x = G₀ ⟨w, hw⟩ := fun w => by
    by_cases hw : w ∈ Metric.closedBall (0 : ℂ) 1
    · exact ⟨G₀ ⟨w, hw⟩, fun _ => rfl⟩
    · exact ⟨a 0, fun h => absurd h hw⟩
  choose G hG using hex
  refine ⟨G, continuousOn_iff_continuous_restrict.2 ?_, fun s hs => ?_⟩
  · exact hG₀c.congr fun w => (hG w w.2).symm
  · have h1 := hG₀ ⟨(1, s), ⟨zero_le_one, le_rfl⟩, hs⟩
    have h2 : ring 0 1 s ∈ Metric.closedBall (0 : ℂ) 1 :=
      (q ⟨(1, s), ⟨zero_le_one, le_rfl⟩, hs⟩).2
    rw [hG _ h2]
    refine h1.trans ?_
    change Φ (1 - 1, s) = a s
    rw [sub_self, Φa s hs]

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- A continuous disc is made smooth inside, with the same boundary. -/
theorem exists_smooth_disc (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {G₀ : ℂ → M}
    (hG₀ : ContinuousOn G₀ (Metric.closedBall 0 1)) :
    ∃ G : ℂ → M, ContinuousOn G (Metric.closedBall 0 1) ∧
      ContMDiffOn 𝓘(ℝ, ℂ) I 1 G (Metric.ball 0 1) ∧ ∀ w ∉ Metric.ball (0 : ℂ) 1, G w = G₀ w := by
  let B : OpenPartialHomeomorph ℂ ℂ := OpenPartialHomeomorph.univUnitBall
  have hBs : B.source = univ := rfl
  have hBt : B.target = Metric.ball 0 1 := rfl
  have hB : Continuous B := by
    have := B.continuousOn
    rwa [hBs, continuousOn_univ] at this
  have hBm : ∀ z, B z ∈ Metric.ball (0 : ℂ) 1 := fun z => B.map_source (hBs ▸ mem_univ z)
  obtain ⟨g, hg, hgd⟩ := exists_smooth_near (f := fun z => G₀ (B z)) (e := fun z => 1 - ‖B z‖) hI
    (hG₀.comp_continuous hB fun z => Metric.ball_subset_closedBall (hBm z))
    (continuous_const.sub hB.norm) fun z => sub_pos.2 (mem_ball_zero_iff.1 (hBm z))
  have hex : ∀ w : ℂ, ∃ x : M, (w ∈ Metric.ball (0 : ℂ) 1 → x = g (B.symm w)) ∧
      (w ∉ Metric.ball (0 : ℂ) 1 → x = G₀ w) := fun w => by
    by_cases hw : w ∈ Metric.ball (0 : ℂ) 1
    · exact ⟨_, fun _ => rfl, fun h => absurd hw h⟩
    · exact ⟨_, fun h => absurd h hw, fun _ => rfl⟩
  choose G G1 G2 using hex
  have hsm : ContMDiffOn 𝓘(ℝ, ℂ) I 1 G (Metric.ball 0 1) := by
    have h1 : ContDiffOn ℝ 1 B.symm (Metric.ball (0 : ℂ) 1) :=
      OpenPartialHomeomorph.contDiffOn_univUnitBall_symm
    exact (hg.comp_contMDiffOn (contMDiffOn_iff_contDiffOn.2 h1)).congr fun w hw => G1 w hw
  have hd : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, dist (G w) (G₀ w) ≤ 1 - ‖w‖ := fun w hw => by
    by_cases hwb : w ∈ Metric.ball (0 : ℂ) 1
    · have h1 : B (B.symm w) = w := B.right_inv (hBt ▸ hwb)
      have h2 := hgd (B.symm w)
      rw [h1] at h2
      rw [G1 w hwb]; exact h2.le
    · rw [G2 w hwb, dist_self]
      exact sub_nonneg.2 (mem_closedBall_zero_iff.1 hw)
  refine ⟨G, fun w hw => ?_, hsm, G2⟩
  by_cases hwb : w ∈ Metric.ball (0 : ℂ) 1
  · exact (hsm.continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds hwb)).continuousWithinAt
  · have h1 : ‖w‖ = 1 := le_antisymm (mem_closedBall_zero_iff.1 hw)
      (not_lt.1 fun h => hwb (mem_ball_zero_iff.2 h))
    change Tendsto G _ (𝓝 (G w))
    rw [G2 w hwb]
    refine tendsto_iff_dist_tendsto_zero.2 ?_
    have h2 : Tendsto (fun z => (1 - ‖z‖) + dist (G₀ z) (G₀ w)) (𝓝[Metric.closedBall 0 1] w)
        (𝓝 0) := by
      have h3 : Tendsto (fun z : ℂ => 1 - ‖z‖) (𝓝[Metric.closedBall 0 1] w) (𝓝 (1 - ‖w‖)) :=
        ((continuous_const.sub continuous_norm).tendsto w).mono_left nhdsWithin_le_nhds
      have h4 := h3.add (tendsto_iff_dist_tendsto_zero.1 (hG₀ w hw))
      rwa [h1, sub_self, zero_add] at h4
    refine squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg) ?_ h2
    filter_upwards [self_mem_nhdsWithin] with z hz
    exact (dist_triangle _ (G₀ z) _).trans (by linarith [hd z hz])

/-- **Every closed curve bounds a disc.** -/
theorem exists_isDisc [SimplyConnectedSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {a : ℝ → M}
    (ha : ContinuousOn a (Icc 0 1)) (hac : a 1 = a 0) {C : Set ℝ} (hC : C.Countable)
    (had : ∀ s ∈ Icc (0 : ℝ) 1 \ C, MDifferentiableAt 𝓘(ℝ, ℝ) I a s) :
    ∃ G : ℂ → M, IsDisc I G ∧ ∀ s ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) = a s := by
  obtain ⟨G₀, h0, h1⟩ := exists_disc_map ha hac
  obtain ⟨G, h2, h3, h4⟩ := exists_smooth_disc hI h0
  have h5 : ∀ s ∈ Icc (0 : ℝ) 1, G (ring 0 1 s) = a s := fun s hs => by
    rw [h4 _ fun h => ?_, h1 s hs]
    have h6 := norm_ring_sub (z := 0) zero_le_one s
    rw [sub_zero] at h6
    exact (mem_ball_zero_iff.1 h).ne h6
  refine ⟨G, ⟨h2, h3, C ∪ {0, 1}, hC.union ((countable_singleton 1).insert 0), fun s hs => ?_⟩, h5⟩
  have hs' := hs.2
  rw [mem_union, not_or] at hs'
  have h6 : s ∈ Ioo (0 : ℝ) 1 := ⟨lt_of_le_of_ne hs.1.1 fun h => hs'.2 (Or.inl h.symm),
    lt_of_le_of_ne hs.1.2 fun h => hs'.2 (Or.inr h)⟩
  refine (had s ⟨hs.1, hs'.1⟩).congr_of_eventuallyEq ?_
  filter_upwards [isOpen_Ioo.mem_nhds h6] with t ht using h5 t (Ioo_subset_Icc_self ht)

end MathlibExt.KhesinClosed
