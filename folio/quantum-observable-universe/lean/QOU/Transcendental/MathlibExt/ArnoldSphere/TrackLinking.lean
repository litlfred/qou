import QOU.Transcendental.MathlibExt.AsymptoticLinking.HelicityAsymptoticLinking

/-!
# Asymptotic linking for a flow on a finite measure space with positions in `ℝ³`

`g` is a measure-preserving flow on a finite measure space `Ω`, and `X : Ω → ℝ³` a measurable map
such that `t ↦ X (g_t ω)` has the velocity `v (g_t ω)` (`Track`). The orbits in `ℝ³` are closed by
straight chords. Assume that `F(ω, ω') = K(X ω - X ω') · (v ω × v ω')` is integrable, and that
Gauss's integral of an orbit against a segment is bounded on average, uniformly in the segment.
Then the normalised linking integrals converge in `L¹(Ω × Ω)`, and the integral of the limit is
`∬ F` (`Track.asymptotic_linking`).

For a flow on a closed `3`-manifold that is `ℝ³` up to a null set, `X` is the chart.

Archimedean step: T2 splitting of the loop integral, on a finite measure space
-/

open MeasureTheory Filter Topology Set Real
open scoped ENNReal
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.ArnoldSphere

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

/-- Positions in `ℝ³` for a flow, with their velocities. -/
structure Track (G : MFlow μ) where
  X : Ω → E3
  v : Ω → E3
  measX : Measurable X
  measV : Measurable v
  deriv : ∀ ω t, HasDerivAt (fun s => X (G.g s ω)) (v (G.g t ω)) t

namespace Track

variable {G : MFlow μ} (Q : Track G)

/-- The orbit for the time `S`, closed by the chord in unit time. -/
noncomputable def loop (S : ℝ) (ω : Ω) (s : ℝ) : E3 :=
  if s ≤ S then Q.X (G.g s ω) else Q.X (G.g S ω) + (s - S) • (Q.X ω - Q.X (G.g S ω))

/-- The velocity of `loop`. -/
noncomputable def loopV (S : ℝ) (ω : Ω) (s : ℝ) : E3 :=
  if s ≤ S then Q.v (G.g s ω) else Q.X ω - Q.X (G.g S ω)

lemma hasDerivAt_loop (S : ℝ) (ω : Ω) {s : ℝ} (hs : s ≠ S) :
    HasDerivAt (Q.loop S ω) (Q.loopV S ω s) s := by
  rcases lt_or_gt_of_ne hs with h | h
  · rw [loopV, if_pos h.le]
    refine (Q.deriv ω s).congr_of_eventuallyEq ?_
    filter_upwards [gt_mem_nhds h] with r hr
    rw [loop, if_pos (le_of_lt hr)]
  · rw [loopV, if_neg (not_le.2 h)]
    have h1 : HasDerivAt (fun r : ℝ => Q.X (G.g S ω) + (r - S) • (Q.X ω - Q.X (G.g S ω)))
        (Q.X ω - Q.X (G.g S ω)) s := by
      simpa using (((hasDerivAt_id s).sub_const S).smul_const
        (Q.X ω - Q.X (G.g S ω))).const_add (Q.X (G.g S ω))
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [lt_mem_nhds h] with r hr
    rw [loop, if_neg (not_le.2 hr)]

/-- Gauss's integral of the closed-up orbits. -/
noncomputable def linking (S T : ℝ) (p : Ω × Ω) : ℝ :=
  gaussInt (S + 1) (T + 1) (Q.loop S p.1) (Q.loop T p.2)

/-- Its density. -/
noncomputable def dens (S T : ℝ) (p : Ω × Ω) (q : ℝ × ℝ) : ℝ :=
  gauss (Q.loop S p.1 q.1) (Q.loop T p.2 q.2) (Q.loopV S p.1 q.1) (Q.loopV T p.2 q.2)

/-- The density for two orbits at time zero. -/
noncomputable def pair (p : Ω × Ω) : ℝ := gauss (Q.X p.1) (Q.X p.2) (Q.v p.1) (Q.v p.2)

