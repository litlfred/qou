import QOU.Transcendental.MathlibExt.KhesinClosed.RandomRung
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartChange
import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread

/-!
# Gauss's density of a curve and a segment of another chart

The absolute Gauss integral is taken in the chart `l`, and the segment is a segment of the chart
`k`. The density is at most a constant times the density in the chart `k` and a term of order
`1/r`, near the segment, and bounded away from it (`exists_gauss_rung`).

Archimedean step: T2 exists_gauss_rung
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma chartCBall_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    chartCBall k R = k.symm '' {z | nrm z ≤ R} := by
  ext x; constructor
  · exact fun h => ⟨k x, h.2, k.left_inv h.1⟩
  · rintro ⟨z, hz, rfl⟩
    exact ⟨hk.symm_mem z, by rw [mem_preimage, hk.right_inv]; exact hz⟩

lemma isCompact_chartCBall {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    IsCompact (chartCBall k R) := by
  rw [chartCBall_eq hk]
  exact (isCompact_nrm_le R).image hk.smooth_symm.continuous

/-- The velocity of a curve in two charts. -/
lemma deriv_change {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (hl : SmoothChart I l)
    {a : ℝ → M} {s : ℝ} (ha : MDifferentiableAt 𝓘(ℝ, ℝ) I a s) (hs : a s ∈ k.source)
    (hs' : a s ∈ l.source) : deriv (fun t => l (a t)) s =
      fderiv ℝ (fun z => l (k.symm z)) (k (a s)) (deriv (fun t => k (a t)) s) := by
  have h1 : DifferentiableAt ℝ (fun z => l (k.symm z)) (k (a s)) :=
    (contDiffAt_change hl hk (by rwa [k.left_inv hs])).differentiableAt le_rfl
  have h2 : DifferentiableAt ℝ (fun t => k (a t)) s :=
    mdifferentiableAt_iff_differentiableAt.1 ((hk.mdiff hs).comp s ha)
  have h3 := (h1.hasFDerivAt.comp_hasDerivAt s h2.hasDerivAt).deriv
  rw [← h3]
  refine Filter.EventuallyEq.deriv_eq ?_
  filter_upwards [ha.continuousAt.preimage_mem_nhds (k.open_source.mem_nhds hs)] with t ht
  change _ = l (k.symm (k (a t)))
  rw [k.left_inv ht]

variable [T2Space M] [IsManifold I ∞ M]

/-- **Gauss's density of a point with a velocity and a segment of another chart.** -/
theorem exists_gauss_rung {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hkx : InChart I k x₀) (hlx : InChart I l x₁) (r R : ℝ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ X ∈ chartCBall l R, ∀ V v : R3, (X ∈ chartCBall k (r + 1) →
      V = fderiv ℝ (fun z => l (k.symm z)) (k X) v) → ∀ η w : R3, nrm η ≤ r →
        k.symm η ∈ chartCBall l R → X ≠ k.symm η →
          |gauss (l X) (l (k.symm η)) V (fderiv ℝ (fun z => l (k.symm z)) η w)| ≤
            C * (‖V‖ * ‖w‖ + (chartCBall k (r + 1)).indicator (fun X =>
              |det3 (k X - η) v w| / ‖k X - η‖ ^ 3 + ‖v‖ * ‖w‖ / ‖k X - η‖) X) := by
  let f : R3 → R3 := fun z => l (k.symm z)
  let K : Set R3 := {z | nrm z ≤ r + 1} ∩ k.symm ⁻¹' chartCBall l R
  have hK : IsCompact K := (isCompact_nrm_le _).inter_right
    ((isCompact_chartCBall hl R).isClosed.preimage hk.smooth_symm.continuous)
  obtain ⟨C, hC⟩ := exists_change hk hl hkx hlx hK fun z hz => hz.2.1
  -- the points far from the segment
  let U : Set M := k.source ∩ k ⁻¹' {z | nrm z < r + 1}
  have hU : IsOpen U := k.isOpen_inter_preimage (isOpen_lt continuous_nrm continuous_const)
  let A : Set R3 := {z | nrm z ≤ R} ∩ l.symm ⁻¹' Uᶜ
  have hA : IsCompact A := (isCompact_nrm_le _).inter_right
    (hU.isClosed_compl.preimage hl.smooth_symm.continuous)
  let B : Set R3 := {z | nrm z ≤ r} ∩ k.symm ⁻¹' chartCBall l R
  have hB : IsCompact B := (isCompact_nrm_le _).inter_right
    ((isCompact_chartCBall hl R).isClosed.preimage hk.smooth_symm.continuous)
  have hfB : ContinuousOn f B := fun z hz =>
    (contDiffAt_change hl hk hz.2.1).continuousAt.continuousWithinAt
  obtain ⟨c, hc, hcd⟩ : ∃ c : ℝ, 0 < c ∧ ∀ p ∈ A ×ˢ B, c ≤ ‖p.1 - f p.2‖ := by
    rcases (A ×ˢ B).eq_empty_or_nonempty with h | h
    · exact ⟨1, one_pos, fun p hp => by rw [h] at hp; exact hp.elim⟩
    · have hcn : ContinuousOn (fun p : R3 × R3 => ‖p.1 - f p.2‖) (A ×ˢ B) :=
        (continuousOn_fst.sub (hfB.comp continuousOn_snd fun p hp => hp.2)).norm
      obtain ⟨p, hp, hmin⟩ := (hA.prod hB).exists_isMinOn h hcn
      refine ⟨_, norm_pos_iff.2 (sub_ne_zero.2 fun e => ?_), fun q hq => hmin hq⟩
      have h1 : l.symm p.1 = k.symm p.2 := by
        rw [e]; exact l.left_inv hp.2.2.1
      refine hp.1.2 (h1 ▸ ⟨hk.symm_mem _, ?_⟩)
      rw [mem_preimage, hk.right_inv]
      exact lt_of_le_of_lt hp.2.1 (lt_add_one r)
  rcases K.eq_empty_or_nonempty with hKe | ⟨z₀, hz₀⟩
  · refine ⟨0, le_rfl, fun X _ V v _ η w hη hη' _ => ?_⟩
    have : η ∈ K := ⟨hη.trans (lt_add_one r).le, hη'⟩
    rw [hKe] at this; exact this.elim
  have hC0 : 0 ≤ C := (hC z₀ hz₀ z₀ hz₀).nonneg
  refine ⟨C ^ 3 * (6 * C ^ 3 + 12 * C ^ 3) + 6 * C / c ^ 2, by positivity,
    fun X hX V v hV η w hη hη' hne => ?_⟩
  have hηK : η ∈ K := ⟨hη.trans (lt_add_one r).le, hη'⟩
  have hVw : 0 ≤ ‖V‖ * ‖w‖ := by positivity
  by_cases hXk : X ∈ chartCBall k (r + 1)
  · rw [indicator_of_mem hXk, hV hXk]
    have hXK : k X ∈ K := ⟨hXk.2, by rw [mem_preimage, k.left_inv hXk.1]; exact hX⟩
    have h1 := gauss_change (hC (k X) hXK η hηK) (fun e => hne (by rw [← e, k.left_inv hXk.1])) v w
    rw [k.left_inv hXk.1] at h1
    refine h1.trans ?_
    refine mul_le_mul (le_add_of_nonneg_right (by positivity)) (le_add_of_nonneg_left ?_)
      (by positivity) (by positivity)
    positivity
  · rw [indicator_of_notMem hXk, add_zero]
    have hXA : l X ∈ A := ⟨hX.2, by
      rw [mem_preimage, l.left_inv hX.1]
      exact fun h => hXk ⟨h.1, (show nrm (k X) < r + 1 from h.2).le⟩⟩
    have h1 : c ≤ ‖l X - f η‖ := hcd (l X, η) ⟨hXA, hη, hη'⟩
    have h0 : 0 < ‖l X - f η‖ := hc.trans_le h1
    have h2 : ‖fderiv ℝ f η w‖ ≤ C * ‖w‖ :=
      (fderiv ℝ f η).le_of_opNorm_le (hC η hηK η hηK).dA w
    have h3 := abs_det3_le' (l X - f η) V (fderiv ℝ f η w)
    calc |gauss (l X) (f η) V (fderiv ℝ f η w)|
        ≤ |det3 (l X - f η) V (fderiv ℝ f η w)| / ‖l X - f η‖ ^ 3 := abs_gauss_le_det _ _ _ _
      _ ≤ 6 * (‖l X - f η‖ * ‖V‖ * (C * ‖w‖)) / ‖l X - f η‖ ^ 3 := by
          refine div_le_div_of_nonneg_right (h3.trans ?_) (by positivity)
          gcongr
      _ = 6 * C * (‖V‖ * ‖w‖) / ‖l X - f η‖ ^ 2 := by field_simp
      _ ≤ 6 * C * (‖V‖ * ‖w‖) / c ^ 2 := by gcongr
      _ = 6 * C / c ^ 2 * (‖V‖ * ‖w‖) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_left (by positivity)) hVw

end MathlibExt.KhesinClosed
