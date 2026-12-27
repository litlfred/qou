import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSums

/-!
# The two ways to write the linking number

`IsLinkingNumber` uses discs of the plane `ℝ²` and closed curves on `[0, L]`; `Link` uses discs of
`ℂ` and loops in unit time. Both are the same (`isLinkingNumber_iff`).

Archimedean step: T1 the unit circle by its angle
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The plane, in the two ways. -/
def pl : ℂ ≃ₗᵢ[ℝ] KhesinCorrected.E2 := Complex.orthonormalBasisOneI.repr

lemma pl_apply (w : ℂ) : pl w = !₂[w.re, w.im] := by
  have h : (pl w : Fin 2 → ℝ) = ![w.re, w.im] := Complex.orthonormalBasisOneI_repr_apply w
  ext i
  rw [h]
  fin_cases i <;> rfl

lemma pl_one : pl 1 = EuclideanSpace.single 0 1 := by
  rw [pl_apply]; ext i; fin_cases i <;> simp

lemma pl_I : pl Complex.I = EuclideanSpace.single 1 1 := by
  rw [pl_apply]; ext i; fin_cases i <;> simp

lemma pl_ring (s : ℝ) : pl (ring 0 1 s) = circ s := by
  have h : ring 0 1 s = Complex.exp ((2 * Real.pi * s : ℝ) * Complex.I) := by
    rw [ring, zero_add, Complex.ofReal_one, one_mul, Circle.coe_exp]
  rw [pl_apply, h, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, circ]

lemma pl_mem_ball {w : ℂ} : pl w ∈ Metric.ball (0 : KhesinCorrected.E2) 1 ↔
    w ∈ Metric.ball (0 : ℂ) 1 := by
  rw [mem_ball_zero_iff, mem_ball_zero_iff, pl.norm_map]

lemma pl_mem_closedBall {w : ℂ} : pl w ∈ Metric.closedBall (0 : KhesinCorrected.E2) 1 ↔
    w ∈ Metric.closedBall (0 : ℂ) 1 := by
  rw [mem_closedBall_zero_iff, mem_closedBall_zero_iff, pl.norm_map]

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] {μ : ThreeForm I M}

/-- The sign of a crossing in the two ways. -/
lemma crossSign_eq {F : KhesinCorrected.E2 → M} {b : ℝ → M} {L : ℝ} (hL : 0 < L) {w : ℂ} {t : ℝ}
    (hF : MDifferentiableAt 𝓘(ℝ, KhesinCorrected.E2) I F (pl w)) (h : b (L * t) = F (pl w)) :
    crossSign μ F b (pl w) (L * t) h = edgeSign μ (fun w => F (pl w)) (fun s => b (L * s)) w t := by
  have h1 : ∀ v : ℂ, (mfderiv 𝓘(ℝ, ℂ) I (fun w => F (pl w)) w v : KhesinCorrected.E3) =
      mfderiv 𝓘(ℝ, KhesinCorrected.E2) I F (pl w) (pl v) := fun v => by
    have h2 : HasMFDerivAt 𝓘(ℝ, ℂ) 𝓘(ℝ, KhesinCorrected.E2) (fun w => pl w) w
        (pl.toContinuousLinearEquiv : ℂ →L[ℝ] KhesinCorrected.E2) :=
      (pl.toContinuousLinearEquiv.hasFDerivAt (x := w)).hasMFDerivAt
    exact congrArg (fun T => T v) (hF.hasMFDerivAt.comp w h2).mfderiv
  have h3 : (vel (I := I) (fun s => b (L * s)) t : KhesinCorrected.E3) =
      L • (vel (I := I) b (L * t) : KhesinCorrected.E3) := by
    have k1 : ∀ r (_ : r = L * t), (vel (I := I) b r : KhesinCorrected.E3) = vel (I := I) b
        (L * t) := by
      rintro r rfl; rfl
    have k2 : ∀ c (_ : c = fun s => b (L * s)), (vel (I := I) c t : KhesinCorrected.E3) =
        vel (I := I) (fun s => b (L * s)) t := by rintro c rfl; rfl
    have h4 := vel_affine (I := I) (c := b) (k := L) (d := 0) (s := t) hL.ne'
    refine (k2 _ (funext fun s => by rw [add_zero])).symm.trans (Eq.trans h4 ?_)
    exact congrArg (fun v : KhesinCorrected.E3 => L • v) (k1 _ (add_zero _))
  have h5 : ∀ (y : M) (h : b (L * t) = y), (h ▸ vel (I := I) b (L * t) : TangentSpace I y) =
      (vel (I := I) b (L * t) : KhesinCorrected.E3) := by rintro y rfl; rfl
  unfold crossSign edgeSign
  rw [h5 _ h, h1, h1, h3, pl_one, pl_I]
  unfold triple
  have h6 : ∀ (f : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) (x y v : KhesinCorrected.E3),
      f ![x, y, L • v] = L * f ![x, y, v] := fun f x y v => by
    have h7 := f.map_update_smul ![x, y, v] 2 L v
    have e1 : Function.update ![x, y, v] 2 (L • v) = ![x, y, L • v] := by
      ext i : 1; fin_cases i <;> rfl
    have e2 : Function.update ![x, y, v] 2 v = ![x, y, v] := by
      ext i : 1; fin_cases i <;> rfl
    rw [e1, e2] at h7
    exact h7
  refine Eq.symm ((congrArg SignType.sign (h6 (μ (F (pl w))) _ _ _)).trans ?_)
  rw [sign_mul, sign_pos hL, one_mul]
  rfl

