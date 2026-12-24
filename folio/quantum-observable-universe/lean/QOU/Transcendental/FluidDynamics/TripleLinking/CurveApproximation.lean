import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEqLink
import QOU.Transcendental.FluidDynamics.TripleLinking.PeriodicCurve

/-!
# Smooth approximation of closed curves in the 3-sphere, and linking numbers

Every closed curve is the uniform limit of smooth closed curves (`PerCurve.exists_smooth`). Linking numbers do not change under small
changes of the curves (`eventually_link_eq`), they are integers (`exists_isLink`), and they are symmetric (`isLink_symm`).

-- Ref: [dgkmsv2009] §2; C. F. Gauss, linking integral.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **Smooth approximation.** -/
theorem PerCurve.exists_smooth {c : ℝ → S3} (h : PerCurve c) : ∃ C : ℕ → ℝ → S3, (∀ n, ContDiff ℝ 1 fun s => (C n s).v) ∧
    (∀ n, PerCurve (C n)) ∧ ∀ ε > 0, ∀ᶠ n in atTop, ∀ s, ‖(C n s).v - (c s).v‖ ≤ ε := by
  have cv : Continuous fun s => (c s).v := isEmbedding_v.continuous.comp h.cont
  obtain ⟨G, G2, Gp, G1, Gu, -⟩ := exists_approx (f := fun x : E3 => qF (c (x 0)).v) (qF.continuous.comp (cv.comp (continuous_apply 0)))
    (fun x i => by
      show qF (c ((x + Pi.single i 1 : E3) 0)).v = _
      rw [Pi.add_apply, Pi.single_apply]; split_ifs
      · rw [h.per]
      · rw [add_zero]) fun x => by rw [norm_qF, (c (x 0)).norm_v]
  let e : ℝ → E3 := fun s => Pi.single 0 s
  have ce : ContDiff ℝ 1 e := (ContinuousLinearMap.single ℝ (fun _ : Fin 3 => ℝ) 0).contDiff
  have cs : ∀ n, ContDiff ℝ 1 fun s => (ptS (G n (e s)) (G1 n _)).v := fun n =>
    coL.contDiff.comp (((G2 n).of_le (by norm_num)).comp ce)
  refine ⟨fun n s => ptS (G n (e s)) (G1 n _), cs, fun n => ⟨isEmbedding_v.continuous_iff.2 (cs n).continuous, fun s => ?_⟩, fun ε hε => ?_⟩
  · have : G n (e (s + 1)) = G n (e s) := by
      show G n (Pi.single 0 (s + 1)) = _
      rw [Pi.single_add]; exact Gp n _ _
    simp only [this]
  · filter_upwards [Gu ε hε] with n hn s
    have := hn (e s)
    rw [← norm_qF, map_sub, qF_ptS]
    simpa [e] using this

