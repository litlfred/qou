import QOU.Transcendental.MathlibExt.KhesinClosed.Translate.LinkOfIsLinkingNumber

/-!
# The two ways to write the linking number: `isLinkingNumber_of_link`

One step towards `isLinkingNumber_iff`; see `Translate.lean`.

Archimedean step: T1 isLinkingNumber_of_link
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] {μ : ThreeForm I M}

/-- From discs of `ℂ` to discs of the plane. -/
theorem isLinkingNumber_of_link {a b : ℝ → M} {L L' : ℝ} (hL : 0 < L) (hL' : 0 < L') {n : ℤ} :
    Link μ (fun s => a (L * s)) (fun s => b (L' * s)) n → IsLinkingNumber μ a L b L' n := by
  rintro ⟨h0', G, X, hG, hsp, hX, rfl⟩
  obtain ⟨F, rfl⟩ : ∃ F : KhesinCorrected.E2 → M, G = fun w => F (pl w) :=
    ⟨fun z => G (pl.symm z), funext fun w => by beta_reduce; rw [pl.symm_apply_apply]⟩
  have hs : ContMDiffOn 𝓘(ℝ, KhesinCorrected.E2) I 1 F (Metric.ball 0 1) := by
    refine (hG.smooth.comp (pl.symm.contDiff.contMDiff.contMDiffOn (s := Metric.ball 0 1))
      fun z hz => ?_).congr fun z _ => ?_
    · rw [mem_preimage, ← pl_mem_ball, pl.apply_symm_apply]; exact hz
    · simp
  let Z : Finset (KhesinCorrected.E2 × ℝ) := X.map (plt hL').toEmbedding
  have hZX : ∀ q, q ∈ Z ↔ (pl.symm q.1, q.2 / L') ∈ X := fun q => by
    simp only [Z, Finset.mem_map_equiv]
    have : (plt hL').symm q = (pl.symm q.1, q.2 / L') :=
      Prod.ext rfl (by change L'⁻¹ * q.2 = _; rw [div_eq_inv_mul])
    rw [this]
  have hZ : ∀ q : KhesinCorrected.E2 × ℝ, q ∈ Z ↔ q.1 ∈ Metric.ball 0 1 ∧ q.2 ∈ Ico 0 L' ∧
      b q.2 = F q.1 := fun q => by
    have e1 : L' * (q.2 / L') = q.2 := mul_div_cancel₀ _ hL'.ne'
    rw [hZX]
    constructor
    · intro h
      obtain ⟨h1, h2⟩ := hX.inner _ h
      have h3 := (hX.mem _ (Metric.ball_subset_closedBall h1) _ (Ioo_subset_Icc_self h2)).2 h
      beta_reduce at h3
      rw [pl.apply_symm_apply, e1] at h3
      rw [← pl_mem_ball, pl.apply_symm_apply] at h1
      exact ⟨h1, ⟨by have := mul_pos hL' h2.1; rw [e1] at this; exact this.le,
        (div_lt_one hL').1 h2.2⟩, h3.symm⟩
    · rintro ⟨h1, h2, h3⟩
      refine (hX.mem _ ?_ _ (dv_mem hL' (Ico_subset_Icc_self h2)).1).1 ?_
      · rw [← pl_mem_closedBall, pl.apply_symm_apply]; exact Metric.ball_subset_closedBall h1
      · beta_reduce; rw [pl.apply_symm_apply, e1]; exact h3.symm
  have hZe : ∀ q ∈ Z, ∃ w t, (w, t) ∈ X ∧ q = (pl w, L' * t) := fun q hq =>
    ⟨_, _, (hZX q).1 hq, Prod.ext (pl.apply_symm_apply _).symm (mul_div_cancel₀ _ hL'.ne').symm⟩
  refine ⟨(apart_iff hL hL').2 h0', F, ?_, hs, fun s hs' => ?_, Z, hZ, ?_, ?_⟩
  · refine (hG.cont.comp (pl.symm.continuous.continuousOn (s := Metric.closedBall 0 1))
      fun z hz => ?_).congr fun z _ => ?_
    · rw [← pl_mem_closedBall, pl.apply_symm_apply]; exact hz
    · simp
  · rw [← pl_ring]
    exact (hsp _ (dv_mem hL hs').1).trans (by beta_reduce; rw [(dv_mem hL hs').2])
  · intro q hq
    obtain ⟨w, t, h1, rfl⟩ := hZe q hq
    obtain ⟨h2, h3⟩ := hX.inner _ h1
    refine ⟨(mul_pos hL' h3.1).ne', ?_, fun h => ?_⟩
    · have h4 := hX.diff _ h1
      have h5 : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => L'⁻¹ * s) (L' * t) :=
        mdifferentiableAt_iff_differentiableAt.2 (by fun_prop)
      have e1 : L'⁻¹ * (L' * t) = t := inv_mul_cancel_left₀ hL'.ne' t
      have h6 : MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => b (L' * s)) (L'⁻¹ * (L' * t)) := by
        rw [e1]; exact h4
      refine (h6.comp (L' * t) h5).congr_of_eventuallyEq (Eventually.of_forall fun r => ?_)
      change b r = b (L' * (L'⁻¹ * r))
      rw [mul_inv_cancel_left₀ hL'.ne']
    · rw [crossSign_eq hL' (mdiff_pl hs h2) h]
      exact hX.sign _ h1
  · have h1 : ∀ q : Z, (crossSign μ F b q.1.1 q.1.2 ((hZ q.1).1 q.2).2.2 : ℤ) =
        (edgeSign μ (fun w => F (pl w)) (fun s => b (L' * s)) ((plt hL').symm q.1).1
          ((plt hL').symm q.1).2 : ℤ) := fun q => by
      obtain ⟨w, t, h2, h3⟩ := hZe q.1 q.2
      have h4 : ∀ (r : KhesinCorrected.E2 × ℝ) (_ : r = q.1) (h : b r.2 = F r.1),
          crossSign μ F b q.1.1 q.1.2 ((hZ q.1).1 q.2).2.2 = crossSign μ F b r.1 r.2 h := by
        rintro r rfl h; rfl
      have h5 : (plt hL').symm q.1 = (w, t) := by
        rw [Equiv.symm_apply_eq, h3]; rfl
      have h6 := ((hZ q.1).1 q.2).2.2
      rw [h3] at h6
      rw [h4 _ h3.symm h6, h5]
      exact congrArg _ (crossSign_eq hL' (mdiff_pl hs (hX.inner _ h2).1) h6)
    rw [Finset.sum_congr rfl fun q _ => h1 q, Finset.sum_coe_sort Z fun q =>
      (edgeSign μ (fun w => F (pl w)) (fun s => b (L' * s)) ((plt hL').symm q).1
          ((plt hL').symm q).2 : ℤ), mSum, Finset.sum_map]
    exact Finset.sum_congr rfl fun p _ => by
      change _ = (edgeSign μ _ _ ((plt hL').symm (plt hL' p)).1 ((plt hL').symm (plt hL' p)).2 : ℤ)
      rw [(plt hL').symm_apply_apply]

end

end MathlibExt.KhesinClosed