lemma linking_eq (S T : ℝ) (p : Ω × Ω) :
    Q.linking S T p = ∫ q in Ioc 0 (S + 1) ×ˢ Ioc 0 (T + 1), Q.dens S T p q := by
  unfold linking gaussInt
  refine integral_congr_ae (ae_restrict_of_ae ?_)
  have h1 : ∀ᵐ q : ℝ × ℝ, q.1 ≠ S := by
    have : ∀ᵐ s : ℝ, s ≠ S := by simp [ae_iff]
    exact Measure.quasiMeasurePreserving_fst.ae this
  have h2 : ∀ᵐ q : ℝ × ℝ, q.2 ≠ T := by
    have : ∀ᵐ s : ℝ, s ≠ T := by simp [ae_iff]
    exact Measure.quasiMeasurePreserving_snd.ae this
  filter_upwards [h1, h2] with q hq1 hq2
  rw [(Q.hasDerivAt_loop S p.1 hq1).deriv, (Q.hasDerivAt_loop T p.2 hq2).deriv, dens]

lemma measurable_pair : Measurable Q.pair := by
  have h := measurable_gauss.comp (((Q.measX.comp measurable_fst).prodMk
    (Q.measX.comp measurable_snd)).prodMk ((Q.measV.comp measurable_fst).prodMk
      (Q.measV.comp measurable_snd)) : Measurable fun p : Ω × Ω =>
        ((Q.X p.1, Q.X p.2), (Q.v p.1, Q.v p.2)))
  exact h

lemma measurable_flow : Measurable fun q : Ω × ℝ => G.g q.2 q.1 := G.meas.comp measurable_swap

lemma measurable_flow_const (S : ℝ) : Measurable fun q : Ω × ℝ => G.g S q.1 :=
  G.meas.comp (measurable_const.prodMk measurable_fst)

lemma measurable_loop (S : ℝ) : Measurable fun q : Ω × ℝ => Q.loop S q.1 q.2 := by
  have h2 := Q.measX.comp (measurable_flow_const (G := G) S)
  exact Measurable.ite (measurableSet_le measurable_snd measurable_const)
    (Q.measX.comp measurable_flow)
    (h2.add ((measurable_snd.sub_const S).smul ((Q.measX.comp measurable_fst).sub h2)))

lemma measurable_loopV (S : ℝ) : Measurable fun q : Ω × ℝ => Q.loopV S q.1 q.2 :=
  Measurable.ite (measurableSet_le measurable_snd measurable_const)
    (Q.measV.comp measurable_flow)
    ((Q.measX.comp measurable_fst).sub (Q.measX.comp (measurable_flow_const (G := G) S)))

lemma measurable_dens (S T : ℝ) :
    Measurable fun r : (Ω × Ω) × ℝ × ℝ => Q.dens S T r.1 r.2 := by
  have p1 : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (r.1.1, r.2.1) := by fun_prop
  have p2 : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (r.1.2, r.2.2) := by fun_prop
  have h := measurable_gauss.comp ((((Q.measurable_loop S).comp p1).prodMk
    ((Q.measurable_loop T).comp p2)).prodMk (((Q.measurable_loopV S).comp p1).prodMk
      ((Q.measurable_loopV T).comp p2)))
  exact h

lemma dens_symm (S T : ℝ) (p : Ω × Ω) (q : ℝ × ℝ) : Q.dens S T p q = Q.dens T S p.swap q.swap := by
  unfold dens; rw [gauss_symm]; rfl

