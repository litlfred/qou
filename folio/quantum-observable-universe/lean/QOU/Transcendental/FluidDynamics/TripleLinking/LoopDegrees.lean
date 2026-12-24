import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation

/-!
# The degrees of the characteristic map along a continuous loop

For fixed smooth closed curves `X`, `Y`, the degrees of the characteristic map along a continuous loop `c` in the complement of `X`, `Y` exist
(`exists_hasDegs_charQ`), and are the linking numbers when `c` has a bounded derivative (`hasDegs_charQ_link`).

-- Ref: [dgkmsv2009] §2 and Theorem A.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- Two disjoint smooth closed curves of period `1`. -/
structure CurvePair (X Y : ℝ → S3) : Prop where
  smoothX : ContDiff ℝ 1 fun s => (X s).v
  smoothY : ContDiff ℝ 1 fun s => (Y s).v
  perX : ∀ s, X (s + 1) = X s
  perY : ∀ s, Y (s + 1) = Y s
  disj : ∀ s t, X s ≠ Y t

/-- The complement of the two curves. -/
def Off (X Y : ℝ → S3) : Set S3 := {z | (∀ s, X s ≠ z) ∧ ∀ s, Y s ≠ z}

lemma CurvePair.curveX {X Y : ℝ → S3} (h : CurvePair X Y) : PerCurve X := ⟨isEmbedding_v.continuous_iff.2 h.smoothX.continuous, h.perX⟩

lemma CurvePair.curveY {X Y : ℝ → S3} (h : CurvePair X Y) : PerCurve Y := ⟨isEmbedding_v.continuous_iff.2 h.smoothY.continuous, h.perY⟩

/-- The characteristic map along continuous curves is continuous. -/
lemma continuous_charMap {A : Type*} [TopologicalSpace A] {x y z : A → S3} (hx : Continuous x) (hy : Continuous y) (hz : Continuous z)
    (hxy : ∀ a, x a ≠ y a) (hyz : ∀ a, y a ≠ z a) (hzx : ∀ a, z a ≠ x a) : Continuous fun a => charMap (x a) (y a) (z a) := by
  have key : ∀ {X Y Z : Fin 4 → A → ℝ}, (∀ i, Continuous (X i)) → (∀ i, Continuous (Y i)) → (∀ i, Continuous (Z i)) →
      Continuous fun e => charF (fun i => X i e) (fun i => Y i e) fun i => Z i e := by
    intro X Y Z hX hY hZ
    refine continuous_pi fun i => ?_
    fin_cases i <;> simp only [charF, dotF, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_three] <;> fun_prop
  have co : ∀ {w : A → S3}, Continuous w → ∀ i : Fin 4, Continuous fun a => (w a).v i := fun hw i =>
    (EuclideanSpace.proj i : E4 →L[ℝ] ℝ).continuous.comp (isEmbedding_v.continuous.comp hw)
  have c : Continuous fun a => confF (x a) (y a) (z a) := key (co hx) (co hy) (co hz)
  have h0 : ∀ a, confF (x a) (y a) (z a) ≠ 0 := fun a => confF_ne (hxy a).symm (hzx a) (hyz a)
  have cn : Continuous nrm := (continuous_norm.comp (EuclideanSpace.equiv (Fin 3) ℝ).symm.continuous)
  exact ((cn.comp c).inv₀ fun a => nrm_ne (h0 a)).smul c

/-- A homotopy of loops in the complement gives a homotopy of the characteristic maps. -/
lemma iHtp_charQ {X Y : ℝ → S3} (h : CurvePair X Y) {C : ℝ × ℝ → S3} (cC : Continuous C) (pC : ∀ τ s, C (τ, s + 1) = C (τ, s))
    (oC : ∀ q, C q ∈ Off X Y) : IHtp (charQ X Y fun s => C (0, s)) (charQ X Y fun s => C (1, s)) := by
  refine ⟨fun q => qI (charMap (X (q.2 0)) (Y (q.2 1)) (C (q.1, q.2 2))), ?_, fun τ x i => congrArg qI ?_, fun q => ⟨isIm_quatI _, ?_⟩, fun _ => rfl, fun _ => rfl⟩
  · refine qI.continuous.comp (continuous_charMap (h.curveX.cont.comp (by fun_prop)) (h.curveY.cont.comp (by fun_prop)) (cC.comp (by fun_prop))
      (fun _ => h.disj _ _) (fun _ => (oC _).2 _) fun _ => ((oC _).1 _).symm)
  · fin_cases i <;> simp [h.perX, h.perY, pC]
  · rw [norm_qI]; exact nrm_unitV (confF_ne (h.disj _ _).symm ((oC _).1 _).symm ((oC _).2 _))

