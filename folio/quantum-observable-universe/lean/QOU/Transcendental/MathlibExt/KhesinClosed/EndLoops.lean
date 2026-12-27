import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePath

/-!
# The loops of a closed orbit as families

The loops `legLoop` through a point of the chart are a family that is spread out off that point
(`fam_leg`). The paths through a middle point form a path system (`isPathSystem_midPath`).

Archimedean step: T1 paths of bounded speed have bounded length
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M}

/-- A bound for all points of the chart that occur. -/
def bd (A B z : R3) : ℝ := 1 + nrm A + nrm B + nrm z

section points

variable (hρ : Legs I ν k ρ)

include hρ

omit [IsManifold I ∞ M] [BorelSpace M]

lemma nrm_tip (A B z : R3) (x : M) : nrm (tip k ρ x) ≤ bd A B z := by
  have := (hρ.src x).2
  unfold tip bd
  linarith [nrm_nonneg A, nrm_nonneg B, nrm_nonneg z]

lemma nrm_mid (A B z : R3) (x : M) : nrm (mid A B (tip k ρ x)) ≤ bd A B z := by
  have h1 := nrm_add_le A (tip k ρ x 0 • B)
  rw [nrm_smul] at h1
  have h2 : |tip k ρ x 0| ≤ 1 := (abs_apply_le_nrm _ 0).trans (hρ.src x).2
  have h3 := mul_le_mul_of_nonneg_right h2 (nrm_nonneg B)
  unfold mid bd
  linarith [nrm_nonneg z]

omit hρ [ChartedSpace H M] [MeasurableSpace M] in
lemma nrm_end (A B z : R3) : nrm z ≤ bd A B z := by
  unfold bd; linarith [nrm_nonneg A, nrm_nonneg B]