/-- Stereographic images of uniformly close curves are uniformly close. -/
lemma eventually_stereo_close {γ : ℝ → S3} (h : S3.ClosedCurve 1 γ) {p : S3} (hp : ∀ s ∈ Icc (0 : ℝ) 1, γ s ≠ p) {C : ℕ → ℝ → S3}
    (hC : ∀ ε > 0, ∀ᶠ n in atTop, ∀ s ∈ Icc (0 : ℝ) 1, ‖(C n s).v - (γ s).v‖ ≤ ε) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ s ∈ Icc (0 : ℝ) 1, C n s ≠ p ∧ ‖stereo p (C n s) - stereo p (γ s)‖ < ε := by
  let f : E4 → E3 := fun x i => comp (-p.v) x i / (1 - inner ℝ p.v x)
  have cf : ContinuousOn f {x | 1 - inner ℝ p.v x ≠ 0} := by
    refine continuousOn_pi.2 fun i => ContinuousOn.div ?_ (by fun_prop) fun x hx => hx
    have : Continuous fun x : E4 => comp (-p.v) x i := by
      fin_cases i <;> simp only [comp] <;> fun_prop
    exact this.continuousOn
  have ho : IsOpen {x : E4 | 1 - inner ℝ p.v x ≠ 0} := isOpen_ne_fun (by fun_prop) continuous_const
  have hK : IsCompact ((fun s => (γ s).v) '' Icc (0 : ℝ) 1) := isCompact_Icc.image_of_continuousOn h.cont
  have ne : ∀ {x : S3}, x ≠ p ↔ 1 - inner ℝ p.v x.v ≠ 0 := fun {x} => by
    rw [sub_ne_zero, ne_comm (a := (1 : ℝ)), not_iff_not, inner_eq_one_iff_of_norm_one p.norm_v x.norm_v]
    exact ⟨fun h => by rw [h], fun h => S3.ext h.symm⟩
  have hs : (fun s => (γ s).v) '' Icc (0 : ℝ) 1 ⊆ {x | 1 - inner ℝ p.v x ≠ 0} := by
    rintro _ ⟨s, hs, rfl⟩; exact ne.1 (hp s hs)
  obtain ⟨δ, hδ, hd⟩ := hK.exists_cthickening_subset_open ho hs
  have hT : IsCompact (Metric.cthickening δ ((fun s => (γ s).v) '' Icc (0 : ℝ) 1)) := hK.cthickening
  obtain ⟨η, hη, hu⟩ := Metric.uniformContinuousOn_iff.1 (hT.uniformContinuousOn_of_continuous (cf.mono hd)) ε hε
  filter_upwards [hC (min δ (η / 2)) (lt_min hδ (half_pos hη))] with n hn s hs'
  have m0 : (γ s).v ∈ (fun s => (γ s).v) '' Icc (0 : ℝ) 1 := ⟨s, hs', rfl⟩
  have m1 : (C n s).v ∈ Metric.cthickening δ ((fun s => (γ s).v) '' Icc (0 : ℝ) 1) :=
    Metric.mem_cthickening_of_dist_le _ _ _ _ m0 (by rw [dist_eq_norm]; exact (hn s hs').trans (min_le_left _ _))
  refine ⟨ne.2 (hd m1), ?_⟩
  have := hu _ m1 _ (Metric.self_subset_cthickening _ m0) (by
    rw [dist_eq_norm]; exact ((hn s hs').trans (min_le_right _ _)).trans_lt (half_lt_self hη))
  rwa [dist_eq_norm] at this

/-- **Linking numbers do not change under small changes of one curve.** -/
theorem eventually_link_eq {γ η : ℝ → S3} (h : S3.ClosedCurve 1 γ) (h' : S3.ClosedCurve 1 η) (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, γ s ≠ η t)
    {p : S3} (hp : ∀ s ∈ Icc (0 : ℝ) 1, γ s ≠ p) (hp' : ∀ s ∈ Icc (0 : ℝ) 1, η s ≠ p) {C : ℕ → ℝ → S3} (cC : ∀ n, S3.ClosedCurve 1 (C n))
    (hC : ∀ ε > 0, ∀ᶠ n in atTop, ∀ s ∈ Icc (0 : ℝ) 1, ‖(C n s).v - (γ s).v‖ ≤ ε) :
    ∀ᶠ n in atTop, (∀ s ∈ Icc (0 : ℝ) 1, C n s ≠ p) ∧ link p 1 1 (C n) η = link p 1 1 γ η := by
  have c1 := h.stereo hp
  have c2 := h'.stereo hp'
  obtain ⟨δ, hδ, hb⟩ : ∃ δ > 0, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, δ ≤ ‖stereo p (γ s) - stereo p (η t)‖ := by
    obtain ⟨q, hq, hm⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMinOn (s := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ⟨(0, 0), by simp⟩
      (f := fun q => ‖stereo p (γ q.1) - stereo p (η q.2)‖)
      ((c1.cont.comp continuousOn_fst fun q hq => hq.1).sub (c2.cont.comp continuousOn_snd fun q hq => hq.2)).norm
    refine ⟨_, norm_pos_iff.2 (sub_ne_zero.2 fun e => hd _ hq.1 _ hq.2 (stereo_inj (hp _ hq.1) (hp' _ hq.2) e)), fun s hs t ht => hm (a := (s, t)) ⟨hs, ht⟩⟩
  filter_upwards [eventually_stereo_close h hp hC (half_pos hδ)] with n hn
  refine ⟨fun s hs => (hn s hs).1, ?_⟩
  exact (gaussInt_eq_of_close c1 ((cC n).stereo fun s hs => (hn s hs).1) c2 c2 hb (fun s hs => (hn s hs).2)
    fun t _ => by rw [sub_self, norm_zero]; exact half_pos hδ).symm

/-- The linking number is symmetric. -/
lemma link_symm (p : S3) (γ η : ℝ → S3) : link p 1 1 γ η = link p 1 1 η γ := by
  rw [link, link, gaussInt, gaussInt, Measure.volume_eq_prod, ← setIntegral_prod_swap]
  exact integral_congr_ae (Eventually.of_forall fun q => gauss_symm _ _ _ _)

lemma isLink_symm {γ η : ℝ → S3} {n : ℤ} (h : IsLink γ η n) : IsLink η γ n := fun p h1 h2 => by rw [link_symm]; exact h p h2 h1

/-- **The linking number exists.** -/
theorem exists_isLink {γ η : ℝ → S3} (h : S3.ClosedCurve 1 γ) (h' : S3.ClosedCurve 1 η) (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, γ s ≠ η t) :
    ∃ n : ℤ, IsLink γ η n := by
  obtain ⟨⟨p, h1, h2⟩, he⟩ := DeTurckGluck.link_eq_link h h' hd
  obtain ⟨n, hn⟩ := gauss_linking.1 _ _ (h.stereo h1) (h'.stereo h2) fun s hs t ht e => hd s hs t ht (stereo_inj (h1 s hs) (h2 t ht) e)
  exact ⟨n, fun q q1 q2 => (he q p q1 q2 h1 h2).trans hn⟩

lemma IsLink.unique {γ η : ℝ → S3} (h : S3.ClosedCurve 1 γ) (h' : S3.ClosedCurve 1 η) {n m : ℤ} (hn : IsLink γ η n) (hm : IsLink γ η m) : n = m := by
  obtain ⟨p, h1, h2⟩ := S3.exists_off_curves h h'
  exact_mod_cast (hn p h1 h2).symm.trans (hm p h1 h2)

end QOU.TripleLinking