/-- **Chord against chord**: at most `1/2` for every pair of points. -/
lemma lintegral_cc_le (S T : ℝ) (p : Ω × Ω) :
    ∫⁻ q in Ioc S (S + 1) ×ˢ Ioc T (T + 1), ‖Q.dens S T p q‖ₑ ≤ ENNReal.ofReal (1 / 2) := by
  set a := Q.X (G.g S p.1)
  set b := Q.X (G.g T p.2)
  set u := Q.X p.1 - a with hu
  set v := Q.X p.2 - b with hv
  have hm : Measurable fun q : ℝ × ℝ => ENNReal.ofReal
      |gauss (a - S • u + q.1 • u) (b - T • v + q.2 • v) u v| :=
    (measurable_gauss.comp ((by fun_prop : Measurable fun q : ℝ × ℝ =>
      (a - S • u + q.1 • u, b - T • v + q.2 • v)).prodMk
        (measurable_const (a := (u, v))))).norm.ennreal_ofReal
  calc _ = ∫⁻ q in Ioc S (S + 1) ×ˢ Ioc T (T + 1), ENNReal.ofReal
        |gauss (a - S • u + q.1 • u) (b - T • v + q.2 • v) u v| := by
        refine setLIntegral_congr_fun (measurableSet_Ioc.prod measurableSet_Ioc) fun q hq => ?_
        rw [Real.enorm_eq_ofReal_abs, dens, loop, loop, loopV, loopV,
          if_neg (not_le.2 hq.1.1), if_neg (not_le.2 hq.2.1), if_neg (not_le.2 hq.1.1),
          if_neg (not_le.2 hq.2.1)]
        congr 3
        · change a + (q.1 - S) • u = _; module
        · change b + (q.2 - T) • v = _; module
    _ ≤ ∫⁻ q : ℝ × ℝ, ENNReal.ofReal |gauss (a - S • u + q.1 • u) (b - T • v + q.2 • v) u v| :=
        setLIntegral_le_lintegral _ _
    _ ≤ _ := by
        rw [Measure.volume_eq_prod, lintegral_prod_symm' _ hm]
        exact lintegral_lines_le _ _ _ _

lemma measurable_part (S T : ℝ) (R : Set (ℝ × ℝ)) :
    Measurable fun p : Ω × Ω => ∫⁻ q in R, ‖Q.dens S T p q‖ₑ :=
  Measurable.lintegral_prod_right' (f := fun r : (Ω × Ω) × ℝ × ℝ => ‖Q.dens S T r.1 r.2‖ₑ)
    (Q.measurable_dens S T).enorm

lemma measurable_dens_left (S T : ℝ) (p : Ω × Ω) : Measurable fun q => ‖Q.dens S T p q‖ₑ :=
  ((Q.measurable_dens S T).comp (measurable_prodMk_left (x := p))).enorm

/-- Gauss's integral of the point `ω`, moving with its velocity, against a segment. -/
noncomputable def seg (a u : E3) (ω : Ω) : ℝ≥0∞ :=
  ∫⁻ t in Ioc (0 : ℝ) 1, ‖gauss (Q.X ω) (a + t • u) (Q.v ω) u‖ₑ

lemma measurable_seg_aux (a u : E3) :
    Measurable fun r : Ω × ℝ => ‖gauss (Q.X r.1) (a + r.2 • u) (Q.v r.1) u‖ₑ := by
  have h := measurable_gauss.comp (((Q.measX.comp measurable_fst).prodMk
    ((by fun_prop : Measurable fun t : ℝ => a + t • u).comp measurable_snd)).prodMk
      ((Q.measV.comp measurable_fst).prodMk (measurable_const (a := u))) :
      Measurable fun r : Ω × ℝ => ((Q.X r.1, a + r.2 • u), (Q.v r.1, u)))
  exact h.enorm

lemma measurable_seg (a u : E3) : Measurable (Q.seg a u) :=
  Measurable.lintegral_prod_right'
    (f := fun r : Ω × ℝ => ‖gauss (Q.X r.1) (a + r.2 • u) (Q.v r.1) u‖ₑ) (Q.measurable_seg_aux a u)

lemma lintegral_shift {φ : ℝ → ℝ≥0∞} (hφ : Measurable φ) (T : ℝ) :
    ∫⁻ t in Ioc T (T + 1), φ (t - T) = ∫⁻ t in Ioc (0 : ℝ) 1, φ t := by
  have h2 := (measurePreserving_sub_right volume T).setLIntegral_comp_preimage
    (measurableSet_Ioc (a := (0 : ℝ)) (b := 1)) hφ
  rwa [preimage_sub_const_Ioc, zero_add, add_comm 1 T] at h2

lemma dens_oc {S T : ℝ} (x y : Ω) {s t : ℝ} (hs : s ≤ S) (ht : T < t) :
    Q.dens S T (x, y) (s, t) = gauss (Q.X (G.g s x))
      (Q.X (G.g T y) + (t - T) • (Q.X y - Q.X (G.g T y))) (Q.v (G.g s x))
      (Q.X y - Q.X (G.g T y)) := by
  rw [dens, loop, loop, loopV, loopV, if_pos hs, if_pos hs, if_neg (not_le.2 ht),
    if_neg (not_le.2 ht)]

/-- The part of the density with `x` on its orbit and `y` on its chord. -/
lemma lintegral_oc_eq (S T : ℝ) (x y : Ω) :
    ∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens S T (x, y) q‖ₑ =
      ∫⁻ s in Ioc 0 S, Q.seg (Q.X (G.g T y)) (Q.X y - Q.X (G.g T y)) (G.g s x) := by
  have h0 : ∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens S T (x, y) q‖ₑ =
      ∫⁻ s in Ioc 0 S, ∫⁻ t in Ioc T (T + 1), ‖Q.dens S T (x, y) (s, t)‖ₑ := by
    rw [Measure.volume_eq_prod, ← Measure.prod_restrict]
    exact lintegral_prod _ (Q.measurable_dens_left S T (x, y)).aemeasurable
  rw [h0]
  refine setLIntegral_congr_fun measurableSet_Ioc fun s hs => ?_
  have h1 : ∀ t ∈ Ioc T (T + 1), ‖Q.dens S T (x, y) (s, t)‖ₑ =
      ‖gauss (Q.X (G.g s x)) (Q.X (G.g T y) + (t - T) • (Q.X y - Q.X (G.g T y))) (Q.v (G.g s x))
        (Q.X y - Q.X (G.g T y))‖ₑ := fun t ht => by rw [Q.dens_oc x y hs.2 ht.1]
  refine (setLIntegral_congr_fun measurableSet_Ioc h1).trans ?_
  have hφ := (Q.measurable_seg_aux (Q.X (G.g T y)) (Q.X y - Q.X (G.g T y))).comp
    (measurable_prodMk_left (x := G.g s x))
  exact lintegral_shift hφ T

lemma lintegral_swap_set {f : ℝ × ℝ → ℝ≥0∞} (hf : Measurable f) {A B : Set ℝ}
    (hA : MeasurableSet A) (hB : MeasurableSet B) :
    ∫⁻ q in A ×ˢ B, f q.swap = ∫⁻ q in B ×ˢ A, f q := by
  have h1 : MeasurePreserving (Prod.swap : ℝ × ℝ → ℝ × ℝ) volume volume :=
    Measure.measurePreserving_swap
  have h3 := h1.setLIntegral_comp_preimage (hB.prod hA) hf
  rwa [preimage_swap_prod] at h3

variable [IsFiniteMeasure μ]

/-- **Orbit against chord.** -/
lemma lintegral_oc_le {M : ℝ≥0∞} (hM : ∀ a u : E3, ∫⁻ ω, Q.seg a u ω ∂μ ≤ M)
    (S T : ℝ) : ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens S T p q‖ₑ) ∂(μ.prod μ) ≤
      M * μ univ * ENNReal.ofReal S := by
  rw [lintegral_prod_symm' (fun p => ∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens S T p q‖ₑ)
    (Q.measurable_part S T _)]
  have h1 : ∀ y, ∫⁻ x, (∫⁻ q in Ioc 0 S ×ˢ Ioc T (T + 1), ‖Q.dens S T (x, y) q‖ₑ) ∂μ ≤
      M * ENNReal.ofReal S := by
    intro y
    simp only [Q.lintegral_oc_eq]
    have hk := Q.measurable_seg (Q.X (G.g T y)) (Q.X y - Q.X (G.g T y))
    have hb := hM (Q.X (G.g T y)) (Q.X y - Q.X (G.g T y))
    generalize Q.seg (Q.X (G.g T y)) (Q.X y - Q.X (G.g T y)) = k at hk hb
    rw [lintegral_lintegral_swap (f := fun x s => k (G.g s x))
      (hk.comp measurable_flow).aemeasurable]
    calc ∫⁻ s in Ioc 0 S, ∫⁻ x, k (G.g s x) ∂μ = ∫⁻ _ in Ioc 0 S, ∫⁻ x, k x ∂μ :=
          lintegral_congr fun s => (G.pres s).lintegral_comp hk
      _ ≤ ∫⁻ _ in Ioc 0 S, M := lintegral_mono fun _ => hb
      _ = _ := by rw [setLIntegral_const, Real.volume_Ioc, sub_zero]
  refine (lintegral_mono h1).trans (le_of_eq ?_)
  rw [lintegral_const]; ring