lemma quad_seg (A B z : R3) (x' x : M) (i : Fin 4) : ∃ p q : R3, nrm p ≤ bd A B z ∧
    nrm q ≤ bd A B z ∧ quad k ρ A B z x' x i = cseg k p q := by
  fin_cases i
  exacts [⟨_, _, nrm_tip hρ A B z x', nrm_mid hρ A B z x, rfl⟩,
    ⟨_, _, nrm_mid hρ A B z x, nrm_tip hρ A B z x, rfl⟩,
    ⟨_, _, nrm_end A B z, nrm_tip hρ A B z x, rfl⟩,
    ⟨_, _, nrm_tip hρ A B z x', nrm_end A B z, rfl⟩]

end points

section measurable

lemma measurable_mid {Z : Type*} [MeasurableSpace Z] {w : Z → R3} (hw : Measurable w) (A B : R3) :
    Measurable fun z => mid A B (w z) :=
  measurable_const.add (((measurable_pi_apply (0 : Fin 3)).comp hw).smul measurable_const)

omit [IsManifold I ∞ M] in
lemma measurable_cseg (hk : SmoothChart I k) {Z : Type*} [MeasurableSpace Z] {p q : Z → R3}
    {t : Z → ℝ}
    (hp : Measurable p) (hq : Measurable q) (ht : Measurable t) :
    Measurable fun z => cseg k (p z) (q z) (t z) :=
  hk.smooth_symm.continuous.measurable.comp (hp.add (ht.smul (hq.sub hp)))

lemma measurable_jn' {Z Y : Type*} [MeasurableSpace Z] [MeasurableSpace Y] {f f' : Z → ℝ → Y}
    (h : Measurable fun z : Z × ℝ => f z.1 z.2) (h' : Measurable fun z : Z × ℝ => f' z.1 z.2) :
    Measurable fun z : Z × ℝ => jn (f z.1) (f' z.1) z.2 :=
  Measurable.ite (measurableSet_le measurable_snd measurable_const)
    (h.comp (measurable_fst.prodMk (measurable_snd.const_mul 2)))
      (h'.comp (measurable_fst.prodMk ((measurable_snd.const_mul 2).sub_const 1)))

end measurable

section families

variable [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

include hρ in
omit [IsManifold I ∞ M] [CompactSpace M] in
lemma Legs.joint : Measurable fun z : M × ℝ => ρ z.1 z.2 := by
  have h1 := measurable_cut ((hρ.fam (k.symm 0)).meas ()) fun x =>
    continuousOn_of_piecewise (hρ.piecewise x)
  have h2 : (fun z : M × ℝ => ρ z.1 z.2) = fun z => ρ z.1 (KhesinClosed.cut z.2) :=
    funext fun z => hρ.cut z.1 z.2
  rw [h2]; exact h1

include hρ in
omit [IsManifold I ∞ M] [CompactSpace M] in
lemma Legs.tip_meas : Measurable (tip k ρ) :=
  measurable_chart_comp ((hρ.fam (k.symm 0)).meas () 1 ⟨zero_le_one, le_rfl⟩) hρ.src

include hk hρ

omit [IsManifold I ∞ M] [CompactSpace M] in
lemma measurable_quad {Z : Type*} [MeasurableSpace Z] {x' x : Z → M} (hx' : Measurable x')
    (hx : Measurable x) (A B z : R3) (i : Fin 4) {t : Z → ℝ} (ht : Measurable t) :
    Measurable fun w => quad k ρ A B z (x' w) (x w) i (t w) := by
  have h1 := hρ.tip_meas.comp hx'
  have h2 := hρ.tip_meas.comp hx
  have h3 := measurable_mid h2 A B
  fin_cases i
  exacts [measurable_cseg hk h1 h3 ht, measurable_cseg hk h3 h2 ht,
    measurable_cseg hk measurable_const h2 ht, measurable_cseg hk h1 measurable_const ht]

omit [CompactSpace M] in
include hI in
/-- **The paths through a middle point form a path system.** -/
theorem isPathSystem_midPath (A B : R3) :
    IsPathSystem I (midPath k ρ A B) := by
  refine ⟨isPath_midPath hk hρ A B, fun G hG => ?_, ?_⟩
  · have hℓ := isGauge_len hI hG
    obtain ⟨C, hC, h1⟩ := (hρ.fam (k.symm 0)).speed _ hℓ
    obtain ⟨D, hD, h2⟩ := speed_cseg hℓ hk (bd A B 0)
    have h3 : ∀ x' x, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → len G (midPath k ρ A B x' x t)
        (vel (midPath k ρ A B x' x) t) ≤ 2 * (C + 2 * (2 * (D + D) + C)) := fun x' x => by
      have j1 : brk k ρ A B x' x 1 = rev 1 (ρ x) 0 := by
        rw [brk_one, hρ.symm_tip, rev, sub_zero]
      have b1 := piecewise_brk (ρ := ρ) hk A B x' x
      have b2 := piecewiseC1_rev (hρ.piecewise x)
      refine speed_jn hℓ (hρ.piecewise x') (piecewiseC1_jn b1 b2 j1) hC (by positivity) (h1 () x')
        (speed_jn hℓ b1 b2 (by positivity) hC (speed_jn hℓ (piecewiseC1_cseg hk _ _)
          (piecewiseC1_cseg hk _ _) hD hD ?_ ?_) (speed_rev hℓ (hρ.piecewise x) (h1 () x)))
      · exact Eventually.of_forall (h2 _ _ (nrm_tip hρ A B 0 x') (nrm_mid hρ A B 0 x))
      · exact Eventually.of_forall (h2 _ _ (nrm_mid hρ A B 0 x) (nrm_tip hρ A B 0 x))
    refine ⟨ENNReal.ofReal (2 * (C + 2 * (2 * (D + D) + C))), ENNReal.ofReal_ne_top,
      fun x' x => ?_⟩
    unfold curveLength
    refine (lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)).trans_eq (?_ :
      ∫⁻ _ in Icc (0 : ℝ) 1, ENNReal.ofReal (2 * (C + 2 * (2 * (D + D) + C))) = _)
    · filter_upwards [h3 x' x] with t h ht using ENNReal.ofReal_le_ofReal (h ht)
    · simp
  · have t1 : Measurable fun z : (M × M) × ℝ => tip k ρ z.1.1 :=
      hρ.tip_meas.comp measurable_fst.fst
    have t2 : Measurable fun z : (M × M) × ℝ => tip k ρ z.1.2 :=
      hρ.tip_meas.comp measurable_fst.snd
    have t3 := measurable_mid t2 A B
    refine measurable_jn' (f := fun r : M × M => ρ r.1) (f' := fun r : M × M =>
      jn (brk k ρ A B r.1 r.2) (rev 1 (ρ r.2)))
      (hρ.joint.comp (measurable_fst.fst.prodMk measurable_snd)) ?_
    refine measurable_jn' (f := fun r : M × M => brk k ρ A B r.1 r.2) (f' := fun r : M × M =>
      rev 1 (ρ r.2)) ?_ (hρ.joint.comp (measurable_fst.snd.prodMk (measurable_const.sub
        measurable_snd)))
    exact measurable_jn' (f := fun r : M × M => cseg k (tip k ρ r.1) (mid A B (tip k ρ r.2)))
      (f' := fun r : M × M => cseg k (mid A B (tip k ρ r.2)) (tip k ρ r.2))
      (measurable_cseg hk t1 t3 measurable_snd) (measurable_cseg hk t3 t2 measurable_snd)

include hI hμ hν

omit [CompactSpace M] in
/-- The legs, continued to a point of the chart. -/
theorem fam_cone_leg (z : R3) : Fam I ν (k.symm z) fun (_ : Unit) x => cone k ρ z x := by
  obtain ⟨C, hC, h1⟩ := hρ.spread
  have h2 := fam_cone hI hμ hν hk (P := Unit) (u := fun _ x => ρ x 1)
    (fun _ => (hρ.fam (k.symm 0)).meas () 1 ⟨zero_le_one, le_rfl⟩) (fun _ => hρ.src) hC
    (fun _ => h1 1 ⟨zero_le_one, le_rfl⟩) z
  exact (hρ.fam (k.symm z)).jn h2 fun _ x => by
    exact (hρ.symm_tip x).symm.trans (cseg_zero _ _ _).symm

/-- **The unit loops** of the orbits. -/
theorem fam_leg {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g) (z : R3) :
    Fam I ν (k.symm z) fun (p : Icc (0 : ℝ) 1) x => legLoop g (cone k ρ z) p x := by
  have h1 := fam_cone_leg hI hμ hν hk hρ z
  have hc := isPath_cone hk hρ z
  refine (fam_orbit h hν hg (k.symm z)).jn ((h1.comp (fun _ : Icc (0 : ℝ) 1 => ())
    (φ := fun p => g p) fun p => flow_pres h hν hg p).jn ((h1.comp (fun _ : Icc (0 : ℝ) 1 => ())
      (φ := fun _ x => x) fun _ => MeasurePreserving.id ν).rev) fun p x => ?_) fun p x => ?_
  · beta_reduce
    rw [(hc _).2.1, rev, sub_zero, (hc x).2.1]
  · beta_reduce
    rw [jn_left _ _ (by norm_num), mul_zero, (hc _).1, mul_one]

end families

end

end MathlibExt.KhesinClosed