lemma IHtp.trans_hasDegs {G G' : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : IHtp G G') (h' : SphMap G' p) : HasDegs G p := ⟨G', h', h⟩

/-- A loop close to `c` is homotopic to `c` in the complement, by a homotopy that rests where the two loops agree. -/
lemma exists_near_htp {X Y c : ℝ → S3} (h : CurvePair X Y) (hc : PerCurve c) (o : ∀ s, c s ∈ Off X Y) :
    ∃ ε > 0, ∀ c' : ℝ → S3, PerCurve c' → (∀ s, ‖(c' s).v - (c s).v‖ ≤ ε) →
      ∃ C : ℝ × ℝ → S3, Continuous C ∧ (∀ τ s, C (τ, s + 1) = C (τ, s)) ∧ (∀ q, C q ∈ Off X Y) ∧ (∀ s, C (0, s) = c s) ∧ (∀ s, C (1, s) = c' s) ∧
        ∀ s, c' s = c s → ∀ τ, C (τ, s) = c s := by
  have dist : ∀ {X : ℝ → S3}, PerCurve X → (∀ s t, X s ≠ c t) → ∃ δ > 0, ∀ s t, δ ≤ ‖(X s).v - (c t).v‖ := fun {X} hX hne => by
    have cX := isEmbedding_v.continuous.comp hX.cont
    have cc := isEmbedding_v.continuous.comp hc.cont
    obtain ⟨q, hq, hm⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMinOn (s := Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ⟨(0, 0), by simp⟩
      (f := fun q => ‖(X q.1).v - (c q.2).v‖) ((cX.comp continuous_fst).sub (cc.comp continuous_snd)).norm.continuousOn
    refine ⟨_, norm_pos_iff.2 (sub_ne_zero.2 fun e => hne q.1 q.2 (S3.ext e)), fun s t => ?_⟩
    have fr : ∀ {c : ℝ → S3}, (∀ s, c (s + 1) = c s) → ∀ s, c s = c (Int.fract s) := fun {c} hp s => by
      have : Function.Periodic c 1 := hp
      rw [Int.fract]; simpa using (this.sub_int_mul_eq ⌊s⌋ (x := s)).symm
    rw [fr hX.per s, fr hc.per t]
    exact hm (a := (Int.fract s, Int.fract t)) ⟨⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, Int.fract_nonneg _, (Int.fract_lt_one _).le⟩
  obtain ⟨δ, hδ, h1⟩ := dist h.curveX fun s t => (o t).1 s
  obtain ⟨δ', hδ', h2⟩ := dist h.curveY fun s t => (o t).2 s
  let ε := min (1 / 4) (min (δ / 4) (δ' / 4))
  have hε : 0 < ε := by positivity
  refine ⟨ε, hε, fun c' hc' hn => ?_⟩
  let A : ℝ × ℝ → ℍ[ℝ] := fun q => qF (c q.2).v + cla q.1 • qF ((c' q.2).v - (c q.2).v)
  have cc : Continuous (cla : ℝ → ℝ) := continuous_const.max (continuous_id.min continuous_const)
  have c1 : Continuous fun q : ℝ × ℝ => (c q.2).v := (isEmbedding_v.continuous.comp hc.cont).comp continuous_snd
  have c2 : Continuous fun q : ℝ × ℝ => (c' q.2).v := (isEmbedding_v.continuous.comp hc'.cont).comp continuous_snd
  have cA : Continuous A := (qF.continuous.comp c1).add ((cc.comp continuous_fst).smul (qF.continuous.comp (c2.sub c1)))
  have hA : ∀ q, ‖A q - qF (c q.2).v‖ ≤ ε := fun q => by
    simp only [A]
    rw [add_sub_cancel_left, norm_smul, norm_qF, Real.norm_of_nonneg (cla_mem _).1]
    exact (mul_le_of_le_one_left (norm_nonneg _) (cla_mem _).2).trans (hn _)
  have n1 : ∀ s, ‖qF (c s).v‖ = 1 := fun s => by rw [norm_qF, (c s).norm_v]
  have A0 : ∀ q, A q ≠ 0 := fun q e => by
    have := hA q
    rw [e, zero_sub, norm_neg, n1] at this
    have : ε ≤ 1 / 4 := min_le_left _ _
    linarith
  let C : ℝ × ℝ → S3 := fun q => ptS (nrmQ (A q)) (norm_nrmQ (A0 q))
  have hC : ∀ q, ‖(C q).v - (c q.2).v‖ ≤ 2 * ε := fun q => by
    rw [← norm_qF, map_sub, qF_ptS]
    exact (norm_nrmQ_sub_le (A0 q) (n1 _)).trans (mul_le_mul_of_nonneg_left (hA q) zero_le_two)
  refine ⟨C, isEmbedding_v.continuous_iff.2 ?_, fun τ s => ?_, fun q => ⟨fun s e => ?_, fun s e => ?_⟩, fun s => ?_, fun s => ?_, fun s e τ => ?_⟩
  · have : Continuous fun q => nrmQ (A q) := continuous_iff_continuousAt.2 fun q =>
      ContinuousAt.comp (f := A) (contDiffAt_nrmQ (A0 q)).continuousAt cA.continuousAt
    exact coL.continuous.comp this
  · simp only [C, A, hc.per, hc'.per]
  · have a := h1 s q.2
    have b := hC q
    rw [e] at a
    have : ε ≤ δ / 4 := (min_le_right _ _).trans (min_le_left _ _)
    linarith
  · have a := h2 s q.2
    have b := hC q
    rw [e] at a
    have : ε ≤ δ' / 4 := (min_le_right _ _).trans (min_le_right _ _)
    linarith
  · have : nrmQ (A (0, s)) = qF (c s).v := by
      simp only [A, show cla (0 : ℝ) = 0 by simp [cla], zero_smul, add_zero]
      rw [nrmQ, n1, inv_one, one_smul]
    refine S3.ext (coL.symm.injective ?_)
    exact this
  · have : nrmQ (A (1, s)) = qF (c' s).v := by
      simp only [A, show cla (1 : ℝ) = 1 by simp [cla], one_smul, ← map_add, add_sub_cancel]
      rw [nrmQ, norm_qF, (c' s).norm_v, inv_one, one_smul]
    refine S3.ext (coL.symm.injective ?_)
    exact this
  · have : nrmQ (A (τ, s)) = qF (c s).v := by
      simp only [A, e, sub_self, map_zero, smul_zero, add_zero]
      rw [nrmQ, n1, inv_one, one_smul]
    refine S3.ext (coL.symm.injective ?_)
    exact this

/-- **The degrees along a continuous loop exist**, and are the linking numbers of the loop. -/
theorem exists_hasDegs_charQ {X Y c : ℝ → S3} (h : CurvePair X Y) {r : ℤ} (hr : IsLink X Y r) (hc : PerCurve c) (o : ∀ s, c s ∈ Off X Y) :
    ∃ p q : ℤ, HasDegs (charQ X Y c) ![p, q, r] ∧
      ∀ γ : ℝ → S3, S3.ClosedCurve 1 γ → (∀ s ∈ Icc (0 : ℝ) 1, γ s = c s) → IsLink γ Y p ∧ IsLink γ X q := by
  obtain ⟨C, sC, pC, uC⟩ := hc.exists_smooth
  obtain ⟨ε, hε, hn⟩ := exists_near_htp h hc o
  have cC := fun n => closedCurve_of_smooth (sC n) (pC n).per
  have cX := closedCurve_of_smooth h.smoothX h.perX
  have cY := closedCurve_of_smooth h.smoothY h.perY
  have key : ∀ n, (∀ s, ‖(C n s).v - (c s).v‖ ≤ ε) → ∃ p q : ℤ, IsLink (C n) Y p ∧ IsLink (C n) X q ∧ HasDegs (charQ X Y c) ![p, q, r] := fun n hn' => by
    obtain ⟨H, cH, pH, oH, H0, H1, -⟩ := hn _ (pC n) hn'
    have oC : ∀ s, C n s ∈ Off X Y := fun s => H1 s ▸ oH _
    obtain ⟨p, hp⟩ := exists_isLink (cC n) cY fun s _ t _ => ((oC s).2 t).symm
    obtain ⟨q, hq⟩ := exists_isLink (cC n) cX fun s _ t _ => ((oC s).1 t).symm
    have sm := sphMap_charQ h.smoothX h.smoothY (sC n) h.perX h.perY (pC n).per h.disj (fun t u => (oC u).2 t) (fun u s => ((oC u).1 s).symm)
      (isLink_symm hp) hq hr
    have ht := iHtp_charQ h cH pH oH
    simp only [H0, H1] at ht
    exact ⟨p, q, hp, hq, ht.trans_hasDegs sm⟩
  have ev : ∀ᶠ n in atTop, ∀ s, ‖(C n s).v - (c s).v‖ ≤ ε := uC ε hε
  by_cases hg : ∃ γ : ℝ → S3, S3.ClosedCurve 1 γ ∧ ∀ s ∈ Icc (0 : ℝ) 1, γ s = c s
  · obtain ⟨γ, cγ, eγ⟩ := hg
    have near : ∀ {γ : ℝ → S3}, (∀ s ∈ Icc (0 : ℝ) 1, γ s = c s) → ∀ ε > 0, ∀ᶠ n in atTop, ∀ s ∈ Icc (0 : ℝ) 1, ‖(C n s).v - (γ s).v‖ ≤ ε :=
      fun {γ} eγ ε hε => (uC ε hε).mono fun n hn s hs => by rw [eγ s hs]; exact hn s
    have tr : ∀ {γ Z : ℝ → S3}, S3.ClosedCurve 1 γ → (∀ s ∈ Icc (0 : ℝ) 1, γ s = c s) → S3.ClosedCurve 1 Z →
        (∀ s t, Z s ≠ c t) → ∀ᶠ n in atTop, ∀ m, IsLink (C n) Z m → IsLink γ Z m := fun {γ Z} cγ eγ cZ hd => by
      have hd' : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, γ s ≠ Z t := fun s hs t _ => by rw [eγ s hs]; exact (hd t s).symm
      obtain ⟨p, h1, h2⟩ := S3.exists_off_curves cγ cZ
      obtain ⟨m, hm⟩ := exists_isLink cγ cZ hd'
      filter_upwards [eventually_link_eq cγ cZ hd' h1 h2 cC (near eγ)] with n hn m' hm'
      have : (m' : ℝ) = m := (hm' p hn.1 h2).symm.trans (hn.2.trans (hm p h1 h2))
      rwa [Int.cast_injective this]
    obtain ⟨n, n1, n2, n3⟩ := (ev.and ((tr cγ eγ cY fun s t => (o t).2 s).and (tr cγ eγ cX fun s t => (o t).1 s))).exists
    obtain ⟨p, q, hp, hq, hG⟩ := key n n1
    refine ⟨p, q, hG, fun γ' cγ' eγ' => ?_⟩
    obtain ⟨n', n1', n2', n3', n4', n5'⟩ := (ev.and ((tr cγ eγ cY fun s t => (o t).2 s).and ((tr cγ eγ cX fun s t => (o t).1 s).and
      ((tr cγ' eγ' cY fun s t => (o t).2 s).and (tr cγ' eγ' cX fun s t => (o t).1 s))))).exists
    obtain ⟨p', q', hp', hq', -⟩ := key n' n1'
    rw [(n2 p hp).unique cγ cY (n2' p' hp'), (n3 q hq).unique cγ cX (n3' q' hq')]
    exact ⟨n4' p' hp', n5' q' hq'⟩
  · obtain ⟨n, hn'⟩ := ev.exists
    obtain ⟨p, q, -, -, hG⟩ := key n hn'
    exact ⟨p, q, hG, fun γ cγ eγ => absurd ⟨γ, cγ, eγ⟩ hg⟩

end QOU.TripleLinking