/-- **Chord against orbit.** -/
lemma lintegral_co_le {M : ℝ≥0∞} (hM : ∀ a u : E3, ∫⁻ ω, Q.seg a u ω ∂μ ≤ M)
    (S T : ℝ) : ∫⁻ p, (∫⁻ q in Ioc S (S + 1) ×ˢ Ioc 0 T, ‖Q.dens S T p q‖ₑ) ∂(μ.prod μ) ≤
      M * μ univ * ENNReal.ofReal T := by
  have h2 : ∀ p : Ω × Ω, ∫⁻ q in Ioc S (S + 1) ×ˢ Ioc 0 T, ‖Q.dens S T p q‖ₑ =
      ∫⁻ q in Ioc 0 T ×ˢ Ioc S (S + 1), ‖Q.dens T S p.swap q‖ₑ := by
    intro p
    rw [← lintegral_swap_set (Q.measurable_dens_left T S p.swap) measurableSet_Ioc
      measurableSet_Ioc]
    exact lintegral_congr fun q => by rw [Q.dens_symm]
  simp only [h2]
  refine le_trans (le_of_eq ?_) (Q.lintegral_oc_le hM T S)
  exact (Measure.measurePreserving_swap (μ := μ) (ν := μ)).lintegral_comp
    (Q.measurable_part T S (Ioc 0 T ×ˢ Ioc S (S + 1)))