/-- The points and times in the two ways. -/
def plt {L : ℝ} (hL : 0 < L) : ℂ × ℝ ≃ KhesinCorrected.E2 × ℝ :=
  pl.toEquiv.prodCongr (Equiv.mulLeft₀ L hL.ne')

lemma dv_mem {L : ℝ} (hL : 0 < L) {s : ℝ} (hs : s ∈ Icc 0 L) :
    s / L ∈ Icc (0 : ℝ) 1 ∧ L * (s / L) = s :=
  ⟨⟨div_nonneg hs.1 hL.le, (div_le_one hL).2 hs.2⟩, mul_div_cancel₀ _ hL.ne'⟩

lemma ml_mem {L : ℝ} (hL : 0 < L) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : L * s ∈ Icc 0 L :=
  ⟨mul_nonneg hL.le hs.1, mul_le_of_le_one_right hL.le hs.2⟩

omit [MetricSpace M] [ChartedSpace H M] in
lemma apart_iff {a b : ℝ → M} {L L' : ℝ} (hL : 0 < L) (hL' : 0 < L') :
    (∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 L', a s ≠ b t) ↔
      Apart (fun s => a (L * s)) fun s => b (L' * s) := by
  refine ⟨fun h s hs t ht => h _ (ml_mem hL hs) _ (ml_mem hL' ht), fun h s hs t ht => ?_⟩
  have h1 := h _ (dv_mem hL hs).1 _ (dv_mem hL' ht).1
  beta_reduce at h1
  rwa [(dv_mem hL hs).2, (dv_mem hL' ht).2] at h1

lemma mdiff_pl {F : KhesinCorrected.E2 → M} (h : ContMDiffOn 𝓘(ℝ, KhesinCorrected.E2) I 1 F
    (Metric.ball 0 1)) {w : ℂ} (hw : w ∈ Metric.ball (0 : ℂ) 1) :
    MDifferentiableAt 𝓘(ℝ, KhesinCorrected.E2) I F (pl w) :=
  (h.contMDiffAt (Metric.isOpen_ball.mem_nhds (pl_mem_ball.2 hw))).mdifferentiableAt le_rfl

/-- From discs of the plane to discs of `ℂ`. -/
theorem link_of_isLinkingNumber [IsManifold I ∞ M] {a b : ℝ → M} {L L' : ℝ} (hL : 0 < L)
    (hL' : 0 < L')
    (ha : IsLoop I fun s => a (L * s)) (hb : IsLoop I fun s => b (L' * s)) {n : ℤ} :
    IsLinkingNumber μ a L b L' n → Link μ (fun s => a (L * s)) (fun s => b (L' * s)) n := by
  have hb01 : b (L' * 1) = b (L' * 0) := hb.closed
  rintro ⟨h0, F, hc, hs, hsp, Z, hZ, hZ', rfl⟩
  have h0' := (apart_iff hL hL').1 h0
  have hsp' : ∀ s ∈ Icc (0 : ℝ) 1, F (pl (ring 0 1 s)) = a (L * s) := fun s hs => by
    rw [pl_ring, ← hsp _ (ml_mem hL hs), mul_div_cancel_left₀ _ hL.ne']
  let X : Finset (ℂ × ℝ) := Z.map (plt hL').symm.toEmbedding
  have hX : ∀ w t, (w, t) ∈ X ↔ (pl w, L' * t) ∈ Z := fun w t => by
    simp only [X, Finset.mem_map_equiv, Equiv.symm_symm]; rfl
  have hin : ∀ p ∈ X, p.1 ∈ Metric.ball (0 : ℂ) 1 ∧ p.2 ∈ Ioo 0 (1 : ℝ) ∧
      b (L' * p.2) = F (pl p.1) := fun p hp => by
    have h1 := (hX p.1 p.2).1 hp
    obtain ⟨h2, h3, h4⟩ := (hZ _).1 h1
    have h5 := (hZ' _ h1).1
    refine ⟨pl_mem_ball.1 h2, ⟨?_, ?_⟩, h4⟩
    · exact lt_of_le_of_ne (nonneg_of_mul_nonneg_right h3.1 hL') fun h => h5 (by simp [← h])
    · exact (mul_lt_iff_lt_one_right hL').1 h3.2
  have hsg : ∀ (w : ℂ) (t : ℝ) (hw : w ∈ Metric.ball (0 : ℂ) 1) (h : b (L' * t) = F (pl w)),
      crossSign μ F b (pl w) (L' * t) h = edgeSign μ (fun w => F (pl w)) (fun s => b (L' * s)) w
          t :=
    fun w t hw h => crossSign_eq hL' (mdiff_pl hs hw) h
  refine ⟨h0', fun w => F (pl w), X, ⟨?_, ?_, ?_⟩, hsp', ⟨fun w hw t ht => ?_, fun p hp =>
    ⟨(hin p hp).1, (hin p hp).2.1⟩, fun p hp => ?_, fun p hp => ?_⟩, ?_⟩
  · exact hc.comp pl.continuous.continuousOn fun w hw => pl_mem_closedBall.2 hw
  · exact hs.comp pl.contDiff.contMDiff.contMDiffOn fun w hw => pl_mem_ball.2 hw
  · obtain ⟨C, hC, h1⟩ := exists_countable_mdiff ha.piecewise
    refine ⟨C ∪ {0, 1}, hC.union ((countable_singleton 1).insert 0), fun s hs' => ?_⟩
    have h2 := hs'.2
    simp only [mem_union, mem_insert_iff, mem_singleton_iff, not_or] at h2
    refine (h1 s ⟨hs'.1, h2.1⟩).congr_of_eventuallyEq ?_
    filter_upwards [Icc_mem_nhds (lt_of_le_of_ne hs'.1.1 (Ne.symm h2.2.1))
      (lt_of_le_of_ne hs'.1.2 h2.2.2)] with r hr using hsp' r hr
  · rw [hX, hZ]
    refine ⟨fun h1 => ?_, fun h1 => h1.2.2.symm⟩
    beta_reduce at h1
    have h2 : w ∈ Metric.ball (0 : ℂ) 1 := by
      rw [mem_ball_zero_iff]
      refine lt_of_le_of_ne (mem_closedBall_zero_iff.1 hw) fun h3 => ?_
      obtain ⟨s, hs', rfl⟩ := exists_ring h3
      exact h0' s hs' t ht ((hsp' s hs').symm.trans h1)
    refine ⟨pl_mem_ball.2 h2, ⟨mul_nonneg hL'.le ht.1, ?_⟩, h1.symm⟩
    refine (mul_lt_iff_lt_one_right hL').2 (lt_of_le_of_ne ht.2 ?_)
    rintro rfl
    have h3 : (pl w, L' * 0) ∈ Z := (hZ _).2 ⟨pl_mem_ball.2 h2, by simpa using hL',
      hb01.symm.trans h1.symm⟩
    exact (hZ' _ h3).1 (mul_zero _)
  · have h1 : MDifferentiableAt 𝓘(ℝ, ℝ) I b (L' * p.2) := (hZ' _ ((hX p.1 p.2).1 hp)).2.1
    have h2 : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => L' * s) p.2 :=
      mdifferentiableAt_iff_differentiableAt.2 (by fun_prop)
    exact h1.comp p.2 h2
  · obtain ⟨h1, h2, h3⟩ := hin p hp
    rw [← hsg p.1 p.2 h1 h3]
    exact (hZ' _ ((hX p.1 p.2).1 hp)).2.2 h3
  · have h1 : ∀ q : Z, (crossSign μ F b q.1.1 q.1.2 ((hZ q.1).1 q.2).2.2 : ℤ) =
        (edgeSign μ (fun w => F (pl w)) (fun s => b (L' * s)) ((plt hL').symm q.1).1
          ((plt hL').symm q.1).2 : ℤ) := fun q => by
      have h2 : ∀ (r : KhesinCorrected.E2 × ℝ) (_ : r = q.1) (h : b r.2 = F r.1),
          crossSign μ F b q.1.1 q.1.2 ((hZ q.1).1 q.2).2.2 = crossSign μ F b r.1 r.2 h := by
        rintro r rfl h; rfl
      have h3 := (plt hL').apply_symm_apply q.1
      have h4 := hin _ (Finset.mem_map_of_mem (plt hL').symm.toEmbedding q.2)
      rw [h2 _ h3 h4.2.2]
      exact congrArg _ (hsg _ _ h4.1 h4.2.2)
    rw [Finset.sum_congr rfl fun q _ => h1 q, Finset.sum_coe_sort Z fun q =>
      (edgeSign μ (fun w => F (pl w)) (fun s => b (L' * s)) ((plt hL').symm q).1
          ((plt hL').symm q).2 : ℤ), mSum, Finset.sum_map]
    rfl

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

/-- **The two ways to write the linking number agree.** -/
theorem isLinkingNumber_iff [IsManifold I ∞ M] {a b : ℝ → M} {L L' : ℝ} (hL : 0 < L) (hL' : 0 < L')
    (ha : IsLoop I fun s => a (L * s)) (hb : IsLoop I fun s => b (L' * s)) {n : ℤ} :
    IsLinkingNumber μ a L b L' n ↔ Link μ (fun s => a (L * s)) (fun s => b (L' * s)) n :=
  ⟨link_of_isLinkingNumber hL hL' ha hb, isLinkingNumber_of_link hL hL'⟩

end

end MathlibExt.KhesinClosed