/-- The double time average. -/
noncomputable def mean (S T : ℝ) : Ω × Ω → ℝ := avg G.fst S (avg G.snd T Q.pair)

/-- Orbit against orbit. -/
lemma lintegral_oo_lt (hF : Integrable Q.pair (μ.prod μ)) (S T : ℝ) :
    ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc 0 T, ‖Q.dens S T p q‖ₑ) ∂(μ.prod μ) < ⊤ := by
  have hpm := Q.measurable_pair.enorm
  have hgm : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (G.g r.2.1 r.1.1, G.g r.2.2 r.1.2) :=
    (G.meas.comp (by fun_prop : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (r.2.1, r.1.1))).prodMk
      (G.meas.comp (by fun_prop : Measurable fun r : (Ω × Ω) × ℝ × ℝ => (r.2.2, r.1.2)))
  calc ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc 0 T, ‖Q.dens S T p q‖ₑ) ∂(μ.prod μ)
      = ∫⁻ p, (∫⁻ q in Ioc 0 S ×ˢ Ioc 0 T, ‖Q.pair (G.g q.1 p.1, G.g q.2 p.2)‖ₑ) ∂(μ.prod μ) := by
        refine lintegral_congr fun p => ?_
        refine setLIntegral_congr_fun (measurableSet_Ioc.prod measurableSet_Ioc) fun q hq => ?_
        rw [dens, loop, loop, loopV, loopV, if_pos hq.1.2, if_pos hq.2.2, if_pos hq.1.2,
          if_pos hq.2.2]
        rfl
    _ = ∫⁻ q in Ioc 0 S ×ˢ Ioc 0 T, ∫⁻ p, ‖Q.pair (G.g q.1 p.1, G.g q.2 p.2)‖ₑ ∂(μ.prod μ) :=
        lintegral_lintegral_swap (hpm.comp hgm).aemeasurable
    _ = ∫⁻ _ in Ioc 0 S ×ˢ Ioc 0 T, ∫⁻ p, ‖Q.pair p‖ₑ ∂(μ.prod μ) :=
        lintegral_congr fun q => ((G.pres q.1).prod (G.pres q.2)).lintegral_comp hpm
    _ < ⊤ := by
        rw [setLIntegral_const, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Ioc,
          Real.volume_Ioc]
        exact ENNReal.mul_lt_top hF.2 (ENNReal.mul_lt_top ENNReal.ofReal_lt_top
          ENNReal.ofReal_lt_top)

lemma oo_eq {S T : ℝ} (hS : 0 < S) (hT : 0 < T) {p : Ω × Ω}
    (hi : IntegrableOn (Q.dens S T p) (Ioc 0 S ×ˢ Ioc 0 T)) :
    ∫ q in Ioc 0 S ×ˢ Ioc 0 T, Q.dens S T p q = S * T * Q.mean S T p := by
  rw [Measure.volume_eq_prod, setIntegral_prod _ hi]
  have h1 : ∀ s ∈ Ioc 0 S, ∫ t in Ioc 0 T, Q.dens S T p (s, t) =
      T * avg G.snd T Q.pair (G.fst.g s p) := by
    intro s hs
    rw [avg, ← mul_assoc, mul_inv_cancel₀ hT.ne', one_mul, intervalIntegral.integral_of_le hT.le]
    refine setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
    simp only [dens, loop, loopV, if_pos hs.2, if_pos ht.2]
    rfl
  rw [setIntegral_congr_fun measurableSet_Ioc h1, integral_const_mul, mean, avg,
    intervalIntegral.integral_of_le hS.le]
  field_simp

/-- **The chords do not matter.** -/
lemma n1_linking_sub_le (hF : Integrable Q.pair (μ.prod μ)) {M : ℝ≥0∞} (hMt : M ≠ ⊤)
    (hM : ∀ a u : E3, ∫⁻ ω, Q.seg a u ω ∂μ ≤ M)
    {S T : ℝ} (hS : 0 < S) (hT : 0 < T) :
    n1 (μ.prod μ) (fun p => Q.linking S T p / (S * T) - Q.mean S T p) ≤
      ENNReal.ofReal (S * T)⁻¹ * (M * μ univ * ENNReal.ofReal S + M * μ univ * ENNReal.ofReal T +
        ENNReal.ofReal (1 / 2) * (μ.prod μ) univ) := by
  have hST : 0 < S * T := mul_pos hS hT
  have hm := Q.measurable_dens S T
  have hms : ∀ R : Set (ℝ × ℝ), Measurable fun p => ∫⁻ q in R, ‖Q.dens S T p q‖ₑ :=
    Q.measurable_part S T
  set oo := Ioc 0 S ×ˢ Ioc 0 T
  set oc := Ioc 0 S ×ˢ Ioc T (T + 1)
  set co := Ioc S (S + 1) ×ˢ Ioc 0 T
  set cc := Ioc S (S + 1) ×ˢ Ioc T (T + 1)
  have boc := Q.lintegral_oc_le hM S T
  have bco := Q.lintegral_co_le hM S T
  have bcc : ∫⁻ p, (∫⁻ q in cc, ‖Q.dens S T p q‖ₑ) ∂(μ.prod μ) ≤
      ENNReal.ofReal (1 / 2) * (μ.prod μ) univ :=
    (lintegral_mono fun p => Q.lintegral_cc_le S T p).trans (le_of_eq (lintegral_const _))
  have hfm : ∀ r : ℝ, M * μ univ * ENNReal.ofReal r < ⊤ := fun r =>
    ENNReal.mul_lt_top (ENNReal.mul_lt_top hMt.lt_top (measure_lt_top _ _)) ENNReal.ofReal_lt_top
  have fin : ∀ R : Set (ℝ × ℝ), ∫⁻ p, (∫⁻ q in R, ‖Q.dens S T p q‖ₑ) ∂(μ.prod μ) < ⊤ →
      ∀ᵐ p ∂(μ.prod μ), IntegrableOn (Q.dens S T p) R := fun R hR => by
    filter_upwards [ae_lt_top (hms R) hR.ne] with p hp
    exact ⟨(hm.comp measurable_prodMk_left).aestronglyMeasurable, hp⟩
  have key : ∀ᵐ p ∂(μ.prod μ), ‖Q.linking S T p / (S * T) - Q.mean S T p‖ₑ ≤
      ENNReal.ofReal (S * T)⁻¹ * ((∫⁻ q in oc, ‖Q.dens S T p q‖ₑ) + (∫⁻ q in co, ‖Q.dens S T p q‖ₑ)
        + ∫⁻ q in cc, ‖Q.dens S T p q‖ₑ) := by
    filter_upwards [fin oo (Q.lintegral_oo_lt hF S T), fin oc (boc.trans_lt (hfm S)),
      fin co (bco.trans_lt (hfm T)), fin cc (bcc.trans_lt (ENNReal.mul_lt_top ENNReal.ofReal_lt_top
        (measure_lt_top _ _)))] with p ioo ioc ico icc
    have hS1 : Ioc 0 (S + 1) = Ioc 0 S ∪ Ioc S (S + 1) :=
      (Ioc_union_Ioc_eq_Ioc hS.le (by linarith)).symm
    have hT1 : Ioc 0 (T + 1) = Ioc 0 T ∪ Ioc T (T + 1) :=
      (Ioc_union_Ioc_eq_Ioc hT.le (by linarith)).symm
    have hdS : Disjoint (Ioc 0 S) (Ioc S (S + 1)) := Ioc_disjoint_Ioc_of_le le_rfl
    have hdT : Disjoint (Ioc 0 T) (Ioc T (T + 1)) := Ioc_disjoint_Ioc_of_le le_rfl
    have mc : MeasurableSet cc := measurableSet_Ioc.prod measurableSet_Ioc
    have moc : MeasurableSet oc := measurableSet_Ioc.prod measurableSet_Ioc
    have hsplit : Q.linking S T p = (∫ q in oo, Q.dens S T p q) + (∫ q in oc, Q.dens S T p q)
        + ((∫ q in co, Q.dens S T p q) + ∫ q in cc, Q.dens S T p q) := by
      rw [Q.linking_eq, hS1, hT1, union_prod, prod_union, prod_union]
      rw [setIntegral_union _ ((measurableSet_Ioc.prod measurableSet_Ioc).union mc)
          (ioo.union ioc) (ico.union icc),
        setIntegral_union (disjoint_prod.2 (Or.inr hdT)) moc ioo ioc,
        setIntegral_union (disjoint_prod.2 (Or.inr hdT)) mc ico icc]
      rw [← prod_union, ← prod_union]
      exact disjoint_prod.2 (Or.inl hdS)
    have e : Q.linking S T p / (S * T) - Q.mean S T p = (S * T)⁻¹ *
        ((∫ q in oc, Q.dens S T p q) + (∫ q in co, Q.dens S T p q)
          + ∫ q in cc, Q.dens S T p q) := by
      rw [hsplit, Q.oo_eq hS hT ioo]
      field_simp
      ring
    rw [e, enorm_mul, Real.enorm_eq_ofReal (inv_nonneg.2 hST.le)]
    gcongr
    refine (enorm_add_le _ _).trans (add_le_add ((enorm_add_le _ _).trans (add_le_add ?_ ?_)) ?_)
    all_goals exact enorm_integral_le_lintegral_enorm _
  refine (lintegral_mono_ae key).trans ?_
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_add_right _ (hms cc),
    lintegral_add_right _ (hms co)]
  gcongr

/-- **Asymptotic linking for a tracked flow.** -/
theorem asymptotic_linking (hF : Integrable Q.pair (μ.prod μ)) {M : ℝ≥0∞} (hMt : M ≠ ⊤)
    (hM : ∀ a u : E3, ∫⁻ ω, Q.seg a u ω ∂μ ≤ M) :
    ∃ lam : Ω × Ω → ℝ, Integrable lam (μ.prod μ) ∧
      (∀ᶠ T in atTop ×ˢ atTop,
        Integrable (fun p => Q.linking T.1 T.2 p / (T.1 * T.2)) (μ.prod μ)) ∧
      Tendsto (fun T : ℝ × ℝ => ∫ p, |Q.linking T.1 T.2 p / (T.1 * T.2) - lam p| ∂(μ.prod μ))
        (atTop ×ˢ atTop) (𝓝 0) ∧
      ∫ p, lam p ∂(μ.prod μ) = ∫ p, Q.pair p ∂(μ.prod μ) := by
  obtain ⟨lam, hlam, hint, hlim⟩ := exists_tendsto_avg₂ G.fst G.snd hF
  have hpos := (eventually_gt_atTop (0 : ℝ)).prod_mk (eventually_gt_atTop (0 : ℝ))
  have hKt : M * μ univ ≠ ⊤ := (ENNReal.mul_lt_top hMt.lt_top (measure_lt_top _ _)).ne
  have hct : ENNReal.ofReal (1 / 2) * (μ.prod μ) univ ≠ ⊤ :=
    (ENNReal.mul_lt_top ENNReal.ofReal_lt_top (measure_lt_top _ _)).ne
  let B : ℝ × ℝ → ℝ≥0∞ := fun T => ENNReal.ofReal (T.1 * T.2)⁻¹ *
    (M * μ univ * ENNReal.ofReal T.1 + M * μ univ * ENNReal.ofReal T.2 +
      ENNReal.ofReal (1 / 2) * (μ.prod μ) univ)
  have hB : ∀ T : ℝ × ℝ, 0 < T.1 → 0 < T.2 → B T < ⊤ := fun T _ _ =>
    ENNReal.mul_lt_top ENNReal.ofReal_lt_top (ENNReal.add_lt_top.2 ⟨ENNReal.add_lt_top.2
      ⟨ENNReal.mul_lt_top hKt.lt_top ENNReal.ofReal_lt_top,
        ENNReal.mul_lt_top hKt.lt_top ENNReal.ofReal_lt_top⟩, hct.lt_top⟩)
  have hb : Tendsto B (atTop ×ˢ atTop) (𝓝 0) := by
    set k := (M * μ univ).toReal
    set c := (ENNReal.ofReal (1 / 2) * (μ.prod μ) univ).toReal
    have i1 : Tendsto (fun T : ℝ × ℝ => T.1⁻¹) (atTop ×ˢ atTop) (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_fst
    have i2 : Tendsto (fun T : ℝ × ℝ => T.2⁻¹) (atTop ×ˢ atTop) (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_snd
    have h := ((i1.add i2).const_mul k).add ((i1.mul i2).const_mul c)
    simp only [add_zero, mul_zero] at h
    have h' := ENNReal.tendsto_ofReal h
    rw [ENNReal.ofReal_zero] at h'
    refine h'.congr' ?_
    filter_upwards [hpos] with T hT
    have h1 := hT.1
    have h2 := hT.2
    have hk0 : 0 ≤ k := ENNReal.toReal_nonneg
    have hc0 : 0 ≤ c := ENNReal.toReal_nonneg
    change _ = ENNReal.ofReal (T.1 * T.2)⁻¹ * _
    rw [← ENNReal.ofReal_toReal hKt, ← ENNReal.ofReal_toReal hct,
      ← ENNReal.ofReal_mul hk0, ← ENNReal.ofReal_mul hk0,
      ← ENNReal.ofReal_add (by positivity) (by positivity),
      ← ENNReal.ofReal_add (by positivity) hc0, ← ENNReal.ofReal_mul (by positivity)]
    congr 1
    field_simp
    ring
  have hAi : ∀ T : ℝ × ℝ, 0 < T.1 ∧ 0 < T.2 → Integrable (Q.mean T.1 T.2) (μ.prod μ) :=
    fun T hT => integrable_avg _ (integrable_avg _ hF hT.2) hT.1
  have hlm : ∀ S T : ℝ, Measurable (Q.linking S T) := fun S T => by
    have h : Q.linking S T = fun p => ∫ q in Ioc 0 (S + 1) ×ˢ Ioc 0 (T + 1), Q.dens S T p q :=
      funext (Q.linking_eq S T)
    rw [h]
    exact ((Q.measurable_dens S T).stronglyMeasurable.integral_prod_right').measurable
  have hLi : ∀ T : ℝ × ℝ, 0 < T.1 ∧ 0 < T.2 →
      Integrable (fun p => Q.linking T.1 T.2 p / (T.1 * T.2)) (μ.prod μ) := by
    intro T hT
    have h1 : Integrable (fun p => Q.linking T.1 T.2 p / (T.1 * T.2) - Q.mean T.1 T.2 p)
        (μ.prod μ) :=
      ⟨((hlm _ _).div_const _).aestronglyMeasurable.sub (hAi T hT).1,
        (Q.n1_linking_sub_le hF hMt hM hT.1 hT.2).trans_lt (hB T hT.1 hT.2)⟩
    refine (h1.add (hAi T hT)).congr (Eventually.of_forall fun p => ?_)
    exact sub_add_cancel _ _
  have hn : Tendsto (fun T : ℝ × ℝ => n1 (μ.prod μ)
      fun p => Q.linking T.1 T.2 p / (T.1 * T.2) - lam p) (atTop ×ˢ atTop) (𝓝 0) := by
    have hsum := hb.add hlim
    rw [add_zero] at hsum
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
      (Eventually.of_forall fun _ => zero_le _) ?_
    filter_upwards [hpos] with T hT
    refine (n1_triangle (h := Q.mean T.1 T.2) (hLi T hT).1 (hAi T hT).1).trans ?_
    exact add_le_add (Q.n1_linking_sub_le hF hMt hM hT.1 hT.2) le_rfl
  refine ⟨lam, hlam, hpos.mono hLi, ?_, hint⟩
  have h := (ENNReal.tendsto_toReal ENNReal.zero_ne_top).comp hn
  rw [ENNReal.toReal_zero] at h
  refine h.congr' ?_
  filter_upwards [hpos] with T hT
  exact (integral_norm_eq_lintegral_enorm ((hLi T hT).1.sub hlam.1)).symm

end Track

end MathlibExt.ArnoldSphere
